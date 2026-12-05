import sys
import webbrowser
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

def open_browser_with_retry(url, max_retries=3):
    """Try to open browser with retries"""
    for i in range(max_retries):
        try:
            webbrowser.open(url)
            print(f"Browser opened: {url}")
            return True
        except Exception as e:
            print(f"Attempt {i+1} failed to open browser: {e}")
            time.sleep(1)
    print("Failed to open browser after retries")
    return False

if __name__ == "__main__":
    # Register signal handlers for graceful shutdown
    signal.signal(signal.SIGINT, signal_handler)
    signal.signal(signal.SIGTERM, signal_handler)

    print("Starting TRANSMAP Desktop Application (Browser Mode)")
    print("Using default browser (compatible with all Windows versions)")
    print("Backend API will be available at http://localhost:8000")
    print("Frontend will be available at http://localhost:8000")
    print("\nNote: Close the browser tab to stop the application")

    port_in_use = is_port_in_use(8000)

    if port_in_use:
        print("TRANSMAP is already running on http://localhost:8000")
        print("Opening browser...\n")
        open_browser_with_retry("http://localhost:8000")
        sys.exit(0)
    else:
        print("\nOpening browser automatically...\n")

        # Open browser automatically after a short delay
        def open_browser():
            time.sleep(2)  # Wait for server to start
            open_browser_with_retry("http://localhost:8000")

        threading.Thread(target=open_browser, daemon=True).start()

        # Disable uvicorn's default logging configuration to avoid PyInstaller issues
        try:
            uvicorn.run(
                "app.main:app",
                host="0.0.0.0",
                port=8000,
                log_level="info",
                log_config=None  # Disable default logging config
            )
        except KeyboardInterrupt:
            print("\nShutting down TRANSMAP...")
            sys.exit(0)
