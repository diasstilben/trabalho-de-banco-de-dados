import json
from pathlib import Path

from flask import Flask, abort, render_template, request

from dados import CARROS, SERVICOS

BASE_DIR = Path(__file__).resolve().parent

app = Flask(__name__)


@app.context_processor
def dados_de_todas_as_paginas():
    """Os créditos das fotos aparecem no rodapé de todas as páginas."""
    caminho = BASE_DIR / "static" / "img" / "creditos.json"
    try:
        creditos = json.loads(caminho.read_text(encoding="utf-8"))
    except FileNotFoundError:
        creditos = []
    return {"creditos": creditos}


@app.route("/")
def home():
    return render_template("home.html", carros=CARROS, servicos=SERVICOS)


@app.route("/estoque")
def estoque():
    busca = request.args.get("busca", "").strip().lower()
    categoria = request.args.get("categoria", "")
    marca = request.args.get("marca", "")
    minimo = request.args.get("minimo", type=int)
    maximo = request.args.get("maximo", type=int)

    # Quando houver banco, este filtro vira um SELECT com WHERE.
    carros = [
        c for c in CARROS
        if (not busca or busca in f"{c['marca']} {c['nome']}".lower())
        and (not categoria or c["categoria"] == categoria)
        and (not marca or c["marca"] == marca)
        and (minimo is None or c["valor"] >= minimo)
        and (maximo is None or c["valor"] <= maximo)
    ]
    return render_template(
        "estoque.html",
        carros=carros,
        categorias=sorted({c["categoria"] for c in CARROS}),
        marcas=sorted({c["marca"] for c in CARROS}),
    )


@app.route("/estoque/<slug>")
def carro(slug):
    escolhido = next((c for c in CARROS if c["slug"] == slug), None)
    if escolhido is None:
        abort(404)
    return render_template("carro.html", carro=escolhido)


@app.route("/financiamento", methods=["GET", "POST"])
def financiamento():
    # O formulário ainda não grava nada: falta o banco.
    return render_template(
        "financiamento.html", carros=CARROS, enviado=request.method == "POST"
    )


@app.route("/contato", methods=["GET", "POST"])
def contato():
    return render_template(
        "contato.html",
        enviado=request.method == "POST",
        interesse=request.args.get("carro", ""),
    )


if __name__ == "__main__":
    app.run(debug=True)
