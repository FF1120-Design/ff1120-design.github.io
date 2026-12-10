<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>烟花效果</title>
  <style>
    html, body {
      margin: 0;
      width: 100%;
      height: 100%;
      overflow: hidden;
      background: #090b20;
    }

    canvas {
      display: block;
    }
  </style>
</head>
<body>
  <canvas id="canvas"></canvas>

  <script>
    const canvas = document.getElementById("canvas");
    const ctx = canvas.getContext("2d");

    let width = innerWidth;
    let height = innerHeight;
    const particles = [];

    function resize() {
      const ratio = devicePixelRatio || 1;
      width = innerWidth;
      height = innerHeight;
      canvas.width = width * ratio;
      canvas.height = height * ratio;
      canvas.style.width = width + "px";
      canvas.style.height = height + "px";
      ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
    }

    class Particle {
      constructor(x, y, color, speed, angle) {
        this.x = x;
        this.y = y;
        this.vx = Math.cos(angle) * speed;
        this.vy = Math.sin(angle) * speed;
        this.color = color;
        this.alpha = 1;
        this.gravity = 0.04;
        this.decay = 0.012 + Math.random() * 0.008;
        this.size = 1.5 + Math.random() * 1.5;
      }

      update() {
        this.vx *= 0.99;
        this.vy *= 0.99;
        this.vy += this.gravity;
        this.x += this.vx;
        this.y += this.vy;
        this.alpha -= this.decay;
      }

      draw() {
        ctx.globalAlpha = Math.max(this.alpha, 0);
        ctx.fillStyle = this.color;
        ctx.beginPath();
        ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
        ctx.fill();
      }
    }

    function explode(x, y) {
      const hue = Math.floor(Math.random() * 360);
      const color = `hsl(${hue}, 100%, 65%)`;
      const count = 80 + Math.floor(Math.random() * 50);

      for (let i = 0; i < count; i++) {
        const angle = (Math.PI * 2 * i) / count + Math.random() * 0.1;
        const speed = 2 + Math.random() * 4;
        particles.push(new Particle(x, y, color, speed, angle));
      }
    }

    function animate() {
      ctx.fillStyle = "rgba(9, 11, 32, 0.18)";
      ctx.fillRect(0, 0, width, height);

      for (let i = particles.length - 1; i >= 0; i--) {
        const particle = particles[i];
        particle.update();
        particle.draw();

        if (particle.alpha <= 0) particles.splice(i, 1);
      }

      ctx.globalAlpha = 1;
      requestAnimationFrame(animate);
    }

    canvas.addEventListener("pointerdown", event => {
      explode(event.clientX, event.clientY);
    });

    window.addEventListener("resize", resize);

    resize();
    animate();

    setInterval(() => {
      explode(
        100 + Math.random() * (width - 200),
        80 + Math.random() * (height * 0.55)
      );
    }, 700);
  </script>
</body>
</html>
