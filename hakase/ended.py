"""After the end date, port 8188 only shows this notice."""
from http.server import BaseHTTPRequestHandler, HTTPServer

PAGE = """<!doctype html><meta charset="utf-8"><title>ended</title>
<body style="font-family:sans-serif;max-width:40em;margin:4em auto;line-height:1.8">
<h1>この年始テンプレートの公開は終わりました</h1>
<p>料金がかかり続けないように、この Pod は Terminate（削除）してください。</p>
<p>いまの始め方はこちら: <a href="https://note.com/ai_hakase/n/na5731c2dfb8b">ComfyUI の始め方（note）</a></p>
<hr><p>This New Year template has ended. Please terminate this pod so you are not billed.</p>""".encode()


class Notice(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.end_headers()
        self.wfile.write(PAGE)

    def log_message(self, *args):
        pass


HTTPServer(("0.0.0.0", 8188), Notice).serve_forever()
