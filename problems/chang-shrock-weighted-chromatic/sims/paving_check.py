#!/usr/bin/env python3
"""Exact rank-sum test for paving matroids, including non-sparse paving and Vamos.
No external libraries. Every inequality uses integer coefficients scaled by B**n.
"""
from itertools import combinations
from math import comb
from random import Random
R=Random(12020261212)
B=12

def rank(mask,r,hs):
    s=mask.bit_count()
    if s<r: return s
    return r-1 if any(mask & h == mask for h in hs) else r

def maskset(v):return sum(1<<i for i in v)

def random_paving(n,r):
    hs=[]
    if n==r:return hs
    for _ in range(2*n):
        h=maskset(R.sample(range(n),R.randrange(r,n)))
        if all((h & t).bit_count()<=r-2 for t in hs):hs.append(h)
    assert any(rank(maskset(x),r,hs)==r for x in combinations(range(n),r))
    return hs

def test(n,r,hs,p):
    es=[0]*(n+1);a=[0]*(r+1);correct=0
    for m in range(1<<n):
        s=m.bit_count();j=rank(m,r,hs)
        z=B**(n-s);w=1
        for i in range(n):
            if m>>i&1:z*=p[i];w*=p[i]
            else:w*=B-p[i]
        es[s]+=z;a[j]+=z*(-1)**(s+j)
        if s>=r-1:correct+=w*comb(s-1,r-2)
    assert a[:r-1]==es[:r-1] and 0<=a[r-1]<=es[r-1]
    assert a[r]==a[r-1]-correct
    assert a[0]==B**n and all(v>=0 for v in a)
    assert all(a[j]!=0 or a[j+1]==0 for j in range(r))
    assert all(j*(n-j)*a[j]**2>=(j+1)*(n-j+1)*a[j-1]*a[j+1] for j in range(1,r))
    k=r-2
    e,f,g=es[k:k+3]
    assert ((k+1)*f)**2 <= correct*((k+1)**2*f+(k+1)*(k+2)*g)
    return r-1

def main():
    count=ineq=0
    for n in range(2,12):
        for r in range(2,n+1):
            for i in range(20):
                hs=random_paving(n,r)
                p=[R.randrange(B+1) for _ in range(n)]
                if i%5==0:p=[R.randrange(B+1)]*n
                ineq+=test(n,r,hs,p);count+=1
    hs=[maskset(x) for x in ((0,1,2,3),(0,1,4,5),(2,3,4,5),(2,3,6,7),(4,5,6,7))]
    for i in range(200):
        p=[R.randrange(B+1) for _ in range(8)]
        ineq+=test(8,4,hs,p);count+=1
    print(f'PASS {count} exact weighted paving instances; {ineq} ULC inequalities; moment and alternating-correction identities all PASS')
if __name__=='__main__':main()
