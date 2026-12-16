#!/usr/bin/env python3
"""Exact replay of two-cut signed pair and moment identities."""
from math import comb, factorial, prod
from functools import lru_cache
from fractions import Fraction
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def dist(m):return [(z,(-1 if z%2 else 1)*C(2*m,m+z)) for z in range(-m,m+1)]
def tail(m,x):
    if m==0:return int(x>=0)
    return (-1 if x%2 else 1)*C(2*m-1,m+x)
def signed(a,b,c,s):return sum(w*tail(a,z)*tail(b,s*z) for z,w in dist(c))
def dixon(a,b,c):
    N=prod(factorial(2*x) for x in (a,b,c))*factorial(a+b+c)
    D=prod(factorial(x) for x in (a,b,c,a+b,a+c,b+c))
    assert N%D==0
    return N//D
def expected(a,b,c,s):
    if a and b:return Fraction(dixon(a,b,c)*(a+b+c-s*c),4*(a+b+c))
    if a:return sum(C(2*c,c+z)*C(2*a-1,a+z) for z in range(-c,c+1) if s*z>=0)
    if b:return sum(C(2*c,c+z)*C(2*b-1,b+s*z) for z in range(c+1))
    return 1 if not c else (C(2*c,c) if s==-1 else C(2*c,c)//2)
def polys(a,b,c,s):
    r=a+b+c; dp={(0,0):1}
    for i in range(1,r+1):
        q={}
        for (h,j),v in dp.items():
            for e in (-1,0,1):
                z=h+e;k=j+int(e!=0)
                if i==a and z<0:continue
                if i==a+b and s*z<0:continue
                q[z,k]=q.get((z,k),0)+v
        dp=q
    return [dp.get((0,2*k),0) for k in range(r//2+1)]
def moment(g,r,j):
    if (r+j)%2:return Fraction()
    return sum((Fraction(v*comb(k,l)*(-1 if (k-l)%2 else 1),4**k*(r+j-2*k+2*l+1)) for k,v in enumerate(g) for l in range(k+1)),Fraction())
def weak_linear(g,r,pad=0):
    return sum((Fraction(comb(r+pad-1,j),2**(r+pad-1))*moment(g,r,j) for j in range(r+pad)),Fraction())
@lru_cache(None)
def matchings(S):
    if not S:return ((),)
    i,*rest=S
    return tuple(((i,j),)+M for j in rest for M in matchings(tuple(k for k in rest if k!=j)))
def match_value(M,a,b,c,s):
    n=a+b+c;A=B=C=0
    for i,j in M:
        if j>=n:continue
        u=int(i<a<=j);v=int(i<a+b<=j)
        if not u and not v:return 0
        A+=u*(1-v);B+=v*(1-u);C+=u*v
    return Fraction(signed(A,B,C,s),2**(A+B+C))
if __name__=='__main__':
    cnt=0
    for a,b,c in product(range(13),repeat=3):
        for s in (-1,1):
            x=signed(a,b,c,s);assert x==expected(a,b,c,s) and x>=0,(a,b,c,s,x);cnt+=1
    print('Signed multiplicity configurations:',cnt)
    cnt=0
    for a,b,c in product(range(1,5),repeat=3):
        for s in (-1,1):
            r=a+b+c;g=polys(a,b,c,s)
            for j in range(r+3):assert moment(g,r,j)>=0
            assert weak_linear(g,r)>0
            cnt+=1
    print('Moment/strict linear boards:',cnt)
    cnt=0
    for a,b,c in product(range(1,4),repeat=3):
        for s in (-1,1):
            r=a+b+c;g=polys(a,b,c,s)
            for j in range(3):
                if (r+j)%2 or r+j>10:continue
                ms=matchings(tuple(range(r+j)))
                target=sum((match_value(M,a,b,c,s) for M in ms),Fraction())/len(ms)/(r+j+1)
                assert target==moment(g,r,j),(a,b,c,s,j,target,moment(g,r,j));cnt+=1
    print('Independent perfect-matching expectation moments:',cnt)
    M=((0,2),(1,4),(3,6),(5,7));w='LL0L0LL';cut=[i for i,x in enumerate(w) if x=='L']
    total=0
    for signs in product((-1,0,1),repeat=len(M)):
        if all(sum(s for (i,j),s in zip(M,signs) if i<=k<j)>=0 for k in cut):
            total+=prod(2 if s==0 else -1 for s in signs)
    assert total==-1
    a,b,c,d,e,f=1,1,3,1,3,2
    eq=sum(u*v*w*z*tail(a,k+x)*tail(b,k-y) for x,u in dist(d) for y,v in dist(f) for q,w in dist(e) if x+y+q==0 for k,z in dist(c))
    assert eq==-35
    print('Both pointwise obstructions reproduced.')
