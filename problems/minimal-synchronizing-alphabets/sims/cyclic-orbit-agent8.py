#!/usr/bin/env python3
"""Exact pair reachability and rational-cyclic orbit checks."""
from itertools import combinations, product
from collections import deque
from math import prod
import random
import sympy as sp

def sync(maps,n):
    pairs=list(combinations(range(n),2)); ind={p:i for i,p in enumerate(pairs)}
    incoming=[[] for _ in pairs]; marked=set(); q=deque()
    for i,(x,y) in enumerate(pairs):
        for f in maps:
            a,b=f[x],f[y]
            if a==b:
                if i not in marked: marked.add(i); q.append(i)
            else: incoming[ind[tuple(sorted((a,b)))]].append(i)
    while q:
        for i in incoming[q.popleft()]:
            if i not in marked: marked.add(i); q.append(i)
    return len(marked)==len(pairs)

def check_minimal(maps,n):
    assert len(set(maps))==len(maps)
    assert sync(maps,n)
    for i in range(len(maps)):
        assert not sync(maps[:i]+maps[i+1:],n),(n,i)

def coord_family(p,k):
    n=p**k
    shift=tuple((x+1)%n for x in range(n))
    def clear(j,x):
        w=p**j; return x-(x//w%p)*w
    if p==2 and k==1:
        return shift, [tuple(0 for x in range(n))]
    if p==2:
        fs=[tuple(x|1 for x in range(n)),tuple(clear(1,x) if x%2==0 else x for x in range(n))]
        fs += [tuple(clear(j,x) for x in range(n)) for j in range(2,k)]
    else:
        fs=[tuple(x-1 if x%p==2 else x for x in range(n))]
        fs += [tuple(clear(j,x) for x in range(n)) for j in range(1,k)]
    return shift,fs

def product_family(factors,one_shift=False):
    sizes=[p**k for p,k in factors]; Q=list(product(*(range(n) for n in sizes))); idx={x:i for i,x in enumerate(Q)}
    shifts=[]; sing=[]
    bit=next((i for i,(p,k) in enumerate(factors) if (p,k)==(2,1)),None)
    odd=next((i for i,(p,k) in enumerate(factors) if p%2),None)
    assert bit is None or odd is not None
    for i,(p,k) in enumerate(factors):
        g,fs=coord_family(p,k)
        shifts.append(tuple(idx[x[:i]+(g[x[i]],)+x[i+1:]] for x in Q))
        for j,f in enumerate(fs):
            def apply(x):
                if not one_shift and bit is not None and i==odd and j==0 and x[bit]==0:return idx[x]
                return idx[x[:i]+(f[x[i]],)+x[i+1:]]
            sing.append(tuple(apply(x) for x in Q))
    if one_shift:
        shifts=[tuple(idx[tuple((a+1)%n for a,n in zip(x,sizes))] for x in Q)]
    return shifts+sing

def cyclic_orbit_gcd(maps,n):
    x=sp.Symbol('x'); mod=sp.Poly(x**n-1,x,domain=sp.QQ); g=mod
    def aspoly(v):return sp.Poly.from_list(list(reversed(v)),x,domain=sp.QQ)
    def push(v,f):
        r=[0]*n
        for i,a in enumerate(f):r[a]+=v[i]
        return r
    for f in maps:
        g=sp.gcd(g,aspoly([a-1 for a in push([1]*n,f)]))
    while True:
        old=g
        coeff=list(reversed(g.all_coeffs()))
        for k in range(n-g.degree()):
            v=[0]*k+coeff+[0]*(n-k-len(coeff))
            for f in maps:
                g=sp.gcd(g,aspoly(push(v,f)))
                if g.degree()==1:return g
        if g==old:return g

def main():
    prime_powers=[(p,k) for p in (2,3,5,7,11,13,17) for k in range(1,8) if 3<=p**k<=160]
    mixed=[[(p,a),(q,b)] for p,q in combinations((2,3,5,7,11),2) for a,b in product(range(1,4),repeat=2) if p**a*q**b<=160]
    mixed += [[(2,1),(3,1),(5,1)],[(2,2),(3,1),(5,1)],[(3,1),(5,1),(7,1)]]
    families=0; deletions=0
    for factors in [[f] for f in prime_powers]+mixed:
        n=prod(p**k for p,k in factors)
        for one in (False,True):
            maps=product_family(factors,one)
            assert len(maps)==sum(k for p,k in factors)+(1 if one else len(factors))
            check_minimal(maps,n); families+=1;deletions+=len(maps)
    rng=random.Random(8122026); cases=0
    for n in range(2,9):
        cyc=tuple((i+1)%n for i in range(n))
        alphas=([(f,) for f in product(range(n),repeat=n)] if n<=4 else [])
        alphas += [tuple(tuple(rng.randrange(n) for _ in range(n)) for _ in range(rng.randrange(1,5))) for _ in range(80)]
        for fs in alphas:
            g=cyclic_orbit_gcd(fs,n)
            assert (g.degree()==1)==sync([cyc]+list(fs),n)
            if g.degree()!=1:
                assert any(g.rem(sp.Poly(sp.cyclotomic_poly(p**j,sp.Symbol('x')),sp.Symbol('x'),domain=sp.QQ)).is_zero for p,k in sp.factorint(n).items() for j in range(1,k+1))
            cases+=1
    print(f'PASS {families} explicit alphabets, {deletions} single-letter deletions; {cases} exact cyclic orbit/pair comparisons')

if __name__=='__main__':main()
