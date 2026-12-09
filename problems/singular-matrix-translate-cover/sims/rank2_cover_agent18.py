#!/usr/bin/env python3
"""Exact diagnostics for the rank-two translate theorem (not proof premises)."""
from itertools import product
from random import Random

def rank(rows,q):
    a=[list(r) for r in rows]; n=len(a); d=len(a[0]) if n else 0; r=0
    for j in range(d):
        p=next((k for k in range(r,n) if a[k][j]%q),None)
        if p is None: continue
        a[r],a[p]=a[p],a[r]
        v=pow(a[r][j]%q,-1,q); a[r]=[(v*x)%q for x in a[r]]
        for k in range(r+1,n):
            v=a[k][j]%q
            if v: a[k]=[(x-v*y)%q for x,y in zip(a[k],a[r])]
        r+=1
        if r==n: break
    return r

def test_pencil(C,q):
    d=len(C)
    if rank(C,q)!=d or any(rank([[(int(i==j)+lam*C[i][j])%q for j in range(d)] for i in range(d)],q)!=d for lam in range(1,q)):
        return False
    vec=list(product(range(q),repeat=d)); images={x:tuple(sum(a*b for a,b in zip(row,x))%q for row in C) for x in vec}
    count=0; nonzero=0
    for x in vec:
        cx=images[x]
        for y in vec:
            cy=images[y]
            if any(((1+x[i])*cy[i]-y[i]*cx[i]+x[i])%q for i in range(d)): continue
            count+=1
            if any(x) or any(y):
                assert rank([x,y],q)==2
                nonzero+=1
    assert count%q==0 or count%next(p for p in range(2,q+1) if q%p==0)==0
    assert nonzero>0
    return True

def exact_binary_pencils():
    for d in range(1,5):
        count=0
        for rows in product(range(1,1<<d),repeat=d):
            if len(set(rows))!=d: continue
            C=[[r>>i&1 for i in range(d)] for r in rows]
            count+=test_pencil(C,2)
        print('binary d=',d,'exceptional pencils=',count,flush=True)

def collision_inequality():
    count=0
    for m in range(2,151):
        for s in range(3,m):
            for r in range(s,m):
                if r+s<=m: continue
                # Collision inequality for transpose would be impossible.
                assert (m-r)*(m-r-1)*((1<<s)-1) < m*(m-1)*((1<<(s-2))-1)
                count+=1
    print('collision triples:',count)

def prime_pencils():
    rng=Random(1818)
    for q,d in ((3,2),(3,3),(5,2),(5,3),(7,2)):
        count=0
        for _ in range(1000):
            C=[[rng.randrange(q) for _ in range(d)] for _ in range(d)]
            count+=test_pencil(C,q)
            if count==30:break
        print('prime q,d=',q,d,'exceptional pencils tested=',count,flush=True)
        assert count>0

if __name__=='__main__':
    import sys
    collision_inequality()
    if len(sys.argv)>1 and sys.argv[1]=='binary': exact_binary_pencils()
    else: prime_pencils()
