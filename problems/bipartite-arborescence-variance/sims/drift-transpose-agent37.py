#!/usr/bin/env python3
"""Exact diagnostics for transposed drift and four-point contrast identities."""
from itertools import combinations, permutations
from fractions import Fraction
from random import Random

def balanced_rows(n):
    for pos in combinations(range(n), n // 2):
        p = set(pos)
        yield tuple(1 if i in p else -1 for i in range(n))

def tables(r, s):
    opts = tuple(balanced_rows(s))
    def go(rows, sums):
        if len(rows) == r:
            if not any(sums):
                yield tuple(rows)
            return
        left = r - len(rows) - 1
        for x in opts:
            t = tuple(a + b for a, b in zip(sums, x))
            if all(abs(a) <= left for a in t):
                yield from go(rows + [x], t)
    yield from go([], (0,) * s)

def dot(x, y): return sum(a*b for a,b in zip(x,y))
def triple(x,y,z): return sum(a*b*c for a,b,c in zip(x,y,z))
def L(B): return sum(dot(B[i],B[j])**2 for i,j in combinations(range(len(B)),2))

def check(B, full=False):
    r,s=len(B),len(B[0]); cols=list(zip(*B))
    assert all(sum(x)==0 for x in B) and all(sum(x)==0 for x in cols)
    u0=u1=0
    for i,j in combinations(range(r),2):
        S=dot(B[i],B[j])
        for k in range(r):
            if k not in (i,j):
                T=triple(B[i],B[j],B[k]); u0+=T*T; u1+=S*T*T
    assert 2*u0==sum(dot(a,b)**3 for a in cols for b in cols)
    assert 2*u1==sum(dot(a,b)*triple(a,b,c)**2 for a in cols for b in cols for c in cols)
    if not full:return
    base=L(B); total=Fraction(0); eps=Fraction(0); ysum=Fraction(0)
    for i,j in combinations(range(r),2):
        D=[a for a in range(s) if B[i][a]!=B[j][a]]; q=len(D); ds=[]
        for z in balanced_rows(q):
            C=[list(x) for x in B]
            for a,v in zip(D,z):C[i][a]=v;C[j][a]=-v
            ds.append(L(C)-base)
        mean=Fraction(sum(ds),len(ds)); total+=mean
        var=Fraction(sum(d*d for d in ds),len(ds))-mean*mean
        Z=sum(sum((B[k][a]-B[k][d])*(B[k][b]-B[k][c])
                  for k in range(r) if k not in (i,j))**2 for a,b,c,d in permutations(D,4))
        assert 2*var==(Fraction(4*q*Z,(q-1)**2*(q-3)) if q>=4 else 0)
        eps+=Fraction(1,q-1) if q else -1
        if q:ysum+=sum(Fraction(triple(B[i],B[j],B[k])**2,q-1) for k in range(r) if k not in (i,j))
    M=r*(r-1)//2
    a=Fraction(r*s*s,2*M)+Fraction(2*(r-2)*(s*r*r//4+M),M)
    R=Fraction(2*(r-2),M)*eps-ysum/(2*M)
    assert total/M==-Fraction(2,r)*base+a+R

def sample(r,s,rng):
    B=[[1 if (i+j)%2==0 else -1 for j in range(s)] for i in range(r)]
    for _ in range(50*r):
        i,j=rng.sample(range(r),2);D=[a for a in range(s) if B[i][a]!=B[j][a]]
        pos=set(rng.sample(D,len(D)//2))
        for a in D:B[i][a]=1 if a in pos else -1;B[j][a]=-B[i][a]
    return B

if __name__=='__main__':
    for r,s in [(4,4),(4,6),(6,4)]:
        count=0
        for B in tables(r,s):check(B,True);count+=1
        print(r,s,count,'all drift/contrast/transpose checks passed',flush=True)
    rng=Random(371936)
    for r,s in [(6,6),(6,8),(8,12),(12,20)]:
        for _ in range(25):check(sample(r,s,rng),s<=8)
        print(r,s,25,'sampled checks passed',flush=True)
