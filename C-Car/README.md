# CCAR — Agência de Carros de Luxo

Projeto em **Django** (Python 3.12).

## Estrutura

```
C-Car/
├── .venv/              # ambiente virtual (não vai pro git)
├── requirements.txt
├── referencias/
└── main/
    ├── manage.py
    ├── config/         # settings, urls
    ├── vitrine/        # app da página pública (front-end)
    ├── templates/      # HTML
    └── static/         # CSS, JS, fontes, imagens
```

Os apps do banco (clientes, vendas etc.) serão criados pelo grupo com
`python manage.py startapp <nome>` e adicionados em `INSTALLED_APPS`.

## Como rodar

```bash
cd C-Car
python -m venv .venv
.venv\Scripts\activate          # Windows  (Linux/Mac: source .venv/bin/activate)
pip install -r requirements.txt

cd main
copy .env.example .env          # Linux/Mac: cp .env.example .env
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

Acesse http://127.0.0.1:8000/admin/

## Banco de dados

Por padrão usa **SQLite** (`db.sqlite3`, não versionado). Para trocar de banco, edite `DATABASES` em `main/config/settings.py`.
