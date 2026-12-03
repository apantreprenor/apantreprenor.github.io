(function () {
  var body = document.body;
  var toggle = document.querySelector('#toggle-main-menu-mobile');
  var panel = document.querySelector('#main-menu-mobile');

  if (!toggle || !panel) {
    return;
  }

  function isOpen() {
    return panel.classList.contains('open');
  }

  function setOpen(open) {
    panel.classList.toggle('open', open);
    toggle.classList.toggle('is-active', open);
    body.classList.toggle('lock-scroll', open);
    toggle.setAttribute('aria-expanded', String(open));
    if (open) {
      var first = panel.querySelector('a');
      if (first) {
        window.requestAnimationFrame(function () {
          first.focus();
        });
      }
    }
  }

  toggle.addEventListener('click', function (event) {
    event.stopPropagation();
    setOpen(!isOpen());
  });

  document.addEventListener('keydown', function (event) {
    if (event.key === 'Escape' && isOpen()) {
      setOpen(false);
      toggle.focus();
    }
  });

  document.addEventListener('click', function (event) {
    if (!isOpen()) {
      return;
    }
    if (panel.contains(event.target) || toggle.contains(event.target)) {
      return;
    }
    setOpen(false);
  });

  // The inline navigation takes over at lg; drop any state left from a resize.
  var desktop = window.matchMedia('(min-width: 992px)');
  var closeOnDesktop = function (event) {
    if (event.matches) {
      setOpen(false);
    }
  };
  if (desktop.addEventListener) {
    desktop.addEventListener('change', closeOnDesktop);
  } else if (desktop.addListener) {
    desktop.addListener(closeOnDesktop);
  }
})();
