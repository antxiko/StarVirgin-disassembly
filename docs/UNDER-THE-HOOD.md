# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `starvirgin.rom` (131,072 bytes, sha1 `2fc050dbc44ba9dfb72299129d48e5e5e1c892c3`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the ROM of an MSX2)
    make web          # the pages, with Jekyll

`python3 tools/clave.py` makes and reads the 16-letter passwords.

## The figures

| | |
|---|---|
| bytes | 131,072 |
| of them, code | 25,238 |
| and data, with a name | 105,834 |
| unidentified bytes | 0 |
| instructions | 12,137 |
| commented instructions | 6,263 (51.6%) |
| routines and labels | 1,160 |

**The streets and the rooms, compared** with the ones the cartridge paints: 2,633,408 dots, 0 differ. The five rivals: 583,680, 0 differ. Everything is measured on our emulator, not on a real MSX.

## The password

It carries four letters of the name, the stage, the jump, kick and punch levels, and **some random numbers**. That is why the same game gives different passwords. It does not keep the life, the fruit or the sword.

## Who made it

According to the credits (the reading of the names is ours):

| | |
|---|---|
| Supervision | Kunihiko Kagawa |
| Program | Hikonori Suzuki, Masayuki Hirashima |
| Music | Kenji Kawai |
| Graphics | Hideyuki Furuhashi |
| Assistants | Hironari Tadokoro, Masanobu Ito |

It is signed by **K.K. Ogawa Modeling** and **Pony Canyon**, 1988.

## The other copies

- One changes a single byte, with no effect.
- There is an **English translation** by an amateur, "Django". The ones here are ours, made from the Japanese.
- Three disks carry the game split into files.
