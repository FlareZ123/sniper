"""Exact recurrence checks for Agent47's positive slack and leading phase laws.
Uses A106/A72 K,S,P recurrence, independent closed leading series; standard library.
"""
from functools import lru_cache
from math import comb, factorial, prod
from fractions import Fraction as F

Z=(0,); ONE=(1,); Q=(0,1)
def trim(p):
    p=list(p)
    while len(p)>1 and not p[-1]: p.pop()
    return tuple(p) or Z
def add(*ps):
    z=[0]*max([len(p) for p in ps]+[1])
    for p in ps:
        for i,v in enumerate(p): z[i]+=v
    return trim(z)
def sc(p,s): return trim(x*s for x in p)
def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): z[i+j]+=x*y
    return trim(z)
def W(b,t): return prod(b-1-2*j for j in range(t))
@lru_cache(None)
def K(a,c,r):
    if c<0 or a<2*r or r<0: return Z
    if c==0: return ONE if r==0 else Z
    p=mul(Q,K(a,c-1,r))
    if c>=2: p=add(p,sc(S(a,c-2,r),c-1))
    if r: p=add(p,S(a-2,c,r-1))
    return p
@lru_cache(None)
def S(a,b,r):
    p=K(a,b+1,r)
    for t in range(b//2+1):
        for e in range(r+1):
            k=t+e
            if 2*k<=a+b-1:
                p=add(p,sc(mul(K(a-2*e,b-2*t,r-e),P(a+b-1,k)),comb(k,e)*W(b,t)))
    return p
@lru_cache(None)
def P(A,r): return add(*(K(a,1,r) for a in range(2*r,A+1)))
@lru_cache(None)
def powerG(d,n):
    if n==0: return ONE
    p=sc(Q,F(d,factorial(n)))
    for j in range(1,n): p=mul(p,(j,d+2*n-2*j))
    return p
@lru_cache(None)
def E(m,r):
    return add(*(sc(mul(powerG(1,m+r-j),powerG(-1,j)),comb(m+r-j,m)) for j in range(r+1)))
@lru_cache(None)
def C(m): return F(comb(2*m,m),4**m)
@lru_cache(None)
def N(m,r):
    out=sc(mul((2*m,1),E(m,r)),C(m))
    if r: out=add(out,sc(E(m+1,r-1),2*(m+1)*C(m+1)))
    return out
@lru_cache(None)
def O(m,r):
    return add(*(sc(mul(powerG(1,i+j),N(m-i,r-j)),comb(i+j,i)) for i in range(m+1) for j in range(r+1)))
def leading(c,r):
    m=c//2
    dc=prod(range(c-1,0,-2))
    return sc(O(m,r) if c%2 else E(m,r),dc*factorial(m+r))
def differences(row):
    out=[]
    while row:
        out.append(row[0]); row=[add(y,sc(x,-1)) for x,y in zip(row,row[1:])]
    return out

def main():
    cells=0
    for c in range(1,13):
        for r in range(7):
            d=c//2+r
            ds=differences([K(2*r+s,c,r) for s in range(d+5)])
            assert all(p==Z for p in ds[d+1:]),(c,r,'degree')
            assert all(v>=0 and int(v)==v for p in ds[:d+1] for v in p),(c,r,'positive')
            for j,p in enumerate(ds):
                assert all(not v or j<=c+2*r-k for k,v in enumerate(p)),(c,r,j,'luck-degree')
            assert ds[d]==leading(c,r),(c,r,ds[d],leading(c,r))
            for s in (d+6,d+10):
                assert K(2*r+s,c,r)==add(*(sc(p,comb(s,j)) for j,p in enumerate(ds[:d+1])))
            cells+=1
    scells=0
    for b in range(12):
        for r in range(7):
            d=b//2+r+1
            ds=differences([S(2*r+s,b,r) for s in range(d+4)])
            assert all(p==Z for p in ds[d+1:])
            assert all(v>=0 for p in ds for v in p)
            assert all(not v or j<=b+2+2*r-k for j,p in enumerate(ds) for k,v in enumerate(p))
            scells+=1
    for r in range(9):
        ds=differences([K(2*r+s,1,r) for s in range(r+1)])
        for s in (r,r+4,r+12):
            assert P(2*r+s,r)==add(*(sc(p,comb(s+1,j+1)) for j,p in enumerate(ds)))
    print(f'PASS: {cells} K and {scells} S Newton cells, general leading-series identities, nine prefix sums')

if __name__=='__main__': main()
