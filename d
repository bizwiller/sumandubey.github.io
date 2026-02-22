<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>The Curious Human with Suman Dubey</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400;1,700&family=DM+Sans:wght@300;400;500&family=Cormorant+Garamond:ital,wght@0,300;0,600;1,300;1,600&display=swap" rel="stylesheet">
  <style>
    :root {
      --gold: #C9A84C;
      --gold-light: #E8C97A;
      --gold-dim: #7a6230;
      --black: #0A0A0A;
      --black-soft: #111111;
      --black-card: #161616;
      --white: #F5F0E8;
      --white-dim: #9a9080;
      --border: rgba(201,168,76,0.2);
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }

    html { scroll-behavior: smooth; }

    body {
      background: var(--black);
      color: var(--white);
      font-family: 'DM Sans', sans-serif;
      overflow-x: hidden;
      cursor: none;
    }

    /* Custom cursor */
    .cursor {
      width: 10px; height: 10px;
      background: var(--gold);
      border-radius: 50%;
      position: fixed;
      pointer-events: none;
      z-index: 9999;
      transition: transform 0.15s ease;
    }
    .cursor-ring {
      width: 36px; height: 36px;
      border: 1px solid var(--gold);
      border-radius: 50%;
      position: fixed;
      pointer-events: none;
      z-index: 9998;
      transition: all 0.2s ease;
      opacity: 0.6;
    }

    /* Grain overlay */
    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 512 512' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.75' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
      pointer-events: none;
      z-index: 9997;
      opacity: 0.5;
    }

    /* NAV */
    nav {
      position: fixed;
      top: 0; left: 0; right: 0;
      z-index: 100;
      padding: 28px 60px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 1px solid transparent;
      transition: all 0.4s ease;
    }
    nav.scrolled {
      background: rgba(10,10,10,0.92);
      backdrop-filter: blur(12px);
      border-bottom: 1px solid var(--border);
      padding: 18px 60px;
    }
    .nav-logo {
      font-family: 'Playfair Display', serif;
      font-size: 1.1rem;
      font-weight: 700;
      color: var(--gold);
      letter-spacing: 0.05em;
    }
    .nav-links {
      display: flex;
      gap: 48px;
      list-style: none;
    }
    .nav-links a {
      color: var(--white-dim);
      text-decoration: none;
      font-size: 0.8rem;
      letter-spacing: 0.12em;
      text-transform: uppercase;
      transition: color 0.3s;
      font-weight: 500;
    }
    .nav-links a:hover { color: var(--gold); }

    /* HERO */
    .hero {
      min-height: 100vh;
      display: flex;
      align-items: center;
      position: relative;
      padding: 0 60px;
      overflow: hidden;
    }

    .hero-bg {
      position: absolute;
      inset: 0;
      background: 
        radial-gradient(ellipse 60% 60% at 75% 50%, rgba(201,168,76,0.08) 0%, transparent 70%),
        radial-gradient(ellipse 40% 40% at 20% 80%, rgba(201,168,76,0.04) 0%, transparent 60%);
    }

    .hero-lines {
      position: absolute;
      inset: 0;
      background-image: 
        linear-gradient(rgba(201,168,76,0.04) 1px, transparent 1px),
        linear-gradient(90deg, rgba(201,168,76,0.04) 1px, transparent 1px);
      background-size: 80px 80px;
      mask-image: radial-gradient(ellipse 80% 80% at 50% 50%, black 30%, transparent 80%);
    }

    .hero-content {
      position: relative;
      z-index: 2;
      max-width: 750px;
    }

    .hero-eyebrow {
      display: flex;
      align-items: center;
      gap: 16px;
      margin-bottom: 32px;
      opacity: 0;
      animation: fadeUp 0.8s ease 0.2s forwards;
    }
    .hero-eyebrow-line {
      width: 40px;
      height: 1px;
      background: var(--gold);
    }
    .hero-eyebrow span {
      font-size: 0.72rem;
      letter-spacing: 0.22em;
      text-transform: uppercase;
      color: var(--gold);
      font-weight: 500;
    }

    .hero-title {
      font-family: 'Playfair Display', serif;
      font-size: clamp(3.5rem, 7vw, 6.5rem);
      font-weight: 900;
      line-height: 1.0;
      margin-bottom: 12px;
      opacity: 0;
      animation: fadeUp 0.9s ease 0.4s forwards;
    }
    .hero-title em {
      font-style: italic;
      color: var(--gold);
    }

    .hero-subtitle {
      font-family: 'Cormorant Garamond', serif;
      font-size: clamp(1.1rem, 2vw, 1.5rem);
      font-style: italic;
      color: var(--white-dim);
      margin-bottom: 16px;
      opacity: 0;
      animation: fadeUp 0.9s ease 0.55s forwards;
      font-weight: 300;
    }

    .hero-host {
      font-size: 0.78rem;
      letter-spacing: 0.16em;
      text-transform: uppercase;
      color: var(--gold-dim);
      margin-bottom: 48px;
      opacity: 0;
      animation: fadeUp 0.9s ease 0.65s forwards;
    }

    .hero-desc {
      font-size: 1rem;
      line-height: 1.8;
      color: var(--white-dim);
      max-width: 520px;
      margin-bottom: 56px;
      opacity: 0;
      animation: fadeUp 0.9s ease 0.75s forwards;
    }

    .hero-cta {
      display: flex;
      gap: 20px;
      flex-wrap: wrap;
      opacity: 0;
      animation: fadeUp 0.9s ease 0.9s forwards;
    }

    .btn-primary {
      background: var(--gold);
      color: var(--black);
      padding: 16px 40px;
      font-size: 0.8rem;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      font-weight: 500;
      text-decoration: none;
      border: none;
      cursor: none;
      transition: all 0.3s ease;
      position: relative;
      overflow: hidden;
    }
    .btn-primary::before {
      content: '';
      position: absolute;
      inset: 0;
      background: var(--black);
      transform: translateX(-100%);
      transition: transform 0.3s ease;
    }
    .btn-primary:hover::before { transform: translateX(0); }
    .btn-primary span { position: relative; z-index: 1; }
    .btn-primary:hover span { color: var(--gold); }

    .btn-outline {
      border: 1px solid var(--border);
      color: var(--white-dim);
      padding: 16px 40px;
      font-size: 0.8rem;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      font-weight: 500;
      text-decoration: none;
      cursor: none;
      transition: all 0.3s ease;
    }
    .btn-outline:hover {
      border-color: var(--gold);
      color: var(--gold);
    }

    /* HERO RIGHT - abstract mic visual */
    .hero-visual {
      position: absolute;
      right: 60px;
      top: 50%;
      transform: translateY(-50%);
      opacity: 0;
      animation: fadeIn 1.2s ease 1s forwards;
    }
    .mic-circle {
      width: 320px;
      height: 320px;
      border-radius: 50%;
      border: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: center;
      position: relative;
    }
    .mic-circle::before {
      content: '';
      position: absolute;
      inset: -20px;
      border-radius: 50%;
      border: 1px solid rgba(201,168,76,0.08);
    }
    .mic-circle::after {
      content: '';
      position: absolute;
      inset: -40px;
      border-radius: 50%;
      border: 1px solid rgba(201,168,76,0.04);
    }
    .mic-inner {
      width: 200px;
      height: 200px;
      border-radius: 50%;
      background: radial-gradient(circle at 40% 40%, rgba(201,168,76,0.15), rgba(10,10,10,0.8));
      border: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 4rem;
      animation: pulse 3s ease-in-out infinite;
    }
    @keyframes pulse {
      0%, 100% { box-shadow: 0 0 0 0 rgba(201,168,76,0.1); }
      50% { box-shadow: 0 0 0 30px rgba(201,168,76,0); }
    }

    /* ABOUT / PHILOSOPHY */
    .section {
      padding: 120px 60px;
      position: relative;
    }

    .section-label {
      display: flex;
      align-items: center;
      gap: 16px;
      margin-bottom: 64px;
    }
    .section-label span {
      font-size: 0.68rem;
      letter-spacing: 0.22em;
      text-transform: uppercase;
      color: var(--gold);
      font-weight: 500;
    }
    .section-label::after {
      content: '';
      flex: 1;
      max-width: 80px;
      height: 1px;
      background: var(--border);
    }

    .about-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
    }

    .about-text h2 {
      font-family: 'Playfair Display', serif;
      font-size: clamp(2rem, 3.5vw, 3rem);
      font-weight: 700;
      line-height: 1.2;
      margin-bottom: 32px;
    }
    .about-text h2 em {
      font-style: italic;
      color: var(--gold);
    }
    .about-text p {
      color: var(--white-dim);
      line-height: 1.9;
      font-size: 0.97rem;
      margin-bottom: 24px;
    }

    .host-card {
      background: var(--black-card);
      border: 1px solid var(--border);
      padding: 48px;
      position: relative;
      overflow: hidden;
    }
    .host-card::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 2px;
      background: linear-gradient(90deg, transparent, var(--gold), transparent);
    }
    .host-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background: linear-gradient(135deg, var(--gold-dim), var(--gold));
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Playfair Display', serif;
      font-size: 2rem;
      font-weight: 700;
      color: var(--black);
      margin-bottom: 24px;
    }
    .host-name {
      font-family: 'Playfair Display', serif;
      font-size: 1.6rem;
      font-weight: 700;
      margin-bottom: 6px;
    }
    .host-title {
      font-size: 0.75rem;
      letter-spacing: 0.16em;
      text-transform: uppercase;
      color: var(--gold);
      margin-bottom: 24px;
    }
    .host-bio {
      color: var(--white-dim);
      line-height: 1.8;
      font-size: 0.92rem;
    }

    /* EPISODES */
    .episodes-section {
      background: var(--black-soft);
      border-top: 1px solid var(--border);
      border-bottom: 1px solid var(--border);
    }

    .episodes-grid {
      display: grid;
      gap: 1px;
      background: var(--border);
    }

    .episode-card {
      background: var(--black-soft);
      padding: 48px;
      display: grid;
      grid-template-columns: auto 1fr auto;
      gap: 40px;
      align-items: center;
      transition: background 0.3s;
      cursor: none;
    }
    .episode-card:hover { background: var(--black-card); }

    .ep-number {
      font-family: 'Cormorant Garamond', serif;
      font-size: 3rem;
      font-weight: 300;
      color: var(--gold-dim);
      font-style: italic;
      min-width: 60px;
    }

    .ep-content {}
    .ep-tag {
      font-size: 0.65rem;
      letter-spacing: 0.2em;
      text-transform: uppercase;
      color: var(--gold);
      margin-bottom: 10px;
    }
    .ep-title {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      font-weight: 700;
      margin-bottom: 10px;
      line-height: 1.3;
    }
    .ep-desc {
      color: var(--white-dim);
      font-size: 0.88rem;
      line-height: 1.7;
    }

    .ep-meta {
      text-align: right;
      white-space: nowrap;
    }
    .ep-duration {
      font-size: 0.75rem;
      letter-spacing: 0.1em;
      color: var(--white-dim);
      margin-bottom: 16px;
    }
    .ep-play {
      width: 48px;
      height: 48px;
      border: 1px solid var(--border);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-left: auto;
      font-size: 0.9rem;
      transition: all 0.3s;
      color: var(--gold);
      cursor: none;
    }
    .episode-card:hover .ep-play {
      background: var(--gold);
      color: var(--black);
      border-color: var(--gold);
    }

    /* LISTEN ON */
    .platforms-section {
      text-align: center;
      padding: 100px 60px;
    }
    .platforms-title {
      font-family: 'Playfair Display', serif;
      font-size: 1.8rem;
      font-style: italic;
      margin-bottom: 56px;
      color: var(--white-dim);
    }
    .platforms-grid {
      display: flex;
      gap: 20px;
      justify-content: center;
      flex-wrap: wrap;
    }
    .platform-pill {
      border: 1px solid var(--border);
      padding: 16px 32px;
      font-size: 0.8rem;
      letter-spacing: 0.12em;
      text-transform: uppercase;
      color: var(--white-dim);
      text-decoration: none;
      cursor: none;
      transition: all 0.3s;
    }
    .platform-pill:hover {
      border-color: var(--gold);
      color: var(--gold);
    }

    /* NEWSLETTER */
    .newsletter {
      padding: 100px 60px;
      background: var(--black-card);
      border-top: 1px solid var(--border);
      text-align: center;
    }
    .newsletter h2 {
      font-family: 'Playfair Display', serif;
      font-size: clamp(1.8rem, 3vw, 2.8rem);
      font-weight: 700;
      margin-bottom: 16px;
    }
    .newsletter p {
      color: var(--white-dim);
      margin-bottom: 48px;
      font-size: 0.97rem;
    }
    .newsletter-form {
      display: flex;
      gap: 0;
      max-width: 480px;
      margin: 0 auto;
    }
    .newsletter-input {
      flex: 1;
      background: var(--black);
      border: 1px solid var(--border);
      border-right: none;
      padding: 18px 24px;
      color: var(--white);
      font-family: 'DM Sans', sans-serif;
      font-size: 0.9rem;
      outline: none;
      transition: border-color 0.3s;
    }
    .newsletter-input:focus { border-color: var(--gold); }
    .newsletter-input::placeholder { color: var(--white-dim); }
    .newsletter-btn {
      background: var(--gold);
      color: var(--black);
      border: none;
      padding: 18px 32px;
      font-size: 0.75rem;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      font-weight: 600;
      cursor: none;
      font-family: 'DM Sans', sans-serif;
      transition: opacity 0.3s;
    }
    .newsletter-btn:hover { opacity: 0.85; }

    /* FOOTER */
    footer {
      padding: 60px;
      border-top: 1px solid var(--border);
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 24px;
    }
    .footer-logo {
      font-family: 'Playfair Display', serif;
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--gold);
    }
    .footer-copy {
      font-size: 0.75rem;
      color: var(--white-dim);
      letter-spacing: 0.05em;
    }
    .footer-links {
      display: flex;
      gap: 32px;
    }
    .footer-links a {
      font-size: 0.75rem;
      color: var(--white-dim);
      text-decoration: none;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      transition: color 0.3s;
    }
    .footer-links a:hover { color: var(--gold); }

    /* DIVIDER */
    .gold-divider {
      width: 60px;
      height: 1px;
      background: var(--gold);
      margin: 48px 0;
    }

    /* Animations */
    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }
    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    .reveal {
      opacity: 0;
      transform: translateY(24px);
      transition: opacity 0.7s ease, transform 0.7s ease;
    }
    .reveal.visible {
      opacity: 1;
      transform: translateY(0);
    }

    /* Scrollbar */
    ::-webkit-scrollbar { width: 4px; }
    ::-webkit-scrollbar-track { background: var(--black); }
    ::-webkit-scrollbar-thumb { background: var(--gold-dim); }

    @media (max-width: 900px) {
      nav, .section, .newsletter, footer { padding-left: 28px; padding-right: 28px; }
      .hero { padding: 120px 28px 80px; min-height: auto; }
      .hero-visual { display: none; }
      .about-grid { grid-template-columns: 1fr; gap: 48px; }
      .episode-card { grid-template-columns: 1fr; gap: 20px; }
      .ep-number { font-size: 2rem; }
      .ep-meta { text-align: left; display: flex; align-items: center; gap: 20px; }
      .ep-play { margin-left: 0; }
      footer { flex-direction: column; align-items: flex-start; }
    }
  </style>
