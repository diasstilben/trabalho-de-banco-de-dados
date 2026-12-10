import json

from django.conf import settings
from django.shortcuts import render

from .data import CARROS, SERVICOS


def _creditos_das_fotos():
    caminho = settings.BASE_DIR / 'static' / 'img' / 'creditos.json'
    try:
        return json.loads(caminho.read_text(encoding='utf-8'))
    except FileNotFoundError:
        return []


def home(request):
    return render(request, 'vitrine/home.html', {
        'carros': CARROS,
        'servicos': SERVICOS,
        'creditos': _creditos_das_fotos(),
    })
