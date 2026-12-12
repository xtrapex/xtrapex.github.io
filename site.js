"use strict";

const platform = document.querySelector("#platform");
const download = document.querySelector("#download-link");
const info = document.querySelector("#download-info");
const help = document.querySelector("#install-help");

function updateDownload() {
  const selected = platform.selectedOptions[0];
  if (!selected) return;
  download.href = "GAMES/" + encodeURIComponent(selected.value);
  download.download = selected.value;
  info.textContent = selected.dataset.info;
  help.textContent = selected.dataset.help;
}

platform.addEventListener("change", updateDownload);
window.addEventListener("pageshow", updateDownload);
updateDownload();

const lightbox = document.querySelector("#gallery-dialog");
const preview = document.querySelector("#gallery-image");
const caption = document.querySelector("#gallery-caption");

if (typeof lightbox.showModal === "function") {
  document.querySelectorAll(".still").forEach((link) => {
    link.addEventListener("click", (event) => {
      if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      preview.src = link.href;
      preview.alt = link.querySelector("img").alt;
      caption.textContent = link.dataset.caption;
      lightbox.showModal();
    });
  });
  lightbox.addEventListener("click", (event) => {
    if (event.target === lightbox) lightbox.close();
  });
}
