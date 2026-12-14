// main.js: Scenario Kinetic Film boot + Responsive 1920x1080 Stage Scaler + Web Audio Beat-Synced Synth Engine
import { configure, setPalette, DUR, FPS, BPM } from './core.js';
import { Film } from './compositor.js';
import { inertSvg } from './sanitize.js';
import { checkSpec } from './validate.js';

const problems = (window.__problems = []);
const report = (level, msg) => {
  problems.push({ level, msg });
  (level === 'error' ? console.error : console.warn)(`${level}: ${msg}`);
};

// Auto-fit 1920x1080 stage cleanly into any viewport (390px mobile side-pane up to 4K cinema monitor)
function fitStage() {
  const wrap = document.getElementById('viewportWrap');
  const frame = document.getElementById('stageFrame');
  if (!wrap || !frame) return;
  const rect = wrap.getBoundingClientRect();
  const scale = Math.min((rect.width - 8) / 1920, (rect.height - 8) / 1080, 1.0);
  frame.style.transform = `translate(-50%, -50%) scale(${Math.max(0.15, scale).toFixed(4)})`;
}
addEventListener('resize', fitStage);
fitStage();

// Procedural Web Audio Soundtrack & Cue Synth (60Hz Heartbeat Sub-Kick + 5G Crystalline Pulse + Impact Drops)
class ViettelAudioEngine {
  constructor(bpm) {
    this.bpm = bpm;
    this.ctx = null;
    this.muted = false;
    this.lastBeatPlayed = -1;
    this.playedCues = new Set();
  }

  ensure() {
    if (!this.ctx) {
      const AC = window.AudioContext || window.webkitAudioContext;
      if (AC) this.ctx = new AC();
    }
    if (this.ctx && this.ctx.state === 'suspended') this.ctx.resume();
  }

  reset(t) {
    this.lastBeatPlayed = Math.floor((t * this.bpm) / 60) - 1;
    this.playedCues.clear();
  }

  triggerKick(gainVal = 0.36, pitch = 118) {
    if (!this.ctx || this.muted) return;
    const now = this.ctx.currentTime;
    const osc = this.ctx.createOscillator();
    const g = this.ctx.createGain();
    osc.type = 'sine';
    osc.frequency.setValueAtTime(pitch, now);
    osc.frequency.exponentialRampToValueAtTime(42, now + 0.16);
    g.gain.setValueAtTime(gainVal, now);
    g.gain.exponentialRampToValueAtTime(0.001, now + 0.22);
    osc.connect(g).connect(this.ctx.destination);
    osc.start(now);
    osc.stop(now + 0.23);
  }

  triggerPulseNote(freq, dur = 0.18, gainVal = 0.08) {
    if (!this.ctx || this.muted) return;
    const now = this.ctx.currentTime;
    const osc = this.ctx.createOscillator();
    const g = this.ctx.createGain();
    osc.type = 'triangle';
    osc.frequency.setValueAtTime(freq, now);
    g.gain.setValueAtTime(0.001, now);
    g.gain.linearRampToValueAtTime(gainVal, now + 0.015);
    g.gain.exponentialRampToValueAtTime(0.001, now + dur);
    osc.connect(g).connect(this.ctx.destination);
    osc.start(now);
    osc.stop(now + dur + 0.02);
  }

  triggerImpact() {
    if (!this.ctx || this.muted) return;
    this.triggerKick(0.55, 165);
    this.triggerPulseNote(440, 0.45, 0.12);
    this.triggerPulseNote(659.25, 0.5, 0.09);
  }

  tick(t, cues) {
    if (!this.ctx || this.muted) return;
    const beatFloat = (t * this.bpm) / 60;
    const beatInt = Math.floor(beatFloat);

    // Stop music bed cleanly at Logo hit (beat 54) per scenario-kinetic-film craft rule
    if (beatInt > this.lastBeatPlayed && beatInt >= 0 && beatInt < 54) {
      this.lastBeatPlayed = beatInt;
      // Heartbeat double-pulse pattern on downbeats
      if (beatInt % 2 === 0) {
        this.triggerKick(0.32, 112);
      } else {
        this.triggerKick(0.18, 92);
      }
      // Heroic 5G arpeggio scale (D minor -> F major -> Bb -> C)
      const scale = [293.66, 349.23, 440.0, 523.25, 587.33, 440.0, 349.23, 392.0];
      this.triggerPulseNote(scale[beatInt % scale.length], 0.16, 0.075);
    }

    // Fire registered film cues
    if (Array.isArray(cues)) {
      cues.forEach((c, idx) => {
        const cueTime = c.t ?? (Array.isArray(c) ? (c[0] * 60) / this.bpm : -1);
        if (cueTime >= 0 && Math.abs(t - cueTime) < 0.06 && !this.playedCues.has(idx)) {
          this.playedCues.add(idx);
          this.triggerImpact();
        }
      });
    }
  }
}

