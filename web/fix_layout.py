from pathlib import Path

html_path = Path("web/build/index.html")
html = html_path.read_text(encoding="utf-8")

style = """
<style id="showerwords-layout">
    html, body {
        width: 100%;
        height: 100%;
        min-height: 100%;
        margin: 0 !important;
        padding: 0 !important;
        background: #000000 !important;
    }

    body {
        min-height: 100vh !important;
        min-height: 100dvh !important;
        display: flex !important;
        justify-content: center !important;
        align-items: center !important;
        overflow: hidden !important;
        box-sizing: border-box !important;
    }

    .pygodide-shell,
    .pygodide-stage {
        width: min(800px, 100vw, calc(100dvh * 4 / 3)) !important;
        height: auto !important;
        aspect-ratio: 4 / 3 !important;
        margin: auto !important;
        flex-shrink: 0 !important;
    }

    .pygodide-stage {
        position: relative !important;
    }

    #canvas {
        display: block !important;
        width: 100% !important;
        height: 100% !important;
        aspect-ratio: 4 / 3 !important;
        background: #000000 !important;
    }
</style>
"""

start = html.find('<style id="showerwords-layout">')

if start != -1:
    end = html.find("</style>", start) + len("</style>")
    html = html[:start] + html[end:]

html = html.replace("</head>", style + "\n</head>", 1)

html_path.write_text(html, encoding="utf-8")

print("Layout responsivo aplicado: proporcao 4:3.")
