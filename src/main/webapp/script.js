const toggle = (questionSelector, drawerSelector, plusSelector) => {
  const q = document.querySelector(questionSelector);
  const d = document.querySelector(drawerSelector);
  const p = document.querySelector(plusSelector);
  if (!q || !d) return;
  q.addEventListener('click', () => {
    const isOpen = d.classList.toggle('open');
    if (p) p.textContent = isOpen ? 'x' : '+';
  });
};

toggle('.question1', '.drawer', '#plus');
toggle('.question2', '.drawer2', '#plus2');
toggle('.question3', '.drawer3', '#plus3');
toggle('.question4', '.drawer4', '#plus4');
toggle('.question5', '.drawer5', '#plus5');
toggle('.question6', '.drawer6', '#plus6');