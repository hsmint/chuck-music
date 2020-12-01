BPM bpm;
Player p;
p.setPort(0);
bpm.tempo(190);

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
    ["D6","D6","A5","A5","D6","D6","A5","A5"],
    ["D6","A5","A5","D6","A5","A5","D6","A5","A5","D6","A5","A5"],
    ["E6","A5","A5","A6","A6","A5","A5","D6","A5","A5"],
    ["E6","A5","A5","A6","00","A5","A5","E5"],
    ["C6","C6","G5","G5","C6","C6","G5","G5"],
    ["C6","G5","G5","C6","G5","G5","C6","G5","G5","C6","G5","G5"],
    ["D6","G5","G5","G6","G6","G5","G5","C6","G5","G5"],
    ["D6","G5","G5","G6","00","G5","G5","D5"],
    ["D6","D6","G5","G6","G6","D6","D7","E6","D6","E6","A5","E6"],
    ["F5","A5","G#5","A5","Bb5","A5","Ab5","Ab5","G5","G#5"],
    ["A5","G#5","G5","G5","F#5","G5","Ab5","G5","F#5","F#5","F5","F#5"],
    ["G5","F#5","F5","A5","G#5","G5","G5","B5","Bb5","F5","E5","Eb5"],
    ["D5","Eb5","F5","Eb5","F5","F#5","Ab5","G5","Eb5","D5","C5"]
] @=> string notes[][];

[
    [qn,ten,ten,ten,qn,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,qn,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,qn,qn,ten,ten,ten],
    [qn,ten,ten,ten,qn,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,qn,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,qn,qn,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [qn,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten,ten],
    [ten,ten,ten,ten,ten,ten,ten,ten,ten,ten*2,ten]
] @=> dur durs[][];

[
    [1,3,0,0,1,3,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,1,3,0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [1,3,0,0,1,3,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,1,3,0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,1,3,0,0],
    [0,0,1,3,0,0,0,0,1,3,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0]
] @=> int legato[][];

[
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0]
] @=> int staccato[][];

p.play(notes,durs,legato,staccato);