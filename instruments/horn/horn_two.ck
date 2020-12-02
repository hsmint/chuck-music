Player p;

p.setPort(5);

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
    ["C4"],
    ["C4"],
    ["C4"],
    ["G3"],
    ["G3"],
    ["G3"],
    ["G3"],
    ["G3"],
    ["G3"],
    ["00"],
    ["C4"],
    ["G3", "C4", "G3"],
    ["C4", "G4", "G4", "G4", "E4", "E4", "E4", "C4", "C4", "C4", "C4", "C4"],
    ["C4", "00", "00"],
    ["00"],
    ["C4"],
    ["C4"],
    ["C4"],
    ["C5"],
    ["G4"],
    ["E4", "00", "00"]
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