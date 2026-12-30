<h1 align="center">chuck-music</h1>

<p align="center">An orchestral score written in ChucK and performed through MIDI instruments in a DAW.</p>

<p align="center">
  <img src="https://img.shields.io/badge/ChucK-65%20BPM-31577a" alt="ChucK at 65 BPM">
  <img src="https://img.shields.io/badge/instrument%20shreds-18-38695c" alt="18 instrument shreds">
  <img src="https://img.shields.io/badge/MIDI%20outputs-13-645484" alt="13 MIDI outputs">
</p>

<p align="center">
  <a href="#demo">Demo</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#midi-ports">MIDI ports</a> ·
  <a href="#writing-a-part">Writing a part</a> ·
  <a href="#team-and-credits">Credits</a>
</p>

## Demo

https://github.com/user-attachments/assets/1af9c1bb-bd47-4ed3-8fa5-6ccc87766ef0

## Overview

We wrote this arrangement for our **Music Programming final project in Fall 2020**.
Each instrumental line runs as a separate ChucK process called a *shred*.
ChucK schedules the notes and sends MIDI messages. Software instruments in a
digital audio workstation (DAW) produce the sound.

The score separates musical lines from their destinations. For example, four
left-hand lines and one right-hand line run independently but play through a
single piano instrument.

## Features

- **Musical timing** — Combine note values, dotted durations, and eighth-note triplets with ChucK duration arithmetic.
- **Pitch notation** — Write pitches as note names with octave numbers, including sharps and flats.
- **Per-note expression** — Set velocity, tie a pitch across events, or choose how long to hold each note before release.

## Get Started

### Prerequisites