async function boot() {
  const spec = (await import('./spec.js')).default;
  for (const p of checkSpec(spec)) report(p.level, p.msg);
  if (problems.some((p) => p.level === 'error')) return null;

  configure(spec);
  setPalette(spec.palette || {});

  if (document.fonts) {
    await Promise.allSettled([
      document.fonts.load('900 120px Archivo'),
      document.fonts.load('800 40px "Be Vietnam Pro"'),
      document.fonts.load('600 20px "JetBrains Mono"'),
    ]);
    await Promise.race([document.fonts.ready, new Promise((r) => setTimeout(r, 2500))]);
  }

  const files = ['spec.js', 'blocks.js', 'core.js', 'compositor.js', 'main.js', 'index.html'];
  const texts = [];
  for (const u of files) {
    texts.push(await fetch(u).then((r) => (r.ok ? r.text() : '')).catch(() => ''));
  }
  const src = {
    code: texts.slice(0, 2).join('\n'),
    lines: texts.reduce((n, s) => n + (s ? s.trimEnd().split('\n').length : 0), 0),
  };

  const logo = spec.logo
    ? await fetch(spec.logo).then((r) => (r.ok ? r.text() : '')).then((t) => inertSvg(t)).catch(() => '')
    : '';

  const film = new Film(document.getElementById('root'), { src, logo, spec });
  window.__film = {
    title: spec.title || '',
    dur: DUR,
    fps: FPS,
    bpm: BPM,
    cues: film.cues,
    lines: src.lines,
  };
  window.__seek = (t) => film.render(t);

  // Open on beat 1.2 (hero 3D 'NHỊP TIM' frame) when t=0 is not explicitly requested so initial preview frame is expressive
  const initialParam = new URLSearchParams(location.search).get('t');
  const startT = initialParam !== null ? +initialParam : (1.35 * 60) / BPM;
  film.render(startT);
  fitStage();
  return { film, startT, spec };
}

let booted = null;
try {
  booted = await boot();
} catch (e) {
  report('error', `Film build error: ${(e && e.stack) || e}`);
}
window.__ready = true;

if (!booted) {
  const box = document.createElement('pre');
  box.className = 'problems';
  box.textContent = problems.map((p) => `${p.level}: ${p.msg}`).join('\n');
  document.body.appendChild(box);
} else {
  const { film, startT, spec } = booted;
  const audio = new ViettelAudioEngine(BPM);
  const bar = document.getElementById('scrubber');
  const label = document.getElementById('timeLabel');
  const btnPlay = document.getElementById('btnPlay');
  const btnRestart = document.getElementById('btnRestart');
  const btnMute = document.getElementById('btnMute');
  const btnFullscreen = document.getElementById('btnFullscreen');

  let t = startT;
  let playing = false;
  let last = performance.now();
  bar.max = DUR;

  const show = () => {
    film.render(t);
    bar.value = t;
    const beat = (t * BPM) / 60;
    label.textContent = `${t.toFixed(2).padStart(5, '0')}s · Beat ${beat.toFixed(1)} / ${spec.beats}`;
  };

  const togglePlay = (forceFromZero = false) => {
    audio.ensure();
    if (forceFromZero) {
      t = 0;
      playing = true;
    } else {
      if (!playing && (t >= DUR - 0.08 || t === startT)) t = 0;
      playing = !playing;
    }
    audio.reset(t);
    last = performance.now();
    btnPlay.textContent = playing ? '⏸ Tạm dừng' : '▶ Tiếp tục phát';
    show();
  };

  btnPlay.onclick = () => togglePlay(false);
  btnRestart.onclick = () => togglePlay(true);
  btnMute.onclick = () => {
    audio.muted = !audio.muted;
    btnMute.setAttribute('aria-pressed', String(audio.muted));
    btnMute.textContent = audio.muted ? '🔇 Âm thanh: Tắt' : '🔊 Âm thanh: Bật';
  };
  btnFullscreen.onclick = () => {
    if (!document.fullscreenElement) document.documentElement.requestFullscreen?.();
    else document.exitFullscreen?.();
  };

  bar.oninput = () => {
    t = +bar.value;
    audio.reset(t);
    show();
  };

  addEventListener('keydown', (e) => {
    if (e.code === 'Space') { e.preventDefault(); togglePlay(false); }
    if (e.code === 'ArrowRight') { t = Math.min(DUR, t + 60 / BPM); audio.reset(t); show(); }
    if (e.code === 'ArrowLeft') { t = Math.max(0, t - 60 / BPM); audio.reset(t); show(); }
  });

  const loop = (now) => {
    if (playing) {
      t += (now - last) / 1000;
      if (t >= DUR) {
        t = 0;
        audio.reset(0);
      }
      audio.tick(t, film.cues);
      show();
    }
    last = now;
    requestAnimationFrame(loop);
  };
  requestAnimationFrame(loop);
  show();
}
