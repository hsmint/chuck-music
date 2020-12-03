Player p;

p.setPort(10);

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
    ["F3"],
    ["F3"],
    ["F3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["C3"],
    ["00"],
    ["F3"],
    ["C3", "F3", "C3"],
    ["F3", "C4", "C4", "C4", "A3", "A3", "A3", "F3", "F3", "F3", "F3", "F3"],
    ["F3", "00", "00"],
    ["00"],
    ["F3"],
    ["F3"],
    ["F3"],
    ["F4"],
    ["C4"],
    ["A3", "00", "00"]
] @=> string notes[][];

[
    [fn * 7],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn * 3],
    [fn],
    [qn, qn, hn],
    [ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten],
    [qn, qn, hn],
    [fn * 6],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [qn, qn, hn]
] @=> dur durs[][];

[
    [0],
    [1],
    [3],
    [0],
    [1],
    [2],
    [3],
    [0],
    [1],
    [3],
    [0],
    [0],
    [0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [1],
    [2],
    [3],
    [0],
    [0],
    [0, 0, 0]
] @=> int legato[][];

[
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0, 0, 0]
] @=> int staccato[][];

// play sound
p.play(notes,durs,legato,staccato);