"""Independent exact audit of A1's frozen certificate via residual-game checker.

Checks ownership, explicit affine maps, and stronger empty-family terminals,
then converts the original witness into the abstract proof-DAG format.
"""
from pathlib import Path
import hashlib
import sys
from check_affine_residual_agent135 import ALPHABET, flat_family, reduce_family, require, check

MASK = (1 << 32)-1
WITNESS = '5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e'


def audit(raw):
    require(hashlib.sha256(raw).hexdigest() == WITNESS, 'not frozen A1 witness')
    rows = raw.decode('ascii').splitlines()
    require(rows[0] == 'affine-mb-dag-v1', 'header')
    parsed = [row.split() for row in rows[1:]]
    ids = {int(row[0], 16): i for i, row in enumerate(parsed)}
    require(len(ids) == len(parsed) and ids.get(0) == 0, 'node keys/root')
    flats = flat_family()
    out = ['affine-residual-dag-v1']
    for row in parsed:
        k, tag = int(row[0], 16), row[1]
        a, b = k & MASK, k >> 32
        require(0 <= k < (1 << 64) and not a & b and
                a.bit_count()-b.bit_count() in (0, 1) and
                max(a.bit_count(), b.bit_count()) <= 16, 'illegal ownership')
        require(not any(a & f == f for f in flats), 'Maker already won')
        free = [x for x in range(32) if not (a | b) & (1 << x)]
        n = len(free)
        require(tag in ('T', 'M', 'B') and (len(row)-2) % 2 == 0, 'bad node')
        if tag == 'T':
            require(len(row) == 2, 'terminal with moves')
            require(not any(not f & b and (f & ~a).bit_count() <= n//2
                            for f in flats), 'A1 terminal is not empty')
            out.append(f'{n} T')
            continue
        require((tag == 'M') == (n % 2 == 0), 'wrong turn')
        moves = []
        for p_hex, packed_hex in zip(row[2::2], row[3::2]):
            p, packed = int(p_hex, 16), int(packed_hex, 16)
            require(p in free and 0 <= packed < (1 << 30), 'illegal move/map')
            aa, bb = (a | (1 << p), b) if tag == 'M' else (a, b | (1 << p))
            image = [packed & 31]
            for i in range(1, 6):
                d = (packed >> (5*i)) & 31
                image += [x ^ d for x in image]
            require(set(image) == set(range(32)), 'singular affine map')
            ca = sum(1 << y for y, x in enumerate(image) if aa & (1 << x))
            cb = sum(1 << y for y, x in enumerate(image) if bb & (1 << x))
            child = ca | (cb << 32)
            require(child in ids, 'missing affine child')
            # compressed free order in raw successor -> compressed child order
            child_free_raw = [x for y, x in enumerate(image) if not (ca | cb) & (1 << y)]
            perm = ''.join(ALPHABET[child_free_raw.index(x)] for x in free if x != p)
            moves.append((free.index(p), ids[child], perm or '-'))
        moves.sort()
        require([p for p, _, _ in moves] == list(range(n)) if tag == 'M'
                else len(moves) == 1, 'incomplete A1 moves')
        out.append(f'{n} {tag}' + ''.join(f' {p} {j} {perm}' for p, j, perm in moves))
    counts = check(out, True)
    require(len(parsed) == 124543 and counts['edges'] == 423282 and
            counts['T'] == 838 and counts['M'] == 33899 and counts['B'] == 89806,
            'frozen witness census')
    print('PASS A1 frozen witness: exact SHA-256, all ownership/map/terminal checks, residual replay')


if __name__ == '__main__':
    audit(Path(sys.argv[1]).read_bytes())
