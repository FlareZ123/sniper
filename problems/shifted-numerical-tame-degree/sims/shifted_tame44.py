#!/usr/bin/env python3
"""Finite, symmetric offset/reflected-offset formula and independent regression.
Run `python3 shifted_tame44.py` for formula examples; `--check` builds/runs
an independent C++ computation of literal tame degree for small and moderate n.
No external libraries. For C>=2 the formula is proved for primitive n with
n//C >= max(2*C, 2*C+d+min((d+1)//2,C)-3). For C=1 use n+d.
"""
from heapq import heappush, heappop
from math import gcd
from functools import reduce
from pathlib import Path
import itertools, subprocess, tempfile, random, argparse


def deficiency(h):
    """Minimum C*l-W in each weight residue modulo C."""
    C = max(h)
    D = [None] * C
    D[0] = 0
    heap = [(0, 0)]
    while heap:
        d, x = heappop(heap)
        if d != D[x]:
            continue
        for a in h:
            y = (x+a) % C
            dd = d+C-a
            if D[y] is None or dd < D[y]:
                D[y] = dd
                heappush(heap, (dd, y))
    assert all(v is not None for v in D)
    return D


def membership(coins, N):
    """Fixed offset-only semigroup membership on [0,N]."""
    a = bytearray(N+1)
    a[0] = 1
    coins = [c for c in coins if c > 0]
    for w in range(1, N+1):
        a[w] = any(c <= w and a[w-c] for c in coins)
    return a


def normalized_local_intercepts(c):
    """gamma[j][r], with local tame degree q+d+1+gamma[j][r]."""
    c = tuple(c)
    C = max(c)
    assert c[0] == 0 and c == tuple(sorted(set(c))) and C >= 1
    assert reduce(gcd, c) == 1
    A = C*(C-1)
    ans = [[None]*C for x in c]
    for reflected, h in enumerate((c, tuple(sorted(C-x for x in c)))):
        D = deficiency(h)
        mem = membership(h, A)
        for a in h[1:]:
            j = c.index(C-a if reflected else a)
            for t in range(C):
                allowed = [x for x in h if x != a and x > 0
                           and D[(t-x)%C] >= D[t]+x]
                can = membership(allowed, A)
                for W in range(A+1):
                    if not can[W]:
                        continue
                    eta = W-a
                    if eta >= 0 and mem[eta]:
                        continue
                    r = (t-eta) % C
                    v = (r+eta+D[t])//C
                    assert (r+eta+D[t]) % C == 0
                    assert -1 <= v <= 2*C-2
                    if ans[j][r] is None or v > ans[j][r]:
                        ans[j][r] = v
    assert all(v is not None for row in ans for v in row), (c, ans)
    return ans

def normalized_intercepts(c):
    return [max(col) for col in zip(*normalized_local_intercepts(c))]

def onset(C, d):
    return 2*d+1 if C==1 else max(2*C,2*C+d+min((d+1)//2,C)-3)


def tame_formula(n, offsets):
    d = reduce(gcd, offsets)
    c = tuple(x//d for x in offsets)
    C = max(c)
    if n <= d*C or gcd(n,d) != 1 or n//C < onset(C,d):
        raise ValueError('outside the proven primitive minimally generated range')
    return n//C + d + 1 + normalized_intercepts(c)[n%C]


def regression():
    rng = random.Random(44)
    cases = []
    # Exhaust all normalized offset sets for C<=5, both orientations, all residues.
    for C in range(1,6):
        for m in range(1<<(C-1)):
            c = (0,)+tuple(x for x in range(1,C) if (m>>(x-1))&1)+(C,)
            if reduce(gcd,c) != 1:
                continue
            for d in (1,2,3):
                q = onset(C,d)
                for r in range(C):
                    n = C*q+r
                    if gcd(n,d)==1:
                        cases.append((c,d,n))
    # Random sparse offsets and larger C, at and above the new bound.
    for _ in range(150):
        C = rng.randrange(3,13)
        c = (0,)+tuple(sorted(rng.sample(range(1,C),rng.randrange(1,min(4,C-1)+1))))+(C,)
        if reduce(gcd,c)!=1:
            continue
        d = rng.randrange(1,13)
        q = onset(C,d)+rng.randrange(0,4)
        n = C*q+rng.randrange(C)
        while gcd(n,d)!=1:
            n += 1
        cases.append((c,d,n))
    cache = {c:normalized_local_intercepts(c) for c,d,n in cases}
    input_data = str(len(cases))+'\n'+''.join(f'{len(c)} {n} '+' '.join(str(n+d*x) for x in c)+'\n' for c,d,n in cases)
    with tempfile.TemporaryDirectory() as td:
        exe = Path(td)/'direct'
        src = Path(__file__).with_name('shifted_tame_direct44.cpp')
        subprocess.run(['g++','-O2','-std=c++17',str(src),'-o',str(exe)],check=True)
        out = subprocess.run([str(exe)],input=input_data,text=True,capture_output=True,check=True)
    actual = [list(map(int,line.split())) for line in out.stdout.splitlines()]
    assert len(actual)==len(cases), (len(actual),len(cases),out.stderr)
    for (c,d,n),v in zip(cases,actual):
        expected = [n//max(c)+d+1+row[n%max(c)] for row in cache[c]]
        assert expected==v, (c,d,n,expected,v)
    print(f'PASS {len(cases)} independent literal tame-degree computations, {sum(map(len,actual))} local targets; {len(cache)} normalized offset families')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--check',action='store_true'); a=p.parse_args()
    c=(0,6,9,20)
    print('Example beta, d=1:', [2+x for x in normalized_intercepts(c)])
    if a.check: regression()
