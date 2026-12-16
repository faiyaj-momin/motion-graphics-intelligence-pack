const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
const requestLine = document.querySelector("#request-line");
const responseLine = document.querySelector("#response-line");
const requestToken = document.querySelector("#request-token");
const responseToken = document.querySelector("#response-token");
const confirmation = document.querySelector(".confirmation");
const nodes = [...document.querySelectorAll(".node-group")];
const edges = [...document.querySelectorAll(".edge-request, .edge-response")];

let player;

function setStaticEnd() {
  nodes.forEach((node) => node.animate([{ opacity: 1 }], { duration: 1, fill: "forwards" }));
  edges.forEach((edge) => edge.style.opacity = "1");
  confirmation.style.opacity = "1";
}

function buildAnimation() {
  const effects = [];
  nodes.forEach((node, index) => {
    node.style.opacity = "0";
    effects.push({
      element: node,
      keyframes: [
        { opacity: 0, transform: "translateY(18px)" },
        { opacity: 1, transform: "translateY(0)" }
      ],
      options: { duration: 420, delay: 100 + index * 90, easing: "cubic-bezier(.16,1,.3,1)", fill: "both" }
    });
  });

  [requestLine, responseLine].forEach((line) => {
    const length = line.getTotalLength();
    line.style.strokeDasharray = `${length}`;
    line.style.strokeDashoffset = `${length}`;
  });

  effects.push({
    element: requestLine,
    keyframes: [{ opacity: 1, strokeDashoffset: requestLine.getTotalLength() }, { opacity: 1, strokeDashoffset: 0 }],
    options: { duration: 1800, delay: 900, easing: "linear", fill: "both" }
  });
  effects.push({
    element: responseLine,
    keyframes: [{ opacity: 1, strokeDashoffset: responseLine.getTotalLength() }, { opacity: 1, strokeDashoffset: 0 }],
    options: { duration: 1400, delay: 3300, easing: "linear", fill: "both" }
  });

  confirmation.style.opacity = "0";
  effects.push({
    element: confirmation,
    keyframes: [{ opacity: 0, transform: "translateY(12px)" }, { opacity: 1, transform: "translateY(0)" }],
    options: { duration: 500, delay: 5200, easing: "ease-out", fill: "both" }
  });

  return effects.flatMap(({ element, keyframes, options }) => element.animate(keyframes, options));
}

function play() {
  if (reduceMotion.matches) {
    setStaticEnd();
    return;
  }
  if (player && player.length) {
    player.forEach((animation) => animation.play());
    return;
  }
  player = buildAnimation();
}

document.querySelector("#play").addEventListener("click", play);
document.querySelector("#pause").addEventListener("click", () => player?.forEach((animation) => animation.pause()));
document.querySelector("#reset").addEventListener("click", () => {
  player?.forEach((animation) => animation.cancel());
  player = null;
  nodes.forEach((node) => { node.style.opacity = "1"; node.style.transform = ""; });
  [requestLine, responseLine].forEach((line) => {
    line.style.opacity = "0";
    line.style.strokeDashoffset = `${line.getTotalLength()}`;
  });
  confirmation.style.opacity = "0";
  requestToken.style.opacity = "0";
  responseToken.style.opacity = "0";
});

reduceMotion.addEventListener?.("change", () => {
  if (reduceMotion.matches) setStaticEnd();
});
