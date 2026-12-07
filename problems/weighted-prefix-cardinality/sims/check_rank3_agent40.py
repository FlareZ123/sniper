#!/usr/bin/env python3
"""Exact rank-three signed-tail finite base; no floating point or solver."""
from collections import Counter
from math import comb
from pathlib import Path
import subprocess
import tempfile


def g(r, k):
    if k < 0:
        return 0
    if r == 0:
        return 3**k
    return sum(comb(t+r-1, r-1)*3**(k-t) for t in range(k+1))


def cost(i, j, k):
    if i < j:
        return g(j-i, k)
    return 2**(i-j)*g(0, k-(i-j))


def load_profiles():
    source = Path(__file__).with_name('rank3_profiles_agent40.cpp')
    with tempfile.TemporaryDirectory() as d:
        binary = Path(d)/'profiles'
        subprocess.run(['g++', '-O3', '-std=c++17', str(source), '-o', str(binary)], check=True)
        result = {}
        for m, expected in ((0, 352), (1, 57), (2, 219)):
            out = subprocess.check_output([str(binary), str(m)], text=True)
            rows = [tuple(map(int, x.split())) for x in out.splitlines()]
            assert len(rows) == expected and len(set(rows)) == expected
            assert all(len(row) == 6 and all(0 <= v <= comb(i+t, i)
                       for v, (i,t) in zip(row, ((i,t) for t in (1,2) for i in (1,2,3))))
                       for row in rows)
            assert not any(a != b and all(x <= y for x,y in zip(a,b)) for a in rows for b in rows)
            result[m] = rows
        return result


def dual_tests(vs, S, m, c):
    """For each rational Bernoulli test, return integer dual (lambda numerator, denominator, budget, corrections)."""
    tests = []
    for a,b in ((7,20), (2,5)):
        D = b**(S+3)
        w = [a**t*(b-a)**i*b**(S+3-t-i) for i,t in vs]
        budget = D - (a**m*b**(S+3-m) if m <= S else 0)
        options = {(0,1)} | {(ci,wi) for ci,wi in zip(c,w) if ci}
        tests.append(((a,b), [(l*budget,d,[max(0,d*ci-l*wi) for ci,wi in zip(c,w)])
                              for l,d in sorted(options)]))
    return tests


def main():
    profiles = load_profiles()
    count = 0
    used = Counter()
    for S in range(1,8):
        for m in range(1,S+2):
            # m=S+1 denotes absent marker in the truncation.
            vs = [(i,t) for t in range(1,S+1) for i in (1,2,3)]
            pp = profiles[m if m <= 2 else 0]
            if S == 1:
                pp = sorted({p[:3] for p in pp})
            for j in (1,2,3):
                c = [cost(i,j,S-t) for i,t in vs]
                bound = g(j,S)-g(j,S-m)
                tests = dual_tests(vs,S,m,c)
                for prof in pp:
                    count += 1
                    u = [prof[k] if t <= 2 else comb(i+t,i)
                         for k,(i,t) in enumerate(vs)]
                    for p,options in tests:
                        if any(num + sum(ui*ki for ui,ki in zip(u,corr)) < d*(bound+1)
                               for num,d,corr in options):
                            used[p] += 1
                            break
                    else:
                        raise AssertionError(('unclosed profile',S,m,j,prof))
    assert count == 27270
    assert used == {(7,20):27172,(2,5):98}
    print('PASS:',count,'exact integer dual certificates;',dict(used))


if __name__ == '__main__':
    main()
