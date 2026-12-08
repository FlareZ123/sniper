#!/usr/bin/env python3
"""Exact incidence-rank and overlap checks for the planted trade theorem.
Enumerates all connected colored patterns on 3, 4, 5 old vertices, plus
fixed-seed samples on 6--9. Tests every fixed-old subset for small patterns.
No asymptotic conclusion is inferred from this finite diagnostic.
"""
from itertools import permutations, combinations
from fractions import Fraction
from random import Random

def rank(a):
    a = [list(map(Fraction, row)) for row in a]
    if not a:
        return 0
    r = 0
    for c in range(len(a[0])):
        j = next((j for j in range(r, len(a)) if a[j][c]), None)
        if j is None:
            continue
        a[r], a[j] = a[j], a[r]
        x = a[r][c]
        a[r] = [t/x for t in a[r]]
        for j in range(r+1,len(a)):
            if a[j][c]:
                x = a[j][c]
                a[j] = [s-x*t for s,t in zip(a[j],a[r])]
        r += 1
        if r == len(a):
            break
    return r

def graph_components(v, edges, fixed):
    neigh = {}
    for i, j in edges:
        if i not in fixed:
            neigh.setdefault(i, set()).add(v+j)
            neigh.setdefault(v+j,set()).add(i)
    comps = []
    unseen = set(neigh)
    while unseen:
        stack = [unseen.pop()]
        cc = set(stack)
        while stack:
            for u in neigh[stack.pop()]:
                if u not in cc:
                    unseen.remove(u)
                    cc.add(u)
                    stack.append(u)
        comps.append(cc)
    return comps

def check(s,t,rng):
    v = len(s)
    if any(len({i,s[i],t[i]})!=3 for i in range(v)):
        return 0,0
    E = [(a,i) for i in range(v) for a in (i,s[i],t[i])]
    if len(graph_components(v,E,set()))!=1:
        return 0,0
    for j in range(v):
        assert sum(a==j for a,b in E)==3
    A = [[int(a==i) if i<v else -int(b==i-v) for a,b in E] for i in range(2*v)]
    assert rank(A)==2*v-1
    if v<=5:
        masks=range(1,2**v-1)
    else:
        masks=list(1<<j for j in range(v)) + [rng.randrange(1,2**v-1) for _ in range(6)]
    tested=0
    for mask in masks:
        fixed={j for j in range(v) if (mask>>j)&1}
        E2=[(a,b) for a,b in E if a not in fixed]
        comps=graph_components(v,E,fixed)
        d=0
        for cc in comps:
            l=sum(x<v for x in cc)
            b=len(cc)-l
            assert b>=l+1
            d+=3*l-l-b+1
        assert d<=v-len(fixed)
        B=[[int(a==i) if i<v else -int(b==i-v) for a,b in E2] for i in range(2*v)]
        assert len(E2)-rank(B)==d
        tested+=1
    mult={}
    for i in range(v):
        key=frozenset((i,s[i],t[i]))
        mult[key]=mult.get(key,0)+1
    if v>3:
        assert max(mult.values())<=2
        dup=[k for k,m in mult.items() if m==2]
        assert all(not a&b for a,b in combinations(dup,2))
        assert 3*len(dup)<=v
        assert 3*(2*len(mult)-v)>=v
    for a in range(v):
        assert any(a in (i,s[i],t[i]) and len({i,s[i],t[i]}-{a})==2 for i in range(v))
    return 1,tested

def main():
    rng=Random(73)
    P=T=0
    for v in range(3,6):
        pp=list(permutations(range(v)))
        p=t=0
        for s in pp:
            if any(i==s[i] for i in range(v)):
                continue
            for u in pp:
                a,b=check(s,u,rng)
                p+=a;t+=b
        P+=p;T+=t
        print(f'v={v}: {p} connected patterns, {t} nontrivial fixed-subset ranks',flush=True)
    for v in range(6,10):
        p=t=0
        for _ in range(3000):
            s=rng.sample(range(v),v);u=rng.sample(range(v),v)
            a,b=check(s,u,rng)
            p+=a;t+=b
            if p==60:
                break
        P+=p;T+=t
        print(f'v={v}: {p} deterministic sampled connected patterns, {t} fixed-subset ranks',flush=True)
    print(f'PASS: {P} patterns and {T} exact residual-rank tests')

if __name__=='__main__':
    main()
