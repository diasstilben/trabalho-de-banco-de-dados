import json
from pathlib import Path

from flask import Flask, render_template

from dados import CARROS, SERVICOS

BASE_DIR = Path(__file__).resolve().parent

app = Flask(__name__)


def creditos_das_fotos():
    caminho = BASE_DIR / "static" / "img" / "creditos.json"
    try:
        return json.loads(caminho.read_text(encoding="utf-8"))
    except FileNotFoundError:
        return []


@app.route("/")
def home():
    return render_template(
        "home.html",
        carros=CARROS,
        servicos=SERVICOS,
        creditos=creditos_das_fotos(),
    )


if __name__ == "__main__":
    app.run(debug=True)
