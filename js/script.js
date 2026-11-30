/* KreaNova Digital Studio — interactions */
(function () {
  "use strict";
  var config = window.KREANOVA || {};
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };
  document.documentElement.classList.add("js");

  /* Menu mobile */
  var toggle = $(".menu-toggle"), menu = $("#menu");
  function setMenu(open) {
    menu.classList.toggle("open", open);
    toggle.setAttribute("aria-expanded", String(open));
    $(".menu-label").textContent = open ? "Fermer" : "Menu";
  }
  toggle.addEventListener("click", function () { setMenu(!menu.classList.contains("open")); });
  $$("a", menu).forEach(function (a) { a.addEventListener("click", function () { setMenu(false); }); });
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape" && menu.classList.contains("open")) { setMenu(false); toggle.focus(); }
  });

  /* Rubrique active dans le menu */
  var navLinks = $$("#menu ul a");
  function markCurrent() {
    var current = "accueil";
    $$("main > section").forEach(function (s) {
      if (s.getBoundingClientRect().top <= 140) current = s.id;
    });
    navLinks.forEach(function (a) {
      if (a.getAttribute("href") === "#" + current) a.setAttribute("aria-current", "true");
      else a.removeAttribute("aria-current");
    });
  }
  window.addEventListener("scroll", markCurrent, { passive: true });
  markCurrent();

  /* Filtres du portfolio */
  $$(".filters button").forEach(function (button) {
    button.addEventListener("click", function () {
      var filter = button.dataset.filter;
      $$(".filters button").forEach(function (b) { b.setAttribute("aria-pressed", String(b === button)); });
      $$(".project").forEach(function (p) {
        p.hidden = filter !== "tous" && p.dataset.poles.split(" ").indexOf(filter) === -1;
      });
    });
  });

  /* Service présélectionné dans le devis */
  $$("[data-service], [data-plan]").forEach(function (a) {
    a.addEventListener("click", function () {
      $("#devis-service").value = a.dataset.service || "Formule " + a.dataset.plan;
    });
  });

  /* Coordonnées */
  var digits = String(config.whatsapp || "").replace(/\D/g, "");
  var channels = {
    telephone: config.telephone && { text: config.telephone, href: "tel:" + config.telephone.replace(/[^+\d]/g, "") },
    whatsapp: digits && { text: config.telephone && config.telephone.replace(/\D/g, "") === digits ? config.telephone : "+" + digits, href: "https://wa.me/" + digits },
    email: config.email && { text: config.email, href: "mailto:" + config.email }
  };
  function link(text, href) {
    var a = document.createElement("a");
    a.textContent = text; a.href = href;
    if (href.indexOf("https:") === 0) { a.target = "_blank"; a.rel = "noopener"; }
    return a;
  }
  $$("[data-channel]").forEach(function (item) {
    var data = channels[item.dataset.channel];
    if (!data) return;
    var value = $(".channel-value", item);
    value.textContent = "";
    value.appendChild(link(data.text, data.href));
  });
  $$("[data-social]").forEach(function (item) {
    var url = (config.reseaux || {})[item.dataset.social];
    if (!url || url.indexOf("https://") !== 0) return;
    var name = item.textContent;
    item.textContent = "";
    item.appendChild(link(name, url));
  });
  if (config.ville) $$("[data-city]").forEach(function (el) { el.textContent = config.ville; });
  ["responsable", "hebergeur"].forEach(function (key) {
    if (config[key]) $('[data-legal="' + key + '"]').textContent = config[key];
  });
  if (config.serviceFormulaire) {
    $('[data-legal="transmission"]').textContent = "Les formulaires sont transmis au studio par un service externe de traitement, via une connexion sécurisée.";
    $$('button[type="submit"]').forEach(function (b) { b.textContent = "Envoyer"; });
  }

  /* Fenêtres d'information */
  $$("[data-open]").forEach(function (b) {
    b.addEventListener("click", function () { $("#" + b.dataset.open).showModal(); });
  });

  /* Une demande depuis une fiche projet ferme la fiche */
  $$("dialog a[href^='#']").forEach(function (a) {
    a.addEventListener("click", function () { a.closest("dialog").close(); });
  });
  $$("dialog").forEach(function (d) {
    d.addEventListener("click", function (e) { if (e.target === d) d.close(); });
  });

  /* Formulaires */
  function validate(field) {
    var value = field.value.trim(), message = "";
    if (field.required && !value) message = "Ce champ est nécessaire.";
    else if (value && field.name === "contact") {
      var isMail = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(value);
      var isPhone = /^\+?[\d\s().-]+$/.test(value) && value.replace(/\D/g, "").length >= 8;
      if (!isMail && !isPhone) message = "Saisissez un e-mail valide ou un numéro d’au moins 8 chiffres.";
    }
    field.setAttribute("aria-invalid", String(Boolean(message)));
    field.setAttribute("aria-describedby", field.id + "-erreur");
    $("#" + field.id + "-erreur").textContent = message;
    return !message;
  }
  function compose(form) {
    var lines = [form.dataset.title + " — KreaNova Digital Studio", ""];
    $$("input, select, textarea", $(".fields", form)).forEach(function (f) {
      if (!f.value.trim()) return;
      var label = $('label[for="' + f.id + '"]').firstChild.textContent.trim();
      lines.push(label + " : " + f.value.trim());
    });
    return lines.join("\n");
  }

  $$("main form[data-title]").forEach(function (form) {
    var box = $(".result", form), output = $(".result-message", form);
    var title = $(".result-title", form), text = $(".result-text", form);
    var wa = $(".send-wa", form), mail = $(".send-mail", form), copy = $(".copy", form);
    var submit = $('button[type="submit"]', form);
    var fields = $$("input, select, textarea", $(".fields", form));

    fields.forEach(function (f) {
      f.addEventListener("input", function () {
        if (f.getAttribute("aria-invalid") === "true") validate(f);
        box.hidden = true; /* le message préparé n'est plus à jour */
      });
    });

    function show(heading, detail, message) {
      title.textContent = heading;
      text.textContent = detail;
      output.hidden = copy.hidden = !message;
      output.value = message || "";
      wa.hidden = !(message && digits);
      mail.hidden = !(message && config.email);
      if (message && digits) wa.href = "https://wa.me/" + digits + "?text=" + encodeURIComponent(message);
      if (message && config.email) mail.href = "mailto:" + config.email + "?subject=" + encodeURIComponent(form.dataset.title) + "&body=" + encodeURIComponent(message);
      copy.textContent = "Copier le message";
      box.hidden = false;
      box.focus();
    }
    function prepare(heading) {
      var ready = digits || config.email;
      show(heading || "Votre message est prêt",
        ready ? "Il n’est pas encore envoyé. Choisissez un moyen d’envoi ci-dessous."
              : "Il n’est pas encore envoyé. Les coordonnées du studio seront bientôt publiées ; vous pouvez copier ce message en attendant.",
        compose(form));
    }

    form.addEventListener("submit", function (e) {
      e.preventDefault();
      var invalid = fields.filter(function (f) { return !validate(f); });
      if (invalid.length) { box.hidden = true; invalid[0].focus(); return; }
      if (!config.serviceFormulaire) { prepare(); return; }
      submit.disabled = true;
      fetch(config.serviceFormulaire, { method: "POST", headers: { Accept: "application/json" }, body: new FormData(form) })
        .then(function (r) {
          if (!r.ok) throw new Error(r.status);
          form.reset();
          show("Votre demande a bien été envoyée", "Merci. Le studio vous répondra au contact indiqué.", "");
        })
        .catch(function () { prepare("L’envoi n’a pas abouti"); })
        .then(function () { submit.disabled = false; });
    });

    copy.addEventListener("click", function () {
      function fallback() { output.select(); copy.textContent = "Texte sélectionné : copiez-le"; }
      if (!navigator.clipboard) { fallback(); return; }
      navigator.clipboard.writeText(output.value).then(function () { copy.textContent = "Message copié"; }, fallback);
    });
  });

  $("#annee").textContent = new Date().getFullYear();
})();
