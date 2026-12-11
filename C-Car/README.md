# CCAR — Agência de Carros de Luxo

Projeto em **Flask** (Python 3.12) com banco **SQLite**.

## Estrutura

```
C-Car/
├── .venv/              # ambiente virtual (não vai pro git)
├── requirements.txt
├── referencias/        # imagem de referência do layout
└── main/
    ├── app.py          # o site: rotas (hoje só a home)
    ├── dados.py        # dados de demonstração da vitrine
    ├── templates/      # HTML (Jinja2)
    └── static/         # CSS, JS, fontes, imagens
```

O banco de dados (scripts SQL) será adicionado pelo grupo depois da modelagem.

## Como rodar

```bash
cd C-Car
python -m venv .venv
.venv\Scripts\activate          # Windows  (Linux/Mac: source .venv/bin/activate)
pip install -r requirements.txt

cd main
python app.py
```

Acesse http://127.0.0.1:5000/  (o servidor reinicia sozinho ao salvar um arquivo)
