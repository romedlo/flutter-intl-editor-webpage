function updateSlider(e) {
  const container = e.currentTarget;
  const afterImage = container.querySelector('.image-after');
  const sliderLine = container.querySelector('.slider-line');
  
  if (!afterImage || !sliderLine) return;
  
  const rect = container.getBoundingClientRect();
  const x = e.clientX - rect.left;
  const percent = Math.max(0, Math.min(100, (x / rect.width) * 100));
  
  afterImage.style.clipPath = `polygon(0 0, ${percent}% 0, ${percent}% 100%, 0 100%)`;
  afterImage.style.webkitClipPath = `polygon(0 0, ${percent}% 0, ${percent}% 100%, 0 100%)`;
  sliderLine.style.left = `${percent}%`;
}
