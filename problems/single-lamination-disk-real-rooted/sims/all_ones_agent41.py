#!/usr/bin/env python3
"""Exact all-ones single-lamination disk polynomial recognition/minimal order."""
from math import gcd,isqrt
from itertools import product
from random import Random

def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,c): return tuple(c*x for x in a)
def qmul(a):return (0,)+a

def divisors(n):
    a=[];b=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            a.append(i)
            if i*i!=n:b.append(n//i)
    return a+b[::-1]

def factors(n,k):
    if k==1:
        yield (n,); return
    for a in divisors(n):
        for t in factors(n//a,k-1):yield (a,)+t

def euclid(a,b):
    assert gcd(a,b)==1
    count=0
    while a!=b:
        if a<b:a,b=b,a
        k=(a-1)//b
        a-=k*b;count+=k
    assert a==b==1
    return count

def value(a,b,internal,u,v):
    A,B=(a,),(b,)
    for j,k in enumerate(internal,start=2):
        if j%2==0:B=add(B,scale(qmul(A),k))
        else:A=add(A,scale(B,k))
    m=len(internal)+2
    return add(scale(B,u),scale(qmul(A),v)) if m%2==0 else add(scale(A,u),scale(B,v))

def representations(P):
    P=tuple(P); d=len(P)-1
    if d<1 or any(type(c)!=int or c<=0 for c in P):return
    for m in (2*d,2*d+1):
        for f in factors(P[-1],m):
            a,v=f[0],f[-1]; internal=f[1:-1]
            if m%2==0:
                endpoints=((b,P[0]//b) for b in divisors(P[0]))
            else:
                S=sum(internal[1::2]); end=[]
                for b in range(1,(P[0]-1)//v+1):
                    den=a+b*S; num=P[0]-b*v
                    if num%den==0 and num//den>0:end.append((b,num//den))
                endpoints=iter(end)
            for b,u in endpoints:
                if gcd(a,b)!=1 or gcd(u,v)!=1:continue
                if value(a,b,internal,u,v)==P:
                    yield (euclid(a,b)+sum(internal)+euclid(u,v)+4,a,b,internal,u,v)

def minimum_n(P):
    return min((x[0] for x in representations(P)),default=None)

def strip_census(max_n):
    """All target strip words; reflect to make final step replace L."""
    found={}; checked=0
    for n in range(4,max_n+1):
        l=n-3
        for w in product(range(2),repeat=l-1):
            w=w+(0,)
            chains=[[1],[2]]
            for i,c in enumerate(w):chains[c].append(i+3)
            boundary=[0]+chains[0]+chains[1][::-1]
            assert len(boundary)==n
            for start in range(1,n):
                for end in range(start+2,min(n,start+n-2)+1):
                    B=set(boundary[start:end]); assert 2<=len(B)<=n-2
                    def I(a,b):return int((a in B)!=(b in B))
                    p,t=1,2; A,C=(1,),(1,)
                    for i,c in enumerate(w):
                        r=i+3
                        e=(I(0,r)+I(p,t)-I(0,p)-I(r,t))//2
                        f=(I(0,r)+I(p,t)-I(0,t)-I(p,r))//2
                        assert e in (0,1) and f in (0,1)
                        D=add(qmul(A) if e else A,qmul(C) if f else C)
                        if c==0:p,A=r,D
                        else:t,C=r,D
                    checked+=1
                    if len(A)>1:found.setdefault(A,n)
    return found,checked

def main():
    found,checked=strip_census(11)
    for P,n in found.items():
        k=minimum_n(P)
        assert k==n,(P,n,k,list(representations(P)))
    for d in range(1,11):
        P=value(1,1,(1,)*(2*d-2),1,1)
        assert minimum_n(P)==2*d+2
        if d>=3:assert minimum_n(P[::-1]) is None
    rng=Random(410787)
    for _ in range(80):
        d=rng.randint(1,3);m=2*d+rng.randrange(2)
        a,b,u,v=(rng.randint(1,6) for _ in range(4))
        g=gcd(a,b);a//=g;b//=g;g=gcd(u,v);u//=g;v//=g
        internal=tuple(rng.randint(1,3) for _ in range(m-2))
        P=value(a,b,internal,u,v)
        assert minimum_n(P)<=euclid(a,b)+sum(internal)+euclid(u,v)+4
    print(f'PASS: {checked} geometric strip/color cases, {len(found)} distinct nonconstant polynomials, exact minimum orders; 80 random inverse data, staircase and reciprocal tests')
if __name__=='__main__':main()
