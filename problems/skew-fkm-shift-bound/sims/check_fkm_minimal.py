#!/usr/bin/env python3
"""Exact certificate check; Python standard library only.
Usage: python3 check_fkm_minimal.py [fkm_small_certificates.txt]
Certificate order is the first occurrence of (outer width, polynomial) in
connected_shapes(n), for n=1,...,8. All arithmetic is integral.
"""
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import sys

def compositions(n,h):
    if h==1:
        if n>=1:yield (n,)
        return
    for k in range(1,n-h+2):
        for tail in compositions(n-k,h-1):yield (k,)+tail

def connected_shapes(n):
    for h in range(1,n+1):
        for w in compositions(n,h):
            for d in product(*(range(max(0,w[i+1]-w[i]),w[i+1]) for i in range(h-1))):
                mu=[0]*h
                for i in range(h-2,-1,-1):
                    mu[i]=mu[i+1]+d[i]
                lam=tuple(x+y for x,y in zip(mu,w))
                if lam[0]>=h:
                    yield lam,tuple(mu)

def mulshift(p,a):
    q=[0]*(len(p)+1)
    for i,c in enumerate(p):
        q[i]+=a*c
        q[i+1]+=c
    return q

def normalized_order_poly(lam,mu):
    cells=[(i,j) for i in range(len(lam)) for j in range(mu[i],lam[i])]
    n=len(cells)
    # Natural row-major labeling, and all comparable predecessors.
    pre=[sum(1<<j for j,(r,c) in enumerate(cells[:i]) if r<=x and c<=y)
         for i,(x,y) in enumerate(cells)]
    @lru_cache(None)
    def des(mask,last):
        if mask==(1<<n)-1:
            return (1,)
        ans=[0]*(n-mask.bit_count()+1)
        for i,b in enumerate(pre):
            if not (mask>>i)&1 and b&mask==b:
                for d,v in enumerate(des(mask|(1<<i),i)):
                    ans[d+(i<last)]+=v
        return tuple(ans)
    p=[0]*(n+1)
    for d,v in enumerate(des(0,-1)):
        if not v: continue
        q=[1]
        for j in range(n): q=mulshift(q,j-d)
        for i,c in enumerate(q):p[i]+=v*c
    return tuple(p)

def cone_transform(f,A):
    n=len(f)-1
    return [sum(f[i]*A**i*comb(n-i,k-i)*(-1)**(k-i)
                for i in range(k+1)) for k in range(n+1)]

def verify(path):
    lines=iter(Path(path).read_text().splitlines())
    seen=set();counts=[]
    for n in range(1,9):
        shapes=unique=0
        for lam,mu in connected_shapes(n):
            shapes+=1;A=lam[0];f=normalized_order_poly(lam,mu);key=(A,f)
            if key in seen:continue
            seen.add(key);unique+=1
            ans=[0]*(n+1)
            for term in next(lines).split():
                weight,word=term.split(':');weight=int(weight)
                shifts=list(map(int,word))
                assert weight>0 and len(shifts)==n and all(0<=a<=A for a in shifts)
                q=[1]
                for a in shifts:q=mulshift(q,a)
                for i,c in enumerate(q):ans[i]+=weight*c
            assert tuple(ans)==f,(lam,mu,ans,f)
        counts.append((shapes,unique))
    assert next(lines,None) is None
    assert counts==list(zip([1,1,3,5,13,26,65,137],[1,1,2,4,7,15,31,69]))
    print('PASS per-size (shapes, distinct keys):',counts)
    print('PASS',sum(x for x,y in counts),'shapes;',len(seen),'exact integer certificates')
    f=normalized_order_poly((3,3,3),(0,0,0));q=[42]
    for a in [0,1,1,2,2,2,3,3,4]:q=mulshift(q,a)
    assert f==tuple(q)
    assert sum(c*(-4)**i for i,c in enumerate(f))==0
    b=cone_transform(f,3)
    print('3x3 normalized polynomial:',f)
    print('3x3 cone test:',b)
    assert b[6]==-13608 and b[7]==-4536
    print('PASS exact 3x3 witness')

if __name__=='__main__':
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('fkm_small_certificates.txt'))
