import sys
import webview
import uvicorn
import socket
import signal
import threading
import time

# Import the app module to ensure PyInstaller includes it
import app.main

shutdown_event = threading.Event()

def is_port_in_use(port):
    """Check if a port is already in use"""
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        try:
            s.bind(('localhost', port))
            return False
        except socket.error:
            return True

def signal_handler(signum, frame):
    """Handle shutdown signals"""
    print("\nShutting down TRANSMAP...")
    shutdown_event.set()
    sys.exit(0)

if __name__ == "__main__":
    # Register signal handlers for graceful shutdown
    signal.signal(signal.SIGINT, signal_handler)
    signal.signal(signal.SIGTERM, signal_handler)

    # Force edgechromium backend (WebView2) - no pythonnet needed
    # This is much more stable than winforms on Windows
    try:
        webview.config(debug=False)
    except:
        pass

    if is_port_in_use(8000):
        print("TRANSMAP is already running")
        print("Opening existing window...\n")
        webview.create_window(
            "TRANSMAP Zabbix Topology",
            "http://localhost:8000",
            width=1400,
            height=900,
            resizable=True,
            fullscreen=False,
            background_color="#1A5F45"
        )
        webview.start()
        sys.exit(0)
    else:
        print("Starting TRANSMAP Desktop Application...")
        print("Backend API will be available at http://localhost:8000")
        print("Opening native window...\n")

        # Start Uvicorn in a separate thread
        def start_server():
            try:
                uvicorn.run(
                    "app.main:app",
                    host="0.0.0.0",
                    port=8000,
                    log_level="info",
                    log_config=None
                )
            except KeyboardInterrupt:
                print("\nShutting down TRANSMAP...")
                sys.exit(0)

        server_thread = threading.Thread(target=start_server, daemon=True)
        server_thread.start()

        # Wait for server to start
        time.sleep(2)

        # Create native window with webview using edgechromium
        webview.create_window(
            "TRANSMAP Zabbix Topology",
            "http://localhost:8000",
            width=1400,
            height=900,
            resizable=True,
            fullscreen=False,
            background_color="#1A5F45"
        )

        # Start webview (blocking)
        webview.start()
