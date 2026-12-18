(function () {
  var root = document.documentElement;

  // Tema claro/oscuro: respeta el del sistema hasta que la persona elige uno.
  var btn = document.getElementById("theme");
  if (btn) {
    btn.addEventListener("click", function () {
      var actual = root.getAttribute("data-theme") ||
        (window.matchMedia("(prefers-color-scheme: light)").matches ? "light" : "dark");
      var nuevo = actual === "light" ? "dark" : "light";
      root.setAttribute("data-theme", nuevo);
      try { localStorage.setItem("tema", nuevo); } catch (e) {}
    });
  }

  // El email se arma en el navegador para que no quede tal cual en el HTML (menos spam).
  var mail = document.getElementById("mail");
  if (mail) {
    var dir = mail.getAttribute("data-u") + "@" + mail.getAttribute("data-d");
    mail.href = "mailto:" + dir;
    mail.title = dir;
  }

  var y = document.getElementById("y");
  if (y) y.textContent = String(new Date().getFullYear());
})();
