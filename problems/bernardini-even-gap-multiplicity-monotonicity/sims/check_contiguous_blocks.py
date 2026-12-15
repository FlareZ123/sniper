#!/usr/bin/env python3
"""Literal fixed-half oracle vs the all-start contiguous-block proof.

Enumerates downsets of the actual semigroup gap poset; tests odd+odd closure
by literal integer sums.  No transfer/window criterion is used by this oracle.
Separately computes the manuscript's normalized-ideal polynomials and the
signed generating polynomial; compares every coefficient and charge.
"""
from argparse import ArgumentParser
from math import comb
from itertools import product


def add(*ps):
    n = max((len(p) for p in ps), default=0)
    return [sum(p[i] for p in ps if i < len(p)) for i in range(n)]


def mul(p, q):
    a = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            a[i+j] += x*y
    return a


def power(n):
    return [comb(n, i) for i in range(n+1)]


def shift(p, k):
    return [0]*k + p


def pad(p, n):
    assert len(p) <= n or all(v == 0 for v in p[n:])
    return (p+[0]*n)[:n]


def downsets(gaps):
    gapset = set(gaps)
    pred = [sum(1 << j for j in range(i) if x-gaps[j] not in gapset)
            for i, x in enumerate(gaps)]
    masks = [0]
    for i, req in enumerate(pred):
        masks += [h | (1 << i) for h in masks if h & req == req]
    return masks


def literal(m, r, L):
    F = m+r+L-1
    gaps = list(range(1, m)) + list(range(m+r, F+1))
    g = len(gaps)
    gapset = set(gaps)
    S = set(range(F+1)) - gapset
    assert all(a+b in S for a in S for b in S if a+b <= F)
    pre = [t for t in range((F+1)//2) if 2*t+1 in S]
    t0 = (F+1)//2
    counts = {t: [0]*(g+1) for t in pre + [t0]}
    masks = downsets(gaps)
    for holes in masks:
        I = sorted(S | {x for i,x in enumerate(gaps) if not holes >> i & 1})
        j = g - holes.bit_count()
        counts[t0][j] += 1
        for t in pre:
            cutoff = F-(2*t+1)
            small = [a for a in I if a <= cutoff]
            if all(2*t+1+a+b not in gapset for a in small for b in small
                   if a+b <= cutoff):
                counts[t][j] += 1
    return counts, len(masks), t0, g


def all_ones_lower(d, L):
    # Directly enumerate lower subsets with the forbidden sum interval.
    a = [0]*d
    for mask in range(1 << (d-1)):
        xs = [i for i in range(1, d) if mask >> (i-1) & 1]
        if all(not d <= i+j <= d+L-1 for i in xs for j in xs):
            a[len(xs)] += 1
    return a


def boundary_runs(bits):
    zeros = [j for j,b in enumerate(bits) if not b]
    assert zeros
    return zeros[0], len(bits)-1-zeros[-1], zeros


def model(m, r, L, ts, t0, g):
    # Formula from the manuscript, not the literal oracle above.
    F = m+r+L-1
    free = power(m-r-L)
    polys = {t: [0] for t in ts}
    for bits in product((0,1), repeat=L):
        a = sum(bits)
        if a == L:
            polys[t0] = add(polys[t0], shift(power(L+r-1), L))
            for t in ts:
                if t == t0: continue
                d = m+r-(2*t+1)
                term = mul(power(r-d), all_ones_lower(d,L))
                polys[t] = add(polys[t], shift(term,L))
        else:
            p,s,z = boundary_runs(bits)
            internal = sum(max(0,b-a-r) for a,b in zip(z,z[1:]))
            polys[t0] = add(polys[t0], shift(power(p+s+internal), a))
            for t in ts:
                if t == t0: continue
                d = m+r-(2*t+1)
                k, ell = (d-1)//2, r-d
                polys[t] = add(polys[t], shift(power(min(p,k)+min(s,ell)),a))
    return {t:pad(mul(p,free),g+1) for t,p in polys.items()}


def difference(counts,t0,g):
    P = counts[t0][:]
    for t,p in counts.items():
        if t==t0: continue
        h = t0-t-1
        P = add(P,shift([-v for v in p],h),shift(p,h+1))
    assert all(v>=0 for v in P), (t0,g,P)
    # Independent charge counts until the stabilized tail.  q after t0+g
    # receives one contribution from every normalized ideal, and no pre term.
    upto = t0+g
    hist = [0]*(upto+2)
    for q in range(upto+2):
        for t,p in counts.items():
            if t==t0:
                # For each normalized ideal occupancy j there is one t>=t0
                # exactly when q>=t0+g-j.
                hist[q] += sum(v for j,v in enumerate(p) if q>=t0+g-j)
            else:
                j=t+g-q
                if 0<=j<=g: hist[q]+=p[j]
    prev=0
    for q,v in enumerate(hist):
        n=upto-q
        assert v-prev==(P[n] if 0<=n<len(P) else 0)
        assert v>=prev
        prev=v
    assert hist[-1]==hist[-2]==sum(counts[t0])
    return len(hist)-1


def main():
    ap=ArgumentParser();ap.add_argument('--max-m',type=int,default=10)
    args=ap.parse_args()
    semis=states=strata=charge=0
    for m in range(2,args.max_m+1):
        for r in range(1,m):
            for L in range(1,m-r+1):
                counts,n,t0,g=literal(m,r,L)
                expected=model(m,r,L,counts,t0,g)
                assert counts==expected,(m,r,L,counts,expected)
                charge+=difference(counts,t0,g)
                semis+=1;states+=n;strata+=len(counts)
    print(f'PASS: {semis} semigroups; {states} normalized ideals; '
          f'{strata} literal stratum polynomials; {charge} consecutive-charge checks')

if __name__=='__main__': main()
