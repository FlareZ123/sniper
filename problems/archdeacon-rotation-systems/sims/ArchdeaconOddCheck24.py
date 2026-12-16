#!/usr/bin/env python3
"""Exact arithmetic and log/witness checks; not an independent census."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd
from pathlib import Path
import re
import sys


def pcount(rows):
    n = len(rows)
    pos = [{x: i for i, x in enumerate(r)} for r in rows]
    p = 0
    for quartet in combinations(range(n), 4):
        mask = 0
        for i, v in enumerate(quartet):
            x, y, z = [pos[v][u] for u in quartet if u != v]
            mask |= (((y-x) % (n-1) > (z-x) % (n-1)) ^ (i % 2)) << i
        p += mask in (0, 15)
    return p


def book(n):
    rows = []
    for v in range(n):
        a = [(v+k) % n for k in range(1, n)]
        rows.append([u for u in a if (v+u) % n < n//2] +
                    [u for u in reversed(a) if (v+u) % n >= n//2])
    return rows


def arithmetic():
    high = [4, 11, 25, 49, 88, 147, 231]
    caps = [4, 12, 26, 52, 90, 150]
    for m in range(6, 12):
        assert caps[m-6]+(m-1)*(high[m-6]-1) < (m-4)*high[m-5]
    assert 10*88 < 6*147
    assert pcount(book(11)) == 230 and pcount(book(12)) == 345
    assert 8*345 == 12*230
    assert 4*36 < 8*19 and 3*18 < 7*8 and 2*7 < 6*3 and 2 < 5
    minima = [344, 1440, 5600, 15568, 35504, 77088, 151200, 287760, 513128]
    cuts = [1224, 3840, 10000, 23128, 48832, 95808, 177480, 312620, 529100, 864396]
    for m in range(10, 19):
        g0 = gcd(4*comb(m-5, 3), 10*comb(m-6, 2))
        g = gcd(4*comb(m-4, 3), 10*comb(m-5, 2))
        r = 84*comb(m, 7) % g
        hi = cuts[m-10] + g0
        u = (minima[m-10] + (m-1)*hi - 1)//(m-7)
        u -= (u-r) % g
        assert u == cuts[m-9]
    s = cuts[-1] + gcd(4*comb(14, 3), 10*comb(13, 2))
    assert s == 864448 and F(s, comb(18, 7)) == F(4156, 153)
    assert F(8, 3)*(1-(2184-F(4156,153))/3290) == F(693496,755055)
    for m in range(19, 1001):
        g = gcd(4*comb(m-4,3), 10*comb(m-5,2))
        r = 84*comb(m,7) % g
        a = (m*s + m-8)//(m-7)
        s = a+(r-a) % g
    assert s == 5278757082116863310
    b = F(s, comb(1000,7))
    assert b == F(37361151405739,1375048541700)
    assert F(8,3)*(1-(2184-b)/3290) == F(222594976932277,242352305474625)
    print('arithmetic and literal sharpness witnesses OK')


def parse(path):
    """Check every reported profile arithmetic and count literal class strings."""
    current = None
    result = defaultdict(list)
    counts = Counter()
    classes = defaultdict(set)
    for line in Path(path).read_text().splitlines():
        if m := re.match(r'N=(\d+)', line):
            current = int(m[1])
            result[current]  # include empty terminal census
        elif m := re.fullmatch(r'slack (\d+) classes=(\d+) profiles=(.*) reps=\d+', line):
            s, k = map(int, m.groups()[:2])
            prof = [(int(p),int(c)) for p,c in re.findall(r'\((\d+),(\d+)\)', m[3])]
            assert prof and k >= len(prof)
            n = current
            for p,c in prof:
                assert s == 84*comb(n,7)+10*comb(n-5,2)*c-4*comb(n-4,3)*p
            result[n].append((s,k,prof))
            counts[n] += k
        elif line.startswith('class '):
            z = line[6:]
            assert len(z) == current*(current-1) and z not in classes[current]
            classes[current].add(z)
    assert all(len(classes[n]) == counts[n] for n in result)
    return result, counts


def logs(high, broad, uniform, nonuniform):
    data, counts = parse(high)
    assert [counts[n] for n in range(6,11)] == [2,5,237,5211,26967]
    for n, expected in [(7,{26:5}), (8,{49:172,50:50,51:12,52:3}),
                        (9,{88:4790,90:421}), (10,{147:22007,148:4407,149:516,150:37})]:
        observed = Counter()
        for s,k,prof in data[n]:
            ps = {p for p,c in prof}
            assert len(ps) == 1
            observed[ps.pop()] += k
        assert dict(observed) == expected
    data, counts = parse(broad)
    assert [counts[n] for n in range(9,19)] == [31,32,45,59,65,78,58,27,5,0]
    assert [min(x[0] for x in data[n]) for n in range(9,18)] == [344,1440,5600,15568,35504,77088,151200,287760,513128]
    assert all(min(data[n])[1] == 1 for n in range(9,18))
    assert not data[18] and 'universal lower bound 864448' in Path(broad).read_text()
    for path in [uniform,nonuniform]:
        assert re.search(r'odd result .*gapPassed=0 assignments=0 witnesses=0',Path(path).read_text())
    print('high, broad and both odd-branch summary checks OK')


if __name__ == '__main__':
    arithmetic()
    if len(sys.argv) > 1:
        assert len(sys.argv) == 5
        logs(*sys.argv[1:])