- [ChucK](https://chuck.stanford.edu/) with the `chuck` command on your path
- MIDI outputs that your DAW can receive, such as virtual MIDI buses
- A DAW with software instruments for the parts in the [port table](#midi-ports)

### Clone

To clone this project, run the following commands.

```sh
git clone https://github.com/hsmint/chuck-music.git
cd chuck-music
```

### Set up MIDI

1. Create or enable 13 MIDI buses for the supplied routing.
2. Run `chuck --probe` and find the **MIDI output** device list. Match each output index to its device name.
3. In the DAW, route each corresponding MIDI input to the instrument listed below. Enable input monitoring so the instruments respond to live MIDI.
4. If your device indices differ, update `p.setPort(...)` in the affected part files under `instruments/`. Keep the five piano parts together and both viola parts together.

### Run

From the repository root, start the score with the DAW ready to receive MIDI.

```sh
chuck initalize.ck
```

If you see `PORT ERROR!!`, `Player.setPort()` could not open an output and
exited the affected shred. Check its index against `chuck --probe` and restart
the score.

## MIDI ports

The numbers below are **ChucK MIDI output device indices**. All parts send
note-on and note-off messages on MIDI channel 1. Route by device in the DAW.

| Output index | DAW instrument | Shreds |
| ---: | --- | ---: |
| 1 | Piano (four left-hand lines and one right-hand line) | 5 |
| 2 | Violin I | 1 |
| 3 | Violin II | 1 |
| 4 | Cello | 1 |
| 5 | Contrabass | 1 |
| 6 | Violas I and II | 2 |
| 7 | Bassoon I | 1 |
| 8 | Bassoon II | 1 |
| 9 | Horn I in F | 1 |
| 10 | Horn II in F | 1 |
| 11 | Oboe I | 1 |
| 12 | Oboe II | 1 |
| 13 | Flute | 1 |

The score loads `horn_one_in_F.ck` and `horn_two_in_F.ck`.
The other two files in [`instruments/horn/`](instruments/horn/),
`horn_one.ck` and `horn_two.ck`, are present but never loaded.

## Writing a part

Use [the flute part](instruments/flute/flute.ck) as a starting point. Each
part opens an output with `Player.setPort()` and passes five two-dimensional
arrays to `Player.play()`. The example below fits inside a part loaded by the
score. It plays four beats on the flute output.

```chuck
BPM bpm;
bpm.tempo(65);
Player p;
p.setPort(13);

[["C5",   "C5",   "Bb4",  "00"   ]] @=> string notes[][];
[[bpm.qn, bpm.qn, bpm.en, bpm.dqn]] @=> dur durs[][];
[[1,      3,      0,      0      ]] @=> int legato[][];
[[0,      0,      1,      0      ]] @=> int staccato[][];
[[72,     72,     64,     0      ]] @=> int velocity[][];

p.play(notes, durs, legato, staccato, velocity);
```

Each column describes one event. Here, the first two events sustain C5 for
two beats without a second attack. A short B-flat follows, then a rest.

Keep the same row count and matching row lengths across all five arrays.
[`Player.play()`](Player.ck) reads each row from left to right and moves
straight into the next row. A row can represent a measure or span several
measures. Only the durations advance time.

| Array | Type | What to enter |
| --- | --- | --- |
| `notes` | `string[][]` | Uppercase A–G, an optional accidental, and a single octave digit. Use `#` or `s` for sharp, `b` or `f` for flat, and `"00"` for a rest. |
| `durs` | `dur[][]` | Total time for each event, including any gap after release |
| `legato` | `int[][]` | Tie or full-duration code |
| `staccato` | `int[][]` | Release timing when `legato` is zero |
| `velocity` | `int[][]` | MIDI velocity for each event. The player forces rest velocity to zero. |

To include a new part, add a `Machine.add(...)` call in `score.ck` alongside
the parts that should start at the same time.

### Articulation codes

`Player` checks `legato` first. Any nonzero legato code takes precedence over
`staccato`.

| `legato` | Behavior |
| ---: | --- |
| 0 | Use the staccato table below. |
| 1 | Start a tie. Send note-on and wait for the full duration without releasing. |
| 2 | Continue the tie. Wait for the full duration without sending a message. |
| 3 | End the tie. Wait for the full duration, then send note-off for the pitch in this event. |
| 4 | Play a full-length note. Send note-on at the start and note-off at the end, leaving no gap before the next event. |

Use the same pitch for the start and end of a tie. Insert as many `2` events
as needed between `1` and `3`.

| `staccato` | Articulation | Held | Gap |
| ---: | --- | ---: | ---: |
| 0 | Normal | 6/7 | 1/7 |
| 1 | Staccato | 2/7 | 5/7 |
| 2 | Smooth staccato | 4/7 | 3/7 |

### BPM durations

[`BPM.ck`](BPM.ck) defines one quarter-note beat as `60.0 / beat` seconds,
where `beat` is the tempo in BPM. The score and most instrument files call
`bpm.tempo(65)`. Bassoon I reads the shared static durations directly.
When changing tempo, update all tempo calls together to keep the parts in sync.

| Field | Note value | Quarter-note beats |
| --- | --- | ---: |
| `fn` | Whole | 4 |
| `dhn` | Dotted half | 3 |
| `hn` | Half | 2 |
| `dqn` | Dotted quarter | 1½ |
| `qn` | Quarter | 1 |
| `den` | Dotted eighth | ¾ |
| `en` | Eighth | ½ |
| `ten` | Eighth-note triplet | ⅓ |
| `sn` | Sixteenth | ¼ |
| `tn` | Thirty-second | ⅛ |

## Project structure

```text
.
├── initalize.ck          Entry point
├── BPM.ck                Shared note durations
├── Player.ck             Pitch conversion, articulation, and MIDI output
├── score.ck              Part loading and piano entrance
└── instruments/
    ├── bassoon/
    ├── cello/
    ├── contrabass/
    ├── flute/
    ├── horn/
    ├── oboe/
    ├── piano/
    │   ├── piano_left/
    │   └── piano_right/
    ├── viola/
    └── violin/
```

## Team and credits

Our three-person team (음악하는 척) divided the orchestra by section.

| Contributor | Contributions |
| --- | --- |
| **[Taewan Park](https://github.com/Taewan-P)** | Built the `Player` and `BPM` classes and the score loader. Wrote the violin II, viola, cello, contrabass, and horn parts. Made the final velocity and balance adjustments across the orchestra. |
| **[Seok Min Hong](https://github.com/hsmint)** | Wrote the bassoon, oboe, horn, and violin I parts. Added the flute to the score, set up the MIDI port assignments, and added thirty-second notes to `BPM`. |
| **[Jinwoong](https://github.com/dart-bird)** | Wrote both hands of the piano part and the flute part. Added dotted eighth notes to `BPM`. |
