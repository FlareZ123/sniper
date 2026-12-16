#!/usr/bin/env python3
"""Finite diagnostics for the codimension-p theorem; no proof dependency."""
from itertools import product, combinations
from math import comb
from collections import Counter

def prime_field_check(p, d):
    axes = [tuple(int(i == j) for i in range(d)) for j in range(d)]
    dirs = [v for v in product(range(p), repeat=d)
            if any(v) and next(x for x in v if x) == 1]
    ix = {v: i for i,v in enumerate(dirs)}
    def norm(v):
        a = pow(next(x for x in v if x), -1, p)
        return tuple(x*a % p for x in v)
    lines = set()
    for u,v in combinations(dirs, 2):
        line = {ix[v]}
        for a in range(p):
            line.add(ix[norm(tuple((x+a*y)%p for x,y in zip(u,v)))])
        assert len(line) == p+1
        lines.add(sum(1<<j for j in line))
    basis = [ix[v] for v in axes]
    cnt = Counter(basis)
    initial = sum(1<<j for j in basis)
    r = p-1
    width = [r**j for j in range(d)]
    step = [[None if (e//w)%r==r-1 else e+w for w in width]
            for e in range(r**d)]
    support = [[(j,x) for j,x in enumerate(v) if x] for v in dirs]
    def mul(poly, idx):
        out = {}
        for e,a in poly.items():
            for j,b in support[idx]:
                f=step[e][j]
                if f is not None:
                    out[f]=(out.get(f,0)+a*b)%p
        return {e:a for e,a in out.items() if a}
    seen=zero=parallel=subline=0
    def rec(k, lo, poly, mask, has_parallel):
        nonlocal seen,zero,parallel,subline
        if k==p:
            seen+=1
            has_line = any(mask & m == m for m in lines)
            pred=has_parallel or has_line
            assert (not poly)==pred, (p,d,cnt,poly,pred)
            zero+=not poly
            parallel+=has_parallel
            subline+=has_line
            return
        for i in range(lo,len(dirs)):
            cnt[i]+=1
            rec(k+1,i,mul(poly,i),mask|(1<<i),has_parallel or cnt[i]>=p)
            cnt[i]-=1
    rec(0,0,{0:1},initial,False)
    assert seen==comb(len(dirs)+p-1,p)
    print(f'F_{p}, d={d}: {seen} profiles, {zero} permanull, '
          f'{parallel} parallel, {subline} subline PASS')

# F_25 = F_5[a]/(a^2-2), encode x+y*a by x+5*y.
def add(x,y):
    return (x%5+y%5)%5+5*((x//5+y//5)%5)
def mul(x,y):
    a,b=x%5,x//5;c,d=y%5,y//5
    return (a*c+2*b*d)%5+5*((a*d+b*c)%5)
def extension_example():
    slopes=(0,1,1,2,6,6,11)
    assert max(Counter(slopes).values())<5 and len(set(slopes))<6
    poly=[1]
    for b in slopes:
        nxt=[0]*(len(poly)+1)
        for j,c in enumerate(poly):
            nxt[j]=add(nxt[j],mul(b,c))
            nxt[j+1]=add(nxt[j+1],c)
        poly=nxt
    assert poly==[0,7,6,0,0,20,22,1]
    assert not poly[3] and not poly[4]
    print('F_25 explicit new binary core PASS:',slopes,poly)

if __name__=='__main__':
    prime_field_check(5,2)
    prime_field_check(5,3)
    prime_field_check(7,2)
    extension_example()
