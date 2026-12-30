document.documentElement.dataset.ready = "true";

const year = new Date().getFullYear();
const meta = document.querySelector(".meta");

if (meta && !meta.dataset.yearStamp) {
  meta.dataset.yearStamp = "true";
  meta.textContent = `${meta.textContent} · ${year}`;
}
