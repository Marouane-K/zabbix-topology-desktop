import sys
import os
from contextlib import asynccontextmanager
from pathlib import Path

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles

from app.api.routes import router
from app.config import get_settings
from app.storage.db import init_db


@asynccontextmanager
async def lifespan(_app: FastAPI):
    await init_db()
    yield


def get_frontend_path() -> Path:
    """Determine frontend path (local or bundled in PyInstaller exe)"""
    if getattr(sys, 'frozen', False):
        # Running in PyInstaller bundle
        base_path = Path(sys._MEIPASS) / "frontend" / "dist"
    else:
        # Running in development
        base_path = Path(__file__).parent.parent.parent / "frontend" / "dist"

    return base_path


def create_app() -> FastAPI:
    settings = get_settings()
    app = FastAPI(
        title="Zabbix Topology API",
        description="API de visualisation intelligente de topologie réseau basée sur Zabbix",
        version="0.1.0",
        lifespan=lifespan,
    )
    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.cors_origin_list,
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )
    app.include_router(router)

    # Serve static frontend files
    frontend_path = get_frontend_path()
    if frontend_path.exists():
        app.mount("/static", StaticFiles(directory=str(frontend_path)), name="static")

        @app.get("/")
        async def root():
            return FileResponse(frontend_path / "index.html")

        @app.get("/{full_path:path}")
        async def catch_all(full_path: str):
            """Serve index.html for SPA routing"""
            file_path = frontend_path / full_path
            if file_path.exists() and file_path.is_file():
                return FileResponse(file_path)
            return FileResponse(frontend_path / "index.html")

    @app.post("/api/shutdown")
    async def shutdown():
        """Shutdown the application (desktop mode only)"""
        # This will trigger the shutdown in run.py
        return {"status": "shutting_down"}

    return app


app = create_app()
