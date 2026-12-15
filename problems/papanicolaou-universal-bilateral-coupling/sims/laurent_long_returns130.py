#!/usr/bin/env python3
"""Exact rank-three reduction and certificates for four-frequency Laurent support.

No numerical approximations or frequency cutoff. The analytic reduction in the
companion manuscript proves that only the enumerated supports need certificates.
The inherited polynomial arithmetic is laurent_short_returns13.py (A13); the
certificate finder is not trusted: an exact multiplication checker replays every
integer identity. Python 3.9+, standard library only.
"""
import argparse
from collections import Counter
from fractions import Fraction
from math import gcd, lcm
import json
from pathlib import Path

from laurent_short_returns13 import rows, dot, cross3, find_certificate, check
from fast_means130 import inputs_fast as inputs


def canonical(s):
    g = gcd(*s)
    if not g or 0 in s or len(set(s)) != 4 or min(s) >= 0 or max(s) <= 0:
        return None
    a = tuple(sorted(x//g for x in s))
    return min(a, tuple(-x for x in reversed(a)))


def rank_three(returns):
    """The first two rows are independent: same positive length, distinct."""
    u, v = returns[:2]
    return any(any(cross3(u, v, w)) for w in returns[2:])


def cases(ell):
    assert ell >= 4
    R = {j: [m for m in rows(j) if max(m) < j] for j in range(2, ell+3)}
    supports = set()
    # Any unsettled support has three independent nonnegative return rows:
    # two of shortest length and a third of length ell, ell+1 or ell+2.
    # Symmetry: sort the first return row and then the second within
    # equal-coordinate blocks of the first. Every full triple can be so
    # permuted; the canonical support removes the coordinate permutation.
    pairs=((u,v) for u in R[ell] if tuple(sorted(u))==u
           for v in R[ell] if u!=v
           and all(u[i]!=u[i+1] or v[i]<=v[i+1] for i in range(3)))
    for u, v in pairs:
        # Precompute the 2x2 minors; the four 3x3 minors are linear in w.
        a, b, c, d = (u[0]*v[1]-u[1]*v[0], u[0]*v[2]-u[2]*v[0],
                      u[0]*v[3]-u[3]*v[0], u[1]*v[2]-u[2]*v[1])
        e, f = u[1]*v[3]-u[3]*v[1], u[2]*v[3]-u[3]*v[2]
        for j in (ell, ell+1, ell+2):
            for x, y, z, t in R[j]:
                s = (d*t-e*z+f*y, -b*t+c*z-f*x,
                     a*t-c*y+e*x, -a*z+b*y-d*x)
                q = canonical(s)
                if q is not None:
                    supports.add(q)
    out = []
    stats = Counter()
    for s in sorted(supports):
        if any(dot(s,m)==0 for j in range(2,ell) for m in R[j]):
            continue
        shortest = [m for m in R[ell] if dot(s,m)==0]
        if len(shortest) < 2:
            continue
        if rank_three(shortest):
            stats['rank3'] += 1
        elif any(dot(s,m)==0 for m in R[ell+1]):
            stats['rank2_r1'] += 1
        elif (len({dot(tuple(x*x for x in s), m) for m in shortest}) == 1
              and any(dot(s,m)==0 for m in R[ell+2])):
            stats['rank2_q2_r2'] += 1
        else:
            stats['analytic'] += 1
            continue
        out.append(s)
    print('ell', ell, 'raw', len(supports), 'selected', len(out), 'counts', dict(stats), flush=True)
    return out


def generate(s, ell, max_n):
    for n in range(2*ell+1, max_n+1, 2):
        F = inputs(s,n)
        c = find_certificate(F)
        if c is None:
            continue
        D = lcm(*(Fraction(v).denominator for p in c for v in p.values()))
        C = [{k:int(v*D) for k,v in p.items()} for p in c]
        assert check(F,C,D), s
        return dict(S=list(s), N=n, den=D, multipliers=[[[*k,v] for k,v in sorted(p.items())] for p in C])
    raise RuntimeError(f'No certificate by H_{max_n}: {s}')


def verify(data, expected, ell, max_n):
    assert [tuple(x['S']) for x in data] == expected, 'wrong support census'
    for x in data:
        assert 2*ell+1 <= x['N'] <= max_n and x['N']%2==1
        assert type(x['den']) is int and x['den'] > 0
        C = []
        for p in x['multipliers']:
            assert all(len(t)==5 and all(type(v) is int for v in t) and min(t[:4])>=0 for t in p)
            q = {tuple(t[:4]):t[4] for t in p}
            assert len(q)==len(p)
            C.append(q)
        assert check(inputs(x['S'],x['N']),C,x['den']), x['S']
    return Counter(x['N'] for x in data)


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--ell',type=int,default=4)
    p.add_argument('--max-n',type=int)
    p.add_argument('--output',type=Path)
    p.add_argument('--verify',type=Path)
    p.add_argument('--census-only',action='store_true')
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--stop',type=int)
    p.add_argument('--expected-count',type=int)
    a = p.parse_args()
    ell = a.ell
    max_n = a.max_n or 4*ell-3
    S = cases(ell)
    if a.expected_count is not None:
        assert len(S)==a.expected_count, (len(S),a.expected_count)
    if a.census_only:
        return
    S = S[a.start:a.stop]
    if a.verify:
        data = json.loads(a.verify.read_text())
    else:
        data = []
        for i,s in enumerate(S,1):
            data.append(generate(s,ell,max_n))
            if i%100==0 or i==len(S):
                print(f'Generated {i}/{len(S)}',flush=True)
    cutoffs = verify(data,S,ell,max_n)
    print('All',len(data),'integer identities verified. Cutoffs:',dict(sorted(cutoffs.items())),flush=True)
    if a.output:
        a.output.write_text(json.dumps(data,separators=(',',':'))+'\n')

if __name__ == '__main__':
    main()
