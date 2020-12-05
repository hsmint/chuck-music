public class Player {
    MidiMsg msg;
    MidiOut mout;

    fun void setPort(int port) {
        if (!mout.open(port)) {
            <<< "PORT ERROR!!" >>>;
            me.exit();
        }
    }
    fun void MIDInote(int onoff, int note, int velocity) {
        if (onoff == 0) { 128 => msg.data1; } 
        else { 144 => msg.data1; }
        note => msg.data2;
        if (note == -1) { 0 => msg.data3; }
        else { velocity => msg.data3; }
        mout.send(msg);
    }

    fun void playNote(string noteName, int velocity, dur duration) {
        MIDInote(1, noteToMidi(noteName), velocity);
        duration  * 6 / 7 => now;
        MIDInote(0, noteToMidi(noteName), velocity);
        duration / 7 => now;
    }

    fun void playNoteStaccato(string noteName, int velocity, dur duration) {
        MIDInote(1, noteToMidi(noteName), velocity);
        duration * 2 / 7 => now;
        MIDInote(0, noteToMidi(noteName), velocity);
        duration * 5 / 7 => now;
    }

    fun void playNoteSmoothStaccato(string noteName, int velocity, dur duration) {
        MIDInote(1, noteToMidi(noteName), velocity);
        duration * 4 / 7 => now;
        MIDInote(0, noteToMidi(noteName), velocity);
        duration * 3 / 7 => now;
    }

    fun void playNoteLegato(string noteName, int velocity, dur duration) {
        MIDInote(1, noteToMidi(noteName), velocity);
        duration => now;
    }

    fun void playNoteLegatoBetween(string noteName, int velocity, dur duration) {
        duration => now;
    }

    fun void playNoteLegatoLast(string noteName, int velocity, dur duration) {
        duration => now;
        MIDInote(0, noteToMidi(noteName), velocity);
    }

    fun void playDifferentNoteLegato(string noteName, int velocity, dur duration) {
        MIDInote(1, noteToMidi(noteName), velocity);
        duration => now;
        MIDInote(0, noteToMidi(noteName), velocity);
    }

    fun void play(string notes[][], dur durs[][], int legato[][], int staccato[][], int velocity[][]) {
        for (0 => int i; i < notes.cap(); i++) {
            for (0 => int j; j < notes[i].cap(); j++) {
                if (legato[i][j]) { 
                    if (legato[i][j] == 1) { playNoteLegato(notes[i][j], velocity[i][j], durs[i][j]); }
                    else if (legato[i][j] == 2) { playNoteLegatoBetween(notes[i][j], velocity[i][j], durs[i][j]); }
                    else if (legato[i][j] == 3) { playNoteLegatoLast(notes[i][j], velocity[i][j], durs[i][j]); }
                    else if (legato[i][j] == 4) { playDifferentNoteLegato(notes[i][j], velocity[i][j], durs[i][j]); }
                }
                else if (staccato[i][j]) { 
                    if (staccato[i][j] == 1) { playNoteStaccato(notes[i][j], velocity[i][j], durs[i][j]); }
                    else if (staccato[i][j] == 2) { playNoteSmoothStaccato(notes[i][j], velocity[i][j], durs[i][j]); }
                }
                else { playNote(notes[i][j], velocity[i][j], durs[i][j]); }
            }
        }
    }

    fun int noteToMidi(string noteName) {
        if (noteName == "00") { return -1; }
        [21, 23, 12, 14, 16, 17, 19] @=> int notes[];
        noteName.charAt(0) - 65 => int base;
        notes[base] => int note;
        if (base > -1 && base < 7) {
            if (noteName.charAt(1) == '#') notes[base] + 1 => note;
            if (noteName.charAt(1) == 's') notes[base] + 1 => note;
            if (noteName.charAt(1) == 'b') notes[base] - 1 => note;
            if (noteName.charAt(1) == 'f') notes[base] - 1 => note;
        } 
        else {
            <<< "Illegal Note Name!!">>>;
            return 0;
        }

        noteName.charAt(noteName.length()-1) -48 => int oct;

        if (oct > -1 && oct < 10) {
            note + 12 * oct => note;
            return note;
        } else {
            <<< "Illegal Octave!!" >>>;
            return 0;
        } 
    }
}