</head>
<body>

  <!-- Custom Cursor -->
  <div class="cursor" id="cursor"></div>
  <div class="cursor-ring" id="cursorRing"></div>

  <!-- NAV -->
  <nav id="navbar">
    <div class="nav-logo">TCH</div>
    <ul class="nav-links">
      <li><a href="#about">About</a></li>
      <li><a href="#episodes">Episodes</a></li>
      <li><a href="#listen">Listen</a></li>
      <li><a href="#newsletter">Subscribe</a></li>
    </ul>
  </nav>

  <!-- HERO -->
  <section class="hero">
    <div class="hero-bg"></div>
    <div class="hero-lines"></div>
    <div class="hero-content">
      <div class="hero-eyebrow">
        <div class="hero-eyebrow-line"></div>
        <span>A Podcast by Suman Dubey</span>
      </div>
      <h1 class="hero-title">The<br><em>Curious</em><br>Human</h1>
      <p class="hero-subtitle">Where real stories meet radical honesty.</p>
      <p class="hero-host">Hosted by Suman Dubey</p>
      <p class="hero-desc">Deep conversations with people who've lived fully, failed bravely, and grown in ways that can't be taught — only lived. Every episode is a window into a different kind of becoming.</p>
      <div class="hero-cta">
        <a href="#episodes" class="btn-primary"><span>Listen Now</span></a>
        <a href="#about" class="btn-outline">About the Show</a>
      </div>
    </div>
    <div class="hero-visual">
      <div class="mic-circle">
        <div class="mic-inner">🎙️</div>
      </div>
    </div>
  </section>

  <!-- ABOUT -->
  <section class="section" id="about">
    <div class="section-label"><span>About the Show</span></div>
    <div class="about-grid">
      <div class="about-text reveal">
        <h2>Stories that <em>change</em> how you see yourself.</h2>
        <div class="gold-divider"></div>
        <p>The Curious Human is built on a simple belief: that every person carries a story powerful enough to transform the way we think about growth, struggle, and possibility.</p>
        <p>Each week, Suman Dubey sits down with remarkable individuals — entrepreneurs, artists, thinkers, and everyday heroes — to uncover the real moments that shaped them. Not the highlight reel. The turning points.</p>
        <p>No scripts. No filters. Just honest, searching conversations that leave you thinking long after the episode ends.</p>
      </div>
      <div class="host-card reveal">
        <div class="host-avatar">S</div>
        <div class="host-name">Suman Dubey</div>
        <div class="host-title">Host & Creator</div>
        <p class="host-bio">Suman is a deeply curious mind with a passion for understanding what makes people who they are. Through The Curious Human, he brings his natural gift for listening and his love of meaningful conversation to life — one story at a time.</p>
      </div>
    </div>
  </section>

  <!-- EPISODES -->
  <section class="episodes-section section" id="episodes">
    <div class="section-label"><span>Latest Episodes</span></div>
    <div class="episodes-grid">

      <div class="episode-card reveal">
        <div class="ep-number">01</div>
        <div class="ep-content">
          <div class="ep-tag">Personal Growth · Identity</div>
          <div class="ep-title">The Art of Starting Over — When Everything Falls Apart</div>
          <p class="ep-desc">A raw conversation about reinvention, identity, and finding meaning in the mess of life's unexpected turns.</p>
        </div>
        <div class="ep-meta">
          <div class="ep-duration">52 min</div>
          <div class="ep-play">▶</div>
        </div>
      </div>

      <div class="episode-card reveal">
        <div class="ep-number">02</div>
        <div class="ep-content">
          <div class="ep-tag">Resilience · Mindset</div>
          <div class="ep-title">Failing Forward — Why Your Worst Moments Are Your Best Teachers</div>
          <p class="ep-desc">How do you turn rock bottom into a foundation? A deeply honest look at failure as a growth catalyst.</p>
        </div>
        <div class="ep-meta">
          <div class="ep-duration">48 min</div>
          <div class="ep-play">▶</div>
        </div>
      </div>

      <div class="episode-card reveal">
        <div class="ep-number">03</div>
        <div class="ep-content">
          <div class="ep-tag">Relationships · Purpose</div>
          <div class="ep-title">What We Owe Each Other — On Connection, Loss, and Living with Intention</div>
          <p class="ep-desc">A meditation on how our relationships define us — and what happens when we lose the ones we love most.</p>
        </div>
        <div class="ep-meta">
          <div class="ep-duration">61 min</div>
          <div class="ep-play">▶</div>
        </div>
      </div>

    </div>
  </section>

  <!-- PLATFORMS -->
  <section class="platforms-section" id="listen">
    <p class="platforms-title reveal">Listen wherever you get your podcasts</p>
    <div class="platforms-grid reveal">
      <a href="#" class="platform-pill">🎵 Spotify</a>
      <a href="#" class="platform-pill">🎙 Apple Podcasts</a>
      <a href="#" class="platform-pill">▶ YouTube</a>
      <a href="#" class="platform-pill">☁ Amazon Music</a>
      <a href="#" class="platform-pill">📻 Google Podcasts</a>
    </div>
  </section>

  <!-- NEWSLETTER -->
  <section class="newsletter" id="newsletter">
    <h2 class="reveal">Never miss a conversation.</h2>
    <p class="reveal">Get new episodes, guest announcements, and Suman's personal reflections delivered to your inbox.</p>
    <div class="newsletter-form reveal">
      <input class="newsletter-input" type="email" placeholder="your@email.com" />
      <button class="newsletter-btn">Subscribe</button>
    </div>
  </section>

  <!-- FOOTER -->
  <footer>
    <div class="footer-logo">The Curious Human</div>
    <div class="footer-copy">© 2026 Suman Dubey · All rights reserved</div>
    <div class="footer-links">
      <a href="#">Instagram</a>
      <a href="#">YouTube</a>
      <a href="#">Contact</a>
    </div>
  </footer>

  <script>
    // Custom cursor
    const cursor = document.getElementById('cursor');
    const ring = document.getElementById('cursorRing');
    let mx = 0, my = 0, rx = 0, ry = 0;
    document.addEventListener('mousemove', e => {
      mx = e.clientX; my = e.clientY;
      cursor.style.left = mx - 5 + 'px';
      cursor.style.top = my - 5 + 'px';
    });
    function animateRing() {
      rx += (mx - rx - 18) * 0.15;
      ry += (my - ry - 18) * 0.15;
      ring.style.left = rx + 'px';
      ring.style.top = ry + 'px';
      requestAnimationFrame(animateRing);
    }
    animateRing();

    document.querySelectorAll('a, button, .episode-card').forEach(el => {
      el.addEventListener('mouseenter', () => {
        cursor.style.transform = 'scale(2)';
        ring.style.transform = 'scale(1.5)';
        ring.style.opacity = '0.3';
      });
      el.addEventListener('mouseleave', () => {
        cursor.style.transform = 'scale(1)';
        ring.style.transform = 'scale(1)';
        ring.style.opacity = '0.6';
      });
    });

    // Navbar scroll
    const navbar = document.getElementById('navbar');
    window.addEventListener('scroll', () => {
      navbar.classList.toggle('scrolled', window.scrollY > 40);
    });

    // Reveal on scroll
    const reveals = document.querySelectorAll('.reveal');
    const observer = new IntersectionObserver(entries => {
      entries.forEach((e, i) => {
        if (e.isIntersecting) {
          setTimeout(() => e.target.classList.add('visible'), i * 80);
          observer.unobserve(e.target);
        }
      });
    }, { threshold: 0.1 });
    reveals.forEach(r => observer.observe(r));

    // Newsletter button
    document.querySelector('.newsletter-btn').addEventListener('click', () => {
      const input = document.querySelector('.newsletter-input');
      if (input.value.includes('@')) {
        document.querySelector('.newsletter-btn').textContent = '✓ Subscribed!';
        input.value = '';
      }
    });
  </script>
</body>
</html>
