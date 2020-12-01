Player p;

p.setPort(2);

// tempo duration
BPM bpm;
bpm.tempo(65);

dur tn, en, qn, hn, dhn, fn, ten;
bpm.tn => tn;
bpm.en => en;
bpm.qn => qn;
bpm.hn => hn;
bpm.dhn => dhn;
bpm.fn => fn;
bpm.ten => ten;

[
    ["00"],
    ["A3"],
    ["Bb3"],
    ["B3"],
    ["C4", "C3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["C3", "Bb2"],
    ["A2", "00", "00"],
    ["00"],
    ["00", "F4", "F4", "F4", "F4", "F4", "F4", "F3", "F3", "F3", "F3", "F3"],
    ["F3", "00", "00"],
    ["00"],
    ["A3"],
    ["Bb3"],
    ["B3"],
    ["C4", "A3"],
    ["G3"],
    ["F3", "00", "00", "F3", "F3", "F3", "F3", "F3"]
] @=> string notes[][];

[
    [fn * 7], // 1
    [fn],
    [fn],
    [fn],
    [hn, hn],
    [fn],
    [fn],
    [fn], // 8
    [fn],
    [dhn, qn],
    [qn, qn, hn],
    [fn * 4],
    [ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten],
    [qn, qn, hn],
    [fn * 6],
    [fn], // 16
    [fn],
    [fn],
    [hn, hn],
    [fn],
    [qn, qn, ten, ten, ten, ten, ten, ten]
] @=> dur durs[][];

[
    [0], // 1
    [0],
    [0],
    [0],
    [0, 1],
    [2],
    [2],
    [2], // 8
    [2],
    [3, 4],
    [0, 0, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0], // 16
    [4],
    [4],
    [4, 4],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0]
] @=> int legato[][];

[
    [0], // 1
    [0],
    [0],
    [0],
    [0, 0],
    [0],
    [0],
    [0], // 8
    [0],
    [0, 0],
    [0, 0, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0], // 16
    [0],
    [0],
    [0, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0]
] @=> int staccato[][];

// play sound
p.play(notes,durs,legato,staccato);