Player p;

p.setPort(12);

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
    ["00"], // 1
    ["Eb5"],
    ["D5"],
    ["F5"],
    ["F5"],
    ["00", "Bb4", "00"],
    ["00", "C5", "00"],
    ["00", "Db5", "C5", "00"], // 8
    ["00", "B4", "D5", "00"],
    ["00", "Bb4", "G4", "00"],
    ["00"],
    ["00", "F4", "F4", "F4", "C4", "C4", "C4", "C4", "C4", "C4", "C4", "C4"],
    ["C4", "00", "00"],
    ["00"],
    ["Eb5"],
    ["D5"], // 16
    ["F5"],
    ["F5"],
    ["G5"],
    ["F5", "A4", "A4"]
] @=> string notes[][];

[
    [fn * 7], // 1
    [fn],
    [fn],
    [fn],
    [fn],
    [qn, hn, qn],
    [qn, hn, qn],
    [qn, qn, qn, qn], // 8
    [qn, qn, qn, qn],
    [qn, qn, qn, qn],
    [fn * 5],
    [ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten, ten],
    [qn, qn, hn],
    [fn * 6],
    [fn],
    [fn], // 16
    [fn],
    [fn],
    [fn],
    [ten, ten, ten]
] @=> dur durs[][];

[
    [0], // 1
    [0],
    [0],
    [1],
    [3],
    [0, 0, 0],
    [0, 0, 0],
    [0, 4, 4, 0], // 8
    [0, 4, 4, 0],
    [0, 4, 4, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0],
    [0], // 16
    [1],
    [3],
    [0],
    [0, 0, 0]
] @=> int legato[][];

[
    [0], // 1
    [0],
    [0],
    [0],
    [0],
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0, 0], // 8
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0],
    [0], // 16
    [0],
    [0],
    [0],
    [0, 0, 0]
] @=> int staccato[][];

// play sound
p.play(notes,durs,legato,staccato);