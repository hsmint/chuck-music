Player p;

p.setPort(1);


// tempo duration
dur tn, en, qn, hn, dhn, fn, ten;
BPM bpm;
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
    ["D4"],
    ["D4"],
    ["C4", "F3"],
    ["F3", "E3", "G3"],
    ["G3", "F3", "Ab3"],
    ["Ab3", "G3", "Bb3"],
    ["Bb3", "Ab3", "B3"],
    ["C4", "Db4", "C4", "00"],
    ["00"],
    ["00", "00", "C#4", "C4", "D4", "Eb4", "E4"],
    ["F4", "E4", "D4", "C4", "Bb3"],
    ["A3", "A3", "Bb3", "A3", "G#3", "A3", "C4"],
    ["G3", "Bb3", "Bb3", "Bb3", "G3", "G3", "G3", "C3", "C3", "C3", "C3", "C3"],
    ["C3", "00", "00"],
    ["00"],
    ["C4"],
    ["D4"],
    ["D4"],
    ["C4"],
    ["E4"],
    ["F4", "00"]
] @=> string notes[][];

[
    [fn * 7],
    [fn],
    [fn],
    [fn],
    [dhn, qn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, hn],
    [qn, qn, qn, qn],
    [fn * 2],
    [hn, ten, ten, ten, ten, ten, ten],
    [hn, en, en, en, en],
    [hn, en, tn, tn, tn, tn, qn],
    [ten, ten, ten, ten, ten, ten, en, en, en, en, en, en],
    [qn, qn, hn],
    [fn * 6],
    [fn],
    [fn],
    [fn],
    [fn],
    [fn],
    [qn, qn]
] @=> dur durs[][];

[
    [0],
    [0],
    [0],
    [0],
    [0, 1],
    [3, 4, 1],
    [3, 4, 1],
    [3, 4, 1],
    [3, 4, 4],
    [4, 4, 4, 0],
    [0],
    [0, 0, 4, 4, 4, 4, 4],
    [0, 4, 4, 4, 4],
    [1, 3, 4, 4, 4, 4, 4],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0],
    [1],
    [3],
    [0],
    [0],
    [0, 0]
] @=> int legato[][];

[
    [0],
    [0],
    [0],
    [0],
    [0, 0],
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0, 0],
    [0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0],
    [0, 0]
] @=> int staccato[][];

// play sound
p.play(notes,durs,legato,staccato);