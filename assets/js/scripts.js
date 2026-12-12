(function () {
  var body = document.body;
  var toggle = document.querySelector('#toggle-main-menu-mobile');
  var panel = document.querySelector('#main-menu-mobile');
  var backdrop = document.querySelector('[data-menu-backdrop]');

  if (!toggle || !panel) {
    return;
  }

  function isOpen() {
    return panel.classList.contains('open');
  }

  function focusable() {
    return Array.prototype.slice.call(
      panel.querySelectorAll(
        'a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])'
      )
    );
  }

  function setOpen(open, returnFocus) {
    if (!open && returnFocus) {
      toggle.focus();
    }

    panel.classList.toggle('open', open);
    body.classList.toggle('lock-scroll', open);
    toggle.setAttribute('aria-expanded', String(open));
    panel.setAttribute('aria-hidden', String(!open));

    if (open) {
      panel.removeAttribute('inert');
      if (backdrop) {
        backdrop.hidden = false;
      }
      var first = focusable()[0];
      if (first) {
        first.focus();
      }
    } else {
      panel.setAttribute('inert', '');
      if (backdrop) {
        backdrop.hidden = true;
      }
    }
  }

  toggle.addEventListener('click', function (event) {
    event.stopPropagation();
    setOpen(!isOpen(), false);
  });

  if (backdrop) {
    backdrop.addEventListener('click', function () {
      if (isOpen()) {
        setOpen(false, true);
      }
    });
  }

  document.addEventListener('keydown', function (event) {
    if (!isOpen()) {
      return;
    }
    if (event.key === 'Escape') {
      setOpen(false, true);
      return;
    }
    if (event.key !== 'Tab') {
      return;
    }
    var items = focusable();
    if (!items.length) {
      return;
    }
    var first = items[0];
    var last = items[items.length - 1];
    if (event.shiftKey && document.activeElement === first) {
      event.preventDefault();
      last.focus();
    } else if (!event.shiftKey && document.activeElement === last) {
      event.preventDefault();
      first.focus();
    } else if (!panel.contains(document.activeElement)) {
      event.preventDefault();
      first.focus();
    }
  });

  document.addEventListener('click', function (event) {
    if (!isOpen()) {
      return;
    }
    if (panel.contains(event.target) || toggle.contains(event.target)) {
      return;
    }
    setOpen(false, true);
  });

  // The inline navigation takes over at lg; drop any state left from a resize.
  var desktop = window.matchMedia('(min-width: 992px)');
  var closeOnDesktop = function () {
    if (desktop.matches && isOpen()) {
      setOpen(false, false);
    }
  };
  if (desktop.addEventListener) {
    desktop.addEventListener('change', closeOnDesktop);
  } else if (desktop.addListener) {
    desktop.addListener(closeOnDesktop);
  }
  window.addEventListener('resize', closeOnDesktop);
})();
