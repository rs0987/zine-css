const theme = new URLSearchParams(location.search).get("theme");
if (["light", "dark", "craft", "cherry", "cobalt", "viridian"].includes(theme)) {
  document.documentElement.dataset.theme = theme;
}

document.addEventListener("DOMContentLoaded", () => {
  const currentTheme = document.documentElement.dataset.theme
    ?? (matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");
  for (const element of document.querySelectorAll("[data-for-theme]")) {
    element.hidden = element.dataset.forTheme !== currentTheme;
  }
});
