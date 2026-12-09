#!/usr/bin/env python3
"""Exact rank-compressed enumeration and independent literal replay."""
from collections import defaultdict
from itertools import combinations, product
from math import comb
import argparse

FRESH, INFTY = -1, -2


def start(P):
    if P == '0120':
        return (0, (INFTY, FRESH))
    return (0, True, (True, False))


def transitions(P, state):
    """Yield (sign of change, child), one transition per actual choice."""
    if P == '0120':
        last, H = state
        for q in range(len(H)):
            kept = [i for i, h in enumerate(H) if h < 0 or h >= q]
            rank = {i: j for j, i in enumerate(kept)}
            T = []
            for i in kept:
                h = H[i]
                if i == q and h == FRESH:
                    h = INFTY
                if i < q and h != FRESH:
                    h = q
                T.append(rank[h] if h >= 0 else h)
            if q > last:
                T.append(FRESH)
            yield (q > last) - (q < last), (rank[q], tuple(T))
    else:
        last, z, seen = state
        for q in range(len(seen)):
            dead = {i for i in range(int(z), q) if seen[i]}
            if P == 'pair' and z and dead:
                dead.add(0)
            kept = [i for i in range(len(seen)) if i not in dead]
            T = [seen[i] or i == q for i in kept]
            if q > last:
                T.append(False)
            yield (q > last) - (q < last), (kept.index(q), z and 0 not in dead, tuple(T))


def compressed(P, nmax):
    D = {start(P): 1}
    out = [1, 1]
    for _ in range(2, nmax + 1):
        E = defaultdict(int)
        for state, c in D.items():
            for _, nxt in transitions(P, state):
                E[nxt] += c
        D = E
        out.append(sum(D.values()))
    return out


def primitive_binomial(P, nmax):
    D = {start(P): 1}
    prim = [0, 1]
    for _ in range(2, nmax + 1):
        E = defaultdict(int)
        for state, c in D.items():
            for sign, nxt in transitions(P, state):
                if sign:
                    E[nxt] += c
        D = E
        prim.append(sum(D.values()))
    return [1] + [sum(comb(n-1, j-1)*prim[j] for j in range(1,n+1)) for n in range(1,nmax+1)]


def literal(P, nmax):
    rows = [(0,)]
    out = [1, 1]
    for _ in range(2, nmax + 1):
        nxt = []
        for w in rows:
            B = 1 + sum(a < b for a,b in zip(w,w[1:]))
            bad = set()
            for a,b,c in combinations(w,3):
                if a < b < c:
                    if P != '0121':
                        bad.add(a)
                    if P != '0120':
                        bad.add(b)
            nxt.extend(w+(q,) for q in range(B+1) if q not in bad)
        rows = nxt
        out.append(len(rows))
    return out


def avoids120(w):
    return not any(b>a>c for a,b,c in combinations(w,3))


def refine120(w):
    idx=[]
    for v in sorted(set(w)):
        L=max((i for i,x in enumerate(w) if x<v), default=-1)
        early=[i for i,x in enumerate(w) if x==v and i<L]
        late=[i for i,x in enumerate(w) if x==v and i>L]
        idx.extend(early[::-1]+late)
    p=[0]*len(w)
    for j,i in enumerate(idx):
        p[i]=j
    return tuple(p)


def tie_test(nmax=8, alphabet=4):
    tested=0
    for n in range(1,nmax+1):
        for w in product(range(alphabet),repeat=n):
            if avoids120(w):
                p=refine120(w)
                assert avoids120(p),(w,p)
                mult=[w.count(v) for v in sorted(set(w))]
                inverse=[v for v,m in zip(sorted(set(w)),mult) for _ in range(m)]
                assert tuple(inverse[j] for j in p)==w
                tested+=1
    return tested


if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--literal-n',type=int,default=10)
    ap.add_argument('--n120',type=int,default=15)
    ap.add_argument('--n121',type=int,default=20)
    ap.add_argument('--pair-n',type=int,default=28)
    ap.add_argument('--tie-n',type=int,default=8)
    args=ap.parse_args()
    for P,N,published in [
        ('0120',args.n120,[1,1,2,5,14,42,133,443,1552,5721]),
        ('0121',args.n121,[1,1,2,5,14,42,133,443,1551,5701]),
        ('pair',args.pair_n,[1,1,2,5,13,34,90,244,683,1980])]:
        vals=compressed(P,N)
        k=min(len(published),len(vals))
        assert vals[:k]==published[:k]
        b=min(N,args.literal_n)
        assert vals[:b+1]==literal(P,b)
        assert vals[:b+1]==primitive_binomial(P,b)
        print(P,vals,'PASS')
    print('strict 120 tie-refinement cases:',tie_test(args.tie_n),'PASS')
