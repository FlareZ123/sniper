#!/usr/bin/env python3
"""Exact polynomial certificate for adjacent exponential chord gaps."""
from fractions import Fraction as Q
from math import comb, factorial, gcd, ceil
from collections import defaultdict

def mul(p,q):
    z=defaultdict(int)
    for i,a in p.items():
        for j,b in q.items():z[i+j]+=a*b
    return {i:a for i,a in z.items() if a}
def power(p,n):
    z={0:1}
    while n:
        if n&1:z=mul(z,p)
        n//=2
        if n:p=mul(p,p)
    return z
def add(p,q):
    z=defaultdict(int,p)
    for i,b in q.items():z[i]+=b
    return {i:a for i,a in z.items() if a}
def scale(p,c):return {i:a*c for i,a in p.items() if a*c}
def cos_interval(d):
    # Machin arctan alternating rational pi bounds, Taylor cos decreasing.
    def atan(n):
        x=sum(Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(32));return x,x+Q(1,65*n**65)
    a,b=atan(5);c,e=atan(239);lo=(16*a-4*e)/d;hi=(16*b-4*c)/d
    def cos(x,n):return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(n))
    l=cos(hi,16);u=cos(lo,17)
    den=10**9
    return l.numerator*den//l.denominator,-(-u.numerator*den//u.denominator),den

def polynomial_pair(d,k,g):
    # g=desired gap. r=u^k, s=u^d. e^(2g r) <= E(r), degree K+1.
    cl,_,den=cos_interval(d);_,cu,den1=cos_interval(k);assert den==den1
    p=power({0:den,d:-2*cu,2*d:den},k)
    q=power({0:den,k:-2*cl,2*k:den},d)
    K=max(16,ceil(4*g)+1);assert 2*g/(K+2)<Q(1,2)
    co=[(2*g)**j/factorial(j) for j in range(K+1)]+[2*(2*g)**(K+1)/factorial(K+1)]
    common=1
    for a in co:common=common*a.denominator//gcd(common,a.denominator)
    ep={j*k:int(a*common) for j,a in enumerate(co)}
    ans=add(scale(p,den**(d-k)*common),scale(mul(q,ep),-1))
    # Divisible by u^k; factor exact vanishing at zero.
    assert min(ans)==k
    return {i-k:a for i,a in ans.items()}

def polynomial(d,g):return polynomial_pair(d,d-1,g)

def bern(p):
    n=max(p);fac=factorial(n)
    cs={j:fac//comb(n,j)*v for j,v in p.items()}
    return [sum(c*comb(i,j) for j,c in cs.items() if j<=i) for i in range(n+1)]
def positive(p,depth=12):
    def split(b):
        n=len(b)-1;l=[b[0]<<n];r=[b[-1]<<n];v=b
        for i in range(1,n+1):
            v=[a+b for a,b in zip(v,v[1:])];l.append(v[0]<<(n-i));r.append(v[-1]<<(n-i))
        return l,r[::-1]
    todo=[(bern(p),0)];maxd=0;cells=0
    while todo:
        b,i=todo.pop()
        if min(b)>0:maxd=max(maxd,i);cells+=1;continue
        if i>=depth or b[0]<=0 or b[-1]<=0:return False,maxd,cells
        l,r=split(b);todo.extend([(l,i+1),(r,i+1)])
    return True,maxd,cells

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:]):
    g=Q(3,2) if d>=7 else Q(6,5)
    print(d,g,positive(polynomial(d,g)),flush=True)
