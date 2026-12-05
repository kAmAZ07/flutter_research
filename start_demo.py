"""Start the packaged Flutter Web demo on this computer (Python 3)."""
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import argparse

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8011)
    args = parser.parse_args()
    site = Path(__file__).resolve().parent / "demo"
    if not (site / "main.dart.js").is_file():
        raise SystemExit("Extract the entire archive before starting the demo.")
    handler = partial(SimpleHTTPRequestHandler, directory=str(site))
    try:
        server = ThreadingHTTPServer(("127.0.0.1", args.port), handler)
    except OSError as exc:
        raise SystemExit(f"Could not start the server: {exc}. Try --port 8012.")
    port = server.server_address[1]
    print(f"Computer: http://127.0.0.1:{port}/\nAndroid Emulator: http://10.0.2.2:{port}/\nPress Ctrl+C to stop.", flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
