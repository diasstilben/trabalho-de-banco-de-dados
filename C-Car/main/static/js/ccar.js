(function () {
  'use strict';

  var topo = document.querySelector('[data-topo]');
  var botao = document.querySelector('[data-menu]');
  var nav = document.querySelector('[data-nav]');
  var icone = document.querySelector('[data-icone-menu]');
  var rotulo = botao && botao.querySelector('.so-leitor');

  // Linha fina no topo só depois que a página rola.
  function aoRolar() {
    topo.classList.toggle('rolou', window.scrollY > 8);
  }
  aoRolar();
  window.addEventListener('scroll', aoRolar, { passive: true });

  // Seções aparecem conforme a página rola.
  if ('IntersectionObserver' in window) {
    var observador = new IntersectionObserver(function (itens) {
      itens.forEach(function (item) {
        if (item.isIntersecting) {
          item.target.classList.add('visivel');
          observador.unobserve(item.target);
        }
      });
    }, { threshold: 0.08 });
    document.querySelectorAll('main > section:not(.hero)').forEach(function (secao) {
      secao.classList.add('revelar');
      observador.observe(secao);
    });
  }

  // Menu do celular.
  function definirMenu(aberto) {
    nav.classList.toggle('aberto', aberto);
    botao.setAttribute('aria-expanded', String(aberto));
    icone.setAttribute('href', aberto ? '#i-fechar' : '#i-menu');
    rotulo.textContent = aberto ? 'Fechar menu' : 'Abrir menu';
  }

  botao.addEventListener('click', function () {
    definirMenu(botao.getAttribute('aria-expanded') !== 'true');
  });

  nav.addEventListener('click', function (e) {
    if (e.target.closest('a')) definirMenu(false);
  });

  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && botao.getAttribute('aria-expanded') === 'true') {
      definirMenu(false);
      botao.focus();
    }
  });
})();
