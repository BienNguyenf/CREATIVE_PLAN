// spec.js: VIETTEL — KHƠI MẠCH TỪ TIM · BẬT SỨC MẠNH VIỆT (25.6s Kinetic Brand Launch Film)
// Built on Scenario Labs' scenario-kinetic-film engine (64 beats @ 150 BPM, 60 FPS).
import { Words, Picture, Counters, Fly, Hero, Logo } from './blocks.js';

export default {
  title: 'Viettel',
  bpm: 150,
  beats: 64,
  fps: 60,
  palette: {
    bg: '#070B14',     // Cool Obsidian Shadow
    paper: '#F8FAFC',  // Luminous Ivory-White
    accent: '#EE0033', // Viettel Signal Crimson
    hot: '#FBBF24',    // Warm Optical Amber
    ink: '#090D16',    // Deep Ink on Light/Accent Grounds
  },
  hud: 'VIETTEL  ·  KHƠI MẠCH TỪ TIM  ·  5G & AI',
  hudOut: [53, 55],
  logo: 'logo.svg',
  sounds: { heartbeat: 1, pulse: 0, hit: 1, slash: -1 },
  cues: [
    [1, 'heartbeat', 1],
    [3, 'pulse', 0.9],
    [8, 'hit', 1.2],
    [16, 'pulse', 1],
    [27, 'hit', 1],
    [38, 'heartbeat', 1],
    [46, 'hit', 1.1],
    [54, 'hit', 1.3],
  ],

  scenes: [
    // SCENE 1 (Beats 0..8): Converging optical charge -> Heartbeat -> Silicon -> Purpose
    [Words, 0, 8, {
      charge: true,
      shots: [
        { at: 1, style: 'punch3d', text: 'NHỊP TIM', fx: 'punch', size: 230 },
        { at: 2.5, style: 'slam', text: 'VI MẠCH', ground: 'accent', size: 250 },
        { at: 4, style: 'stack', text: ['CÔNG NGHỆ', 'TỪ TRÁI TIM'], ground: 'paper', in: 'whipX', fx: 'none', size: 175 },
        { at: 6, style: 'split', text: ['THEO CÁCH', 'CỦA BẠN'], in: 'whipY', fx: 'punch', big: true, size: 205 },
      ],
    }],

    // SCENE 2 (Beats 8..16): 16:9 Key Visual Cut-In — Typography anchored left (x=470) away from Chip at x=1380
    [Picture, 8, 16, {
      src: '../assets/key-visual-art.jpg',
      reveal: 'slash',
      weather: 'rain',
      focus: [0.72, 0.48],
      tint: 0.42,
      x: 470,
      y: 540,
      size: 120,
      words: [
        [1, 'MẠCH 5G', 'paper'],
        [3.2, 'TỰ CHỦ', 'accent'],
        [5.5, 'TOÀN TRÌNH', 'paper'],
      ],
      cutIns: [
        [4.5, 1.48, [0.72, 0.50], 'pulse'],
      ],
    }],

    // SCENE 3 (Beats 16..27): National Core Tech Scale Counters
    [Counters, 16, 27, {
      title: 'NĂNG LỰC CÔNG NGHỆ LÕI MAKE IN VIETNAM',
      source:
        'const VIETTEL_CORE = {\n' +
        '  chip5G: "5G DFE · 1,000,000,000,000 OPS/s",\n' +
        '  coverage: "63/63 Tinh Thanh · Bien Cuong & Hai Dao",\n' +
        '  ecosystem: ["Human AI", "Sovereign Cloud", "Cyber Security"],\n' +
        '  ethos: "Technology with Heart — Theo cach cua ban"\n' +
        '};\n',
      counters: [
        ['63/63', 'TỈNH THÀNH PHỦ SÓNG 5G'],
        ['1000 TỶ', 'PHÉP TÍNH / GIÂY · CHIP 5G DFE'],
        ['11', 'THỊ TRƯỜNG QUỐC TẾ VƯƠN TẦM'],
      ],
    }],

    // SCENE 4 (Beats 27..38): 3D Chamfered Portal Fly-Through
    [Fly, 27, 38, {
      words: [
        ['MẠCH TIM', 'paper'],
        ['MẠCH TRÍ', 'accent'],
        ['MẠCH SỐ', 'paper'],
        ['VIỆT NAM', 'accent'],
      ],
    }],

    // SCENE 5 (Beats 38..45): Portrait Rim-Lit Chip Plate — Copy placed in clean bottom-left negative space
    [Picture, 38, 45, {
      src: '../assets/key-visual-portrait.jpg',
      reveal: 'zoom',
      weather: 'rain',
      focus: [0.62, 0.34],
      tint: 0.45,
      x: 480,
      y: 740,
      size: 118,
      words: [
        [1, 'HUMAN AI', 'paper'],
        [2.8, 'VỊ NHÂN SINH', 'accent'],
        [4.8, 'CHO MỌI NGƯỜI', 'paper'],
      ],
      cutIns: [
        [3.8, 1.42, [0.65, 0.30], 'heartbeat'],
      ],
    }],

    // SCENE 6 (Beats 45..53): 3D Extruded Orbiting Campaign Theme Climax
    [Hero, 45, 53, {
      kicker: 'KHƠI MẠCH TỪ TIM',
      title: 'BẬT SỨC MẠNH VIỆT',
      sub: 'viettel.vn/khoi-mach-so',
      chevron: '▸ ',
      landZoom: 1.18,
      whipOut: [0, 1080, 0.14],
    }],

    // SCENE 7 (Beats 53..64): Signature Viettel End Card (11 nominal beats)
    [Logo, 53, 64, {
      mark: ['mark'],
      word: ['word'],
      width: 560,
      tagline: 'Khơi mạch từ tim · Bật sức mạnh Việt',
      small: 'TECHNOLOGY WITH HEART  ·  5G & AI',
    }],
  ],

  captions: [
    [1, 7.6, [['Khi', 1], ['trái', 1.6], ['tim', 2.1], ['dẫn', 3.2], ['lối', 3.8], ['công', 4.6], ['nghệ', 5.2], ['lõi', 6.0]]],
    [8.4, 15.4, [['Hạ', 8.5], ['tầng', 9.0], ['5G', 9.6], ['tự', 11.2], ['chủ', 11.8], ['rộng', 13.0], ['khắp', 13.6], ['Việt Nam', 14.3]]],
    [45.4, 52.4, [['Khơi', 45.6], ['mạch', 46.2], ['từ', 46.8], ['tim', 47.4], ['—', 48.0], ['Bật', 48.6], ['sức', 49.2], ['mạnh', 49.8], ['Việt', 50.5]]],
  ],
};
