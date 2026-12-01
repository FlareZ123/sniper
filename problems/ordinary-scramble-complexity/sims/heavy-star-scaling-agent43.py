#!/usr/bin/env python3
"""Exact finite regression for uniform heavy star-port expansion scaling.
Two independent solvers: the formula uses edge-pair compatibility cliques and
residual center hitting; the oracle enumerates cheap-cut orientations and
compressed deletion states. Run --full for all connected n<=5.
"""
from itertools import combinations
import argparse
import random

def cuts(n, edges):
    allv = (1 << n) - 1
    return [(s, sum(bool(s & (1 << a)) != bool(s & (1 << b))
                    for a, b in edges)) for s in range(1, allv) if s & 1]

def supports(n, edges, deleted, removed):
    """All multi-bag supports of components after center/bundle deletions."""
    adj = [0] * n
    out = set()
    for i, (a, b) in enumerate(edges):
        if removed >> i & 1:
            continue
        adj[a] |= 1 << b
        adj[b] |= 1 << a
        if deleted >> a & 1 and deleted >> b & 1:
            out.add((1 << a) | (1 << b))
    todo = ((1 << n) - 1) ^ deleted
    while todo:
        front = todo & -todo
        todo ^= front
        comp = 0
        reach = 0
        while front:
            bit = front & -front
            front ^= bit
            comp |= bit
            nbr = adj[bit.bit_length()-1]
            reach |= nbr
            new = nbr & todo
            todo ^= new
            front |= new
        s = comp | reach
        if s.bit_count() >= 2:
            out.add(s)
    return out

def all_cliques(n, edges, cutlist, t):
    masks = [(1 << a) | (1 << b) for a,b in edges]
    compatible = [0] * len(edges)
    for i,j in combinations(range(len(edges)),2):
        a,b = masks[i],masks[j]
        if not any(w <= t and ((a & s == a and b & s == 0) or
                              (b & s == b and a & s == 0))
                   for s,w in cutlist):
            compatible[i] |= 1 << j
            compatible[j] |= 1 << i
    def rec(clique, rem):
        yield clique
        while rem:
            bit = rem & -rem
            rem ^= bit
            yield from rec(clique|bit, rem & compatible[bit.bit_length()-1])
    return rec(0,(1 << len(edges))-1)

def scale_formula(n, edges):
    """Return C and intercept h for all integers p > n."""
    allv = (1 << n) - 1
    cutlist = cuts(n,edges)
    degree = [sum(v in e for e in edges) for v in range(n)]
    delta = max(degree)
    C = max(c for c in range(1,len(edges)+1)
            if any(F.bit_count() >= c for F in all_cliques(n,edges,cutlist,c-1)))
    assert C >= delta
    h = int(C == delta)
    if n==2:
        return C,h
    for F in all_cliques(n,edges,cutlist,C):
        if F.bit_count() != C:
            continue
        em = [(1 << a) | (1 << b) for i,(a,b) in enumerate(edges) if F >> i & 1]
        allowed = []
        free = []
        for s,w in cutlist:
            if w > C:
                continue
            u = allv ^ s
            whole_s = any(e & s == e for e in em)
            whole_u = any(e & u == e for e in em)
            assert not (whole_s and whole_u)
            if s.bit_count() == 1:
                assert not whole_s
                allowed.append(u)
            elif u.bit_count() == 1:
                assert not whole_u
                allowed.append(s)
            elif whole_s:
                allowed.append(s)
            elif whole_u:
                allowed.append(u)
            else:
                assert w == C
                assert all(bool(s & (1 << a)) != bool(s & (1 << b))
                           for i,(a,b) in enumerate(edges) if F >> i & 1)
                free.append((s,u))
        assert len(free) <= 1
        for extra in (free[0] if free else (0,)):
            shores = allowed + ([extra] if extra else [])
            cost = n
            for D in sorted(range(1 << n),key=int.bit_count):
                if D.bit_count() >= cost:
                    continue
                if not any(all(B & s for s in shores)
                           for B in supports(n,edges,D,F)):
                    cost = D.bit_count()
                    break
            h = max(h,cost)
    return C,h

def exact_oracle(n,edges,p,k):
    """Independent exhaustive decision via orientation and deletion constraints."""
    allv=(1 << n)-1
    if any(p*sum(v in e for e in edges)+1 >= k for v in range(n)):
        return True
    if n==2:
        return False
    cheap = [(s,allv^s) for s,w in cuts(n,edges) if p*w < k]
    forced=[]
    variable=[]
    for s,u in cheap:
        if s.bit_count()==1:
            forced.append(u)
        elif u.bit_count()==1:
            forced.append(s)
        else:
            variable.append((s,u))
    opts={}
    for B in range(1,allv+1):
        if not all(B&s for s in forced):
            continue
        pos=neg=0
        for i,(s,u) in enumerate(variable):
            if not B&u:
                pos|=1<<i
            if not B&s:
                neg|=1<<i
        opts[B]=(pos,neg)
    constraints=set()
    for F in range(1 << len(edges)):
        fcost=p*F.bit_count()
        if fcost>=k:
            continue
        for D in range(1 << n):
            if fcost+D.bit_count()>=k:
                continue
            options=frozenset(opts[B] for B in supports(n,edges,D,F) if B in opts)
            if not options:
                return False
            if (0,0) not in options:
                constraints.add(options)
    def search(pos,neg,remaining):
        reduced=[]
        for choices in remaining:
            viable=frozenset((a&~pos,b&~neg) for a,b in choices
                             if not (a&neg or b&pos))
            if not viable:
                return False
            if (0,0) not in viable:
                reduced.append(viable)
        if not reduced:
            return True
        best=min(reduced,key=len)
        return any(search(pos|a,neg|b,reduced) for a,b in best)
    return search(0,0,constraints)

def connected(n,edges):
    reach={0}
    while True:
        nex=reach | {b for a,b in edges if a in reach} | {a for a,b in edges if b in reach}
        if nex==reach:
            return len(reach)==n
        reach=nex

def wheel(m):
    return [(0,i) for i in range(1,m+1)]+[(i,i+1) for i in range(1,m)]+[(1,m)]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--full',action='store_true')
    args=parser.parse_args()
    rng=random.Random(437123)
    cases=[]
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1,1<<len(pairs)):
            if n==5 and not args.full and rng.random()>.15:
                continue
            es=[e for i,e in enumerate(pairs) if mask>>i&1]
            if connected(n,es):
                cases.append((n,es))
    checks=0
    intercepts={}
    for n,es in cases:
        C,h=scale_formula(n,es)
        intercepts[h]=intercepts.get(h,0)+1
        for p in (n+1,n+3):
            k=p*C+h
            assert exact_oracle(n,es,p,k),(n,es,p,C,h,'YES')
            assert not exact_oracle(n,es,p,k+1),(n,es,p,C,h,'NO')
            checks+=2
    for m in (4,5,6):
        C,h=scale_formula(m+1,wheel(m))
        assert (C,h)==(m,(m+m-4)//(m-3)),(m,C,h)
        print('wheel',m,C,h,flush=True)
    print({'graphs':len(cases),'threshold_checks':checks,'intercepts':intercepts})

if __name__=='__main__':
    main()
