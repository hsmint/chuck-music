Player p;
p.setPort(3);

// tempo duration
BPM bpm;
dur qn, dqn, en, sn, hn, dhn, fn, ten;
bpm.qn => qn;
bpm.dqn => dqn;
bpm.en => en;
bpm.sn => sn;
bpm.hn => hn;
bpm.dhn => dhn;
bpm.fn => fn;
bpm.ten => ten;

[
    ["00"],
    ["C5"],
    ["C5"],
    ["C5"],
    ["G4"],
    ["G4"],
    ["G4"],
    ["G4"],
    ["G4"],
    ["G4"],
    ["00"],
    ["C5"],
    ["G4", "C5", "G4"],
    ["G4", "C5", "C5", "C5", "G4", "G4", "G4", "E4", "E4", "E4", "E4", "E4"],
    ["E4", "00", "00"],
    ["00"],
    ["C5"],
    ["C5"],
    ["C5"],
    ["E5"],
    ["D5"],
    ["C5", "00", "00"]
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
    [2],
    [2],
    [2],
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