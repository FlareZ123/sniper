#!/usr/bin/env python3
"""Rebuild the order-20 equality census and print the exact 151-class roster."""
import collections
import concurrent.futures
import hashlib
import pathlib
import subprocess
import tempfile

SOURCE = pathlib.Path(__file__).with_name('Equality20Agent45.cpp')
EXPECTED = 'c4b3a479f400340af1076de36535a013a1bcf43ad6cee51466ef3c595568ad9a'
ROSTER = 'aa3261128a2f97155da8da7dad983f8eda0c4f65f73fddd5f25457027acf8b1d'


def main():
    with tempfile.TemporaryDirectory() as temp:
        exe = pathlib.Path(temp) / 'census'
        subprocess.run(['g++', '-std=c++17', '-O3', str(SOURCE), '-o', str(exe)], check=True)
        def run(i):
            return subprocess.run([str(exe), str(i), '4', '14', '20', '1'], check=True,
                                  text=True, capture_output=True).stdout
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
            outputs = list(pool.map(run, range(4)))
    counts = collections.defaultdict(lambda: [0]*8)
    negatives = {}
    for out in outputs:
        assert out.splitlines()[-1].startswith('DONE ')
        for line in out.splitlines():
            a = line.split()
            if a[0] == 'COUNT':
                t, v = counts[tuple(a[1:5])], list(map(int, a[5:]))
                for i in range(7):
                    t[i] += v[i]
                t[7] = max(t[7], v[7])
            if a[0] == 'NEG':
                key, value = a[8], tuple(a[1:8])
                assert len(key) == 190 and set(key) <= {'0', '1'}
                assert negatives.setdefault(key, value) == value
    assert [sum(t[i] for t in counts.values()) for i in range(6)] == [
        3556726, 3314452, 1161894, 373027, 1161317, 577]
    assert {k: (v[:6], v[7]) for k,v in counts.items() if v[5]} == {
        ('D','8','8','1'): ([225,0,10125,1505,9596,529],4),
        ('T','4','4','4'): ([48,0,48,48,0,48],1)}
    assert len(negatives) == 151
    assert collections.Counter((v[0],v[5],v[6]) for v in negatives.values()) == {
        ('D','2','4,4,12,'):64, ('D','1','4,5,11,'):60,
        ('D','1','5,5,10,'):20, ('T','1','6,6,8,'):7}
    keys = '\n'.join(sorted(negatives))+'\n'
    assert hashlib.sha256(keys.encode()).hexdigest() == EXPECTED
    roster = ''.join(f'{int(key,2):048x} {" ".join(negatives[key])}\n' for key in sorted(negatives))
    assert hashlib.sha256(roster.encode()).hexdigest() == ROSTER
    print(roster, end='')
    print('PASS 151 classes, canonical roster sha256', ROSTER)


if __name__ == '__main__':
    main()
