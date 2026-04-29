(function () {
  var yearEl = document.getElementById("year");
  if (yearEl) {
    yearEl.textContent = String(new Date().getFullYear());
  }

  /**
   * Analytics (GA4): replace with real Measurement ID before launch.
   * Documented in README as GA_MEASUREMENT_ID. Skips network if still placeholder.
   */
  var GA_MEASUREMENT_ID = "G-REPLACE_ME";
  if (
    !GA_MEASUREMENT_ID ||
    GA_MEASUREMENT_ID.indexOf("REPLACE") !== -1
  ) {
    return;
  }

  var s = document.createElement("script");
  s.async = true;
  s.src =
    "https://www.googletagmanager.com/gtag/js?id=" +
    encodeURIComponent(GA_MEASUREMENT_ID);
  document.head.appendChild(s);

  window.dataLayer = window.dataLayer || [];
  function gtag() {
    window.dataLayer.push(arguments);
  }
  window.gtag = gtag;
  gtag("js", new Date());
  gtag("config", GA_MEASUREMENT_ID, { anonymize_ip: true });
})();
