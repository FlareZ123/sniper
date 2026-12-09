#!/usr/bin/env python3
"""Exact certificate for the five-special-direction cutoff; Python 3.8+ only."""
from collections import defaultdict
from itertools import combinations, product
from math import prod, isqrt

def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p) + 1))

def representatives(p, d):
    powers = {pow(x, d, p) for x in range(1, p)}
    unseen = set(range(1, p))
    while unseen:
        a = min(unseen)
        yield a
        unseen.difference_update(a * x % p for x in powers)

def profiles(p, full=False):
    """n -> variance -> depressed-polynomial profiles (d,a,b,c,j).
    d=1,2: ax^d+c. d=3: ax^3+bx+c. j zero residues are lifted to p."""
    out = [defaultdict(set) for _ in range(p + 1)]
    for d in (1, 2, 3):
        for a in (range(1, p) if full else representatives(p, d)):
            for b in (range(p) if d == 3 else (0,)):
                base = [(a * pow(x, d, p) + b*x) % p for x in range(p)]
                for c in range(p):
                    r = [(v+c) % p for v in base]
                    s, sq, z = sum(r), sum(v*v for v in r), r.count(0)
                    assert s % p == 0
                    n0 = s // p
                    for j in range(z+1):
                        n = n0+j
                        if 1 <= n <= p//2:
                            V = sq+j*p*p-p*n*n
                            out[n][V].add((d,a,b,c,j))
    return out

def sums_of_five(V, target, k=5, start=0):
    if k == 0:
        if target == 0:
            yield ()
        return
    for i in range(start, len(V)):
        v = V[i]
        if k*v > target:
            break
        if target-v > (k-1)*V[-1]:
            continue
        for tail in sums_of_five(V, target-v, k-1, i):
            yield (v,)+tail

def feasible(p, out):
    ans = {}
    for n in range(1, p//2+1):
        V = sorted(out[n])
        if not V:
            continue
        target = p*n*(p-n)
        if not (5*V[0] <= target <= 5*V[-1]):
            continue
        tuples = list(sums_of_five(V, target))
        if tuples:
            ans[n] = tuples
    return ans

def leading_relation(p, s, t):
    U = (0,1,s,t)
    return (-1,)+tuple(pow(prod(u-v for v in U if v != u)%p,-1,p) for u in U)

def verify_boundary37(out):
    p=37
    assert feasible(p,out) == {17:[(68*p,)*5], 18:[(68*p,)*4+(70*p,)]}
    assert {(d,c,j) for d,a,b,c,j in out[17][68*p]} == {(3,17,0)}
    assert {(d,c,j) for d,a,b,c,j in out[18][68*p]} == {(3,18,0)}
    assert {(d,c,j) for d,a,b,c,j in out[18][70*p]} == {(3,0,0),(3,36,0)}
    low, high = defaultdict(set), defaultdict(set)
    for d,a,b,c,j in out[18][68*p]:
        low[a].add(b)
    for d,a,b,c,j in out[18][70*p]:
        if c==0:
            high[a].add(b)
    checked = 0
    for s,t in combinations(range(2,p),2):
        U=(0,1,s,t)
        A=leading_relation(p,s,t)
        for lam in range(1,p):
            a=[lam*v%p for v in A]
            for b in product(high[a[0]],*(low[v] for v in a[1:])):
                checked += 1
                assert sum(b[1:])%p != 0 or (b[0]+sum(u*v for u,v in zip(U,b[1:])))%p != 0
    assert checked == 26244
    print('p=37: centered linear-obstruction tuples checked:',checked)

def verify_boundary43(out):
    p=43
    assert feasible(p,out) == {18:[(90*p,)*5]}
    assert {(d,b,c,j) for d,a,b,c,j in out[18][90*p]} == {(3,0,39,0)}
    print('p=43: all five depressed profiles have constant 39, contradicting incidence.')

def witness31():
    p=31
    A=(26,26,20,11,5); C=(0,0,0,30,30)
    points=[]
    for x,y in product(range(p),repeat=2):
        L=(y,x,x+y,x+12*y,x+13*y)
        W=sum((a*pow(l,3,p)+c)%p for a,l,c in zip(A,L,C))
        assert W in (60,91)
        if W==91:
            points.append((x,y))
    assert len(points)==465
    special=[]
    for d in range(p+1):
        counts=[0]*p
        for x,y in points:
            counts[(y if d==p else x+d*y)%p]+=1
        if len(set(counts))>1:
            special.append(d)
        else:
            assert counts==[15]*p
    assert special==[0,1,12,13,31]
    print('p=31: 465-point witness; special projection labels',special)

def main():
    for p in range(32,101):
        if not prime(p):
            continue
        out=profiles(p,full=p in (37,43))
        if p==37:
            verify_boundary37(out)
        elif p==43:
            verify_boundary43(out)
        else:
            assert feasible(p,out)=={},p
            print('p=%d: moment obstruction'%p)
    witness31()
    print('PASS: largest prime admitting exactly five special directions is 31 (with analytic bridge).')

if __name__=='__main__':
    main()
