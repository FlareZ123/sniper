#!/usr/bin/env python3
"""Replay all finite claims, using exact integer arithmetic; GNU C++17."""
import pathlib
import subprocess
import tempfile
import re
HERE = pathlib.Path(__file__).resolve().parent
A = [[sum(((x//3**j+y//3**j)%3)*3**j for j in range(4))
      for y in range(81)] for x in range(81)]
NEG = [next(y for y in range(81) if A[x][y] == 0) for x in range(81)]
def reach(seq):
    R = {0}
    for g,x in seq:
        R |= {(r//81 ^ g)*81+A[r%81][x] for r in R}
    return R
def split_checks(pairs, y):
    seq = [(0,a) for a in pairs] + [(j+4,a) for j,a in enumerate(y)]
    assert len(y) == 12
    # Independently confirm compressed sequence is minimal zero-sum.
    total = 0
    for g,x in seq:
        total = (total//81 ^ g)*81 + A[total%81][x]
    assert total == 0
    R = {0}
    for i,(g,x) in enumerate(seq):
        if i < len(seq)-1:
            assert g*81+NEG[x] not in R
        R |= {(r//81 ^ g)*81+A[r%81][x] for r in R}
    checks = 0
    for i,a in enumerate(pairs):
        R = reach(seq[:i]+seq[i+1:])
        for g in range(4,16):
            for x in range(81):
                b = A[a][NEG[x]]
                checks += 1
                assert g*81+NEG[x] in R or g*81+NEG[b] in R, (pairs,y,i,g,x)
    return checks
def main():
    types = [1,7,25,79,4,22,76,13,67,40]
    # All choices of count of 1, count of 2, count of 0 with at least one 1.
    assert sorted(types) == sorted(sum(3**j for j in range(k)) +
        2*sum(3**j for j in range(k,k+l)) for k in range(1,5) for l in range(5-k))
    with tempfile.TemporaryDirectory() as td:
        bins = {}
        for name in ['binary_support44','typeb_rank3_44','typeb_rank4_44']:
            exe = pathlib.Path(td)/name
            subprocess.run(['g++','-O3','-std=c++17',str(HERE/(name+'.cpp')),'-o',str(exe)],check=True)
            bins[name] = exe
        print(subprocess.check_output([bins['binary_support44']],text=True),end='')
        r3 = subprocess.check_output([bins['typeb_rank3_44']],text=True)
        print(r3,end='')
        assert 'checked 177147 survivors 0' in r3 and 'proper codewords 254' in r3
        n = s = 0
        for v in types:
            out = subprocess.check_output([bins['typeb_rank4_44'],str(v)],text=True)
            rows = [list(map(int,l.split()[1:])) for l in out.splitlines() if l.startswith('SURV ')]
            print(out,end='')
            assert int(re.search(r'survivors (\d+)',out).group(1)) == len(rows) == (11 if v==22 else 0)
            for y in rows:
                s += split_checks([1,3,9,27,v],y)
            n += len(rows)
        print(f'compressed candidates {n}; ordered pair splits excluded {s}')
        assert n == 11 and s == 53460
if __name__ == '__main__':
    main()
