import sys
import webbrowser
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

    # Try to use native window with pywebview first
    use_native_window = True
    try:
        # Force edgechromium backend (WebView2)
        import os
        os.environ['PYWEBVIEW_GUI'] = 'edgechromium'
        # Test if webview can load
        webview.config(debug=False)
    except Exception as e:
        print(f"Warning: Native window not available ({e})")
        print("Falling back to browser mode...\n")
        use_native_window = False

    port_in_use = is_port_in_use(8000)

    if port_in_use:
        print("TRANSMAP is already running on http://localhost:8000")
        if use_native_window:
            print("Opening native window...\n")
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
        else:
            print("Opening browser...\n")
            open_browser_with_retry("http://localhost:8000")
        sys.exit(0)
    else:
        print("Starting TRANSMAP Desktop Application...")
        print("Backend API will be available at http://localhost:8000")
        print("Frontend will be available at http://localhost:8000")

        if use_native_window:
            print("\nOpening native window...\n")
        else:
            print("\nOpening browser automatically...\n")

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

        if use_native_window:
            # Create native window with webview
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
        else:
            # Open browser automatically
            open_browser_with_retry("http://localhost:8000")
            # Keep the server running
            try:
                while True:
                    time.sleep(1)
            except KeyboardInterrupt:
                print("\nShutting down TRANSMAP...")
                sys.exit(0)
