"""Diagnostics for one-scale palette blocks and weighted clique-class reserves."""
from collections import Counter
from fractions import Fraction
from itertools import product
import random


def null_direction(rows, n):
    a = [list(map(Fraction, r)) for r in rows]
    pivot = []
    for j in range(n):
        i = next((i for i in range(len(pivot), len(a)) if a[i][j]), None)
        if i is None:
            continue
        k = len(pivot); a[k], a[i] = a[i], a[k]
        v = a[k][j]; a[k] = [x/v for x in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j]:
                v = a[i][j]; a[i] = [x-v*y for x,y in zip(a[i],a[k])]
        pivot.append(j)
    j = next(j for j in range(n) if j not in pivot)
    d = [Fraction(0)]*n; d[j] = Fraction(1)
    for k,i in enumerate(pivot): d[i] = -a[k][j]
    return d


def half(points, blocks, h):
    x = {p:Fraction(1,2) for p in points}
    while True:
        f = [p for p in points if 0 < x[p] < 1]
        if not f: break
        active = [s for s in blocks if len(s.intersection(f)) > h]
        assert len(active) < len(f)
        d = null_direction([[p in s for p in f] for s in active], len(f))
        step = min((1-x[p])/v if v>0 else -x[p]/v for p,v in zip(f,d) if v)
        for p,v in zip(f,d): x[p] += step*v
    one = {p for p in points if x[p]==1}
    assert all(abs(len(one&s)-Fraction(len(set(points)&s),2))<=h for s in blocks)
    return one


def block_colors(lists, q):
    points = set().union(*map(set,lists))
    h=max(Counter(p for l in lists for p in l).values(), default=1)
    Q=1<<(q-1).bit_length(); B=(2*h+1)*Q-2*h
    bs=[set(l[i:i+B]) for l in lists for i in range(0,len(l),B)]
    parts=[points]
    while len(parts)<Q:
        out=[]
        for part in parts:
            p=half(sorted(part),bs,h);out += [p,part-p]
        parts=out
    c={p:i%q for i,part in enumerate(parts) for p in part}
    # i mod q merges at most two preliminary colors.
    for s in bs:
        assert max(Counter(c[p] for p in s).values(),default=0)<=8*h
        if len(s)==B: assert len({c[p] for p in s})==q
    checks=0
    for l in lists:
        for i in range(len(l)):
            for j in range(i+1,len(l)+1):
                r=len({c[p] for p in l[i:j]})
                assert r==q or j-i<=16*h*r
                checks+=1
    return checks


def reserve(weights, q):
    bags=[[(i,j) for j in range(w)] for i,w in enumerate(weights)]
    vertices=sum(bags,[])
    if len(vertices)<=q:
        return dict(zip(vertices,range(len(vertices))))
    biggest=max(bags,key=len); outside=[v for v in vertices if v[0]!=biggest[0][0]]
    if len(biggest)>=q:
        return dict(zip(biggest[:q]+outside[:q],list(range(q))*2))
    if len(vertices)<2*q:
        return {v:i%q for i,v in enumerate(vertices)}
    return {v:i%q for i,v in enumerate(vertices[:2*q])}


def test_reserves():
    ncases=checks=0
    for n in range(1,6):
        for weights in product(range(6),repeat=n):
            V={(i,j) for i,w in enumerate(weights) for j in range(w)}
            if not V:continue
            for q in range(2,7):
                W=reserve(weights,q);rest=V-set(W)
                assert len(W)<=2*q and len(set(W.values()))==min(q,len(V))
                assert max(Counter(W.values()).values(),default=0)<=2
                # Assign all unreserved vertices an arbitrary cyclic palette.
                c=W|{v:i%q for i,v in enumerate(sorted(rest))}
                for i in range(n):
                    S={v for v in V if v[0]!=i};r=len({c[v] for v in S})
                    assert r==q or len(S)<=2*r,(weights,q,W,i,S)
                    checks+=1
                ncases+=1
    return ncases,checks


if __name__=='__main__':
    rng=random.Random(22261203); checks=0
    for _ in range(50):
        n=rng.randrange(10,45); lists=[]
        for _ in range(rng.randrange(1,6)):
            l=rng.sample(range(n),rng.randrange(n//2,n+1)); lists.append(l)
        checks+=block_colors(lists,rng.randrange(2,7))
    print('one-scale interval checks:',checks)
    print('weighted reserve cases, complement checks:',test_reserves())
    print('PASS')
