// Language switcher: closes the native <details> dropdown on outside click or Escape.
(function () {
  var switches = document.querySelectorAll('[data-lang-switch]');

  if (!switches.length) {
    return;
  }

  Array.prototype.forEach.call(switches, function (switcher) {
    document.addEventListener('click', function (event) {
      if (!switcher.open) {
        return;
      }
      if (switcher.contains(event.target)) {
        return;
      }
      switcher.open = false;
    });

    document.addEventListener('keydown', function (event) {
      if (event.key !== 'Escape' || !switcher.open) {
        return;
      }
      switcher.open = false;
      var summary = switcher.querySelector('summary');
      if (summary) {
        summary.focus();
      }
    });
  });
})();
