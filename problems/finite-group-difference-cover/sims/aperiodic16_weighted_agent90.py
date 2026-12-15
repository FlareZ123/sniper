#!/usr/bin/env python3
"""Deterministic input generator and result checker for aperiodic t=16.
Run with Python 3 and a C++17 compiler (g++). No solver dependencies.
"""
from collections import defaultdict
from itertools import combinations, permutations
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for k in range(min(n, n if cap is None else cap), 0, -1):
        for p in partitions(n-k, k):
            yield (k,) + p


def normalized(w, d, M):
    """All affine normal forms with assigned weights, normalized weighted XOR."""
    base = [0] + [1 << i for i in range(d)]
    if not len(base) <= len(w) <= 1 << d:
        return
    other = [v for v in range(1 << d) if v not in base]
    seen = set()
    ws = sorted(set(permutations(w)))
    for extra in combinations(other, len(w)-len(base)):
        support = base + list(extra)
        for weights in ws:
            shift = 0
            for v, a in zip(support, weights):
                if a & 1:
                    shift ^= v
            f = [0]*M
            for v, a in zip(support, weights):
                f[v ^ shift] = a
            f = tuple(f)
            if f not in seen:
                seen.add(f)
                yield f


def forms42(M):
    for w in partitions(13):
        if sum(a*a for a in w) < 97-896//M:
            continue
        for d in range(min(len(w)-1, M.bit_length()-1)+1):
            for f in normalized(w, d, M):
                yield f, ()


def scalar46(M):
    """All necessary scalar rows (number of positive/negative exceptions,F0)."""
    low = 98 if M == 32 else 122
    rows = defaultdict(set)
    for w in partitions(17):
        E = sum(a*a for a in w)
        P = w[0]
        if E < low-1-768//M or P < 5:
            continue
        c4 = sum(sum(c) == 4 for n in range(1,5) for c in combinations(w,n))
        c1 = w.count(1)
        for S in (1,2):
            d = (M//S).bit_length()-1
            if not d+1 <= len(w) <= M//S:
                continue
            for l in range(min(S*c4,M-S)+1):
                for k in range(min(S*c1,M-S-l)+1):
                    if (64+16*(l+k)) % M or (64+16*(l-k)) % M:
                        continue
                    g = (64+16*(l+k))//M
                    g0 = (64+16*(l-k))//M
                    Q = E+1+768//M-(64*l+192*k)//M
                    if g < P or g0 < 1 or Q < low or Q % 2:
                        continue
                    if (4096+256*(l+k))//M < Q+E+1:
                        continue
                    for f0 in set(w) | {0}:
                        if g0 < f0+1 or (f0 == P and g0 != g):
                            continue
                        s0 = g0-f0-1
                        if s0 == 1 or (M == 16 and s0 == 3):
                            continue
                        if (1088+16*(9*l+15*k))//M < E+f0:
                            continue
                        rows[w,d].add((l,k,f0))
    return rows


def forms46(M):
    for (w,d), rows in sorted(scalar46(M).items()):
        for f in normalized(w,d,M):
            opts = tuple(sorted((l,k) for l,k,f0 in rows if f0 == f[0]))
            if opts:
                yield f, opts


def main():
    expected = {
        (42,32): (317,11946442,25856,16576,206772,0),
        (42,16): (10237,76861,1801,172,0,0),
        (46,32): (3865,0,0,0,0,0),
        (46,16): (17711,42696,3449,37,0,0),
    }
    with TemporaryDirectory() as td:
        exe = str(Path(td)/'checker')
        src = Path(__file__).with_suffix('.cpp')
        run(['g++','-std=c++17','-O3',str(src),'-o',exe],check=True)
        for (split,M), want in expected.items():
            lines = []
            for f,opts in (forms42(M) if split==42 else forms46(M)):
                lines.append(' '.join(map(str, (*f,len(opts),*(a for pair in opts for a in pair)))))
            result = run([exe,str(split),str(M)],input='\n'.join(lines)+'\n',text=True,capture_output=True,check=True)
            actual = tuple(map(int,result.stdout.strip().split()))
            print(split,M,actual,flush=True)
            assert actual == want,(split,M,actual,want)
    print('PASS: all four necessary weighted quotient cases excluded')


if __name__ == '__main__':
    main()
