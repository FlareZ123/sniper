#!/usr/bin/env python3
"""Exact certificate for the hollow nonnegative Hessenberg growth-rate bounds.

All upper-bound checks use integer polynomial arithmetic. The lower-bound
witness uses Fraction pairs representing Gaussian rationals.
"""
from itertools import product, combinations
from math import comb, factorial
from fractions import Fraction


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c


def scale(a,c): return [c*v for v in a]


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a


def cheby(n):
    T=[[1],[0,1]]
    for _ in range(2,n+1):
        T.append(add([0]+scale(T[-1],2),scale(T[-2],-1)))
    return T


def abs2(q,T):
    """Integer polynomial in c=cos(theta) representing |q(exp(i theta))|^2."""
    c=[sum(x*x for x in q)]
    for j in range(1,len(q)):
        c=add(c,scale(T[j],2*sum(q[i]*q[i+j] for i in range(len(q)-j))))
    return trim(c)


def bernstein(p):
    """Bernstein coefficients of p(2t-1), multiplied by degree factorial."""
    p=trim(p[:]); n=len(p)-1
    a=[sum(p[k]*comb(k,j)*(-1)**(k-j) for k in range(j,n+1))*2**j
       for j in range(n+1)]
    d=factorial(n)
    return [sum(a[j]*comb(i,j)*(d//comb(n,j)) for j in range(i+1))
            for i in range(n+1)]


def split(b):
    """Exact midpoint de Casteljau children, each scaled by 2^degree."""
    n=len(b)-1
    L=[b[0]<<n]; R=[b[-1]<<n]
    for k in range(1,n+1):
        b=[x+y for x,y in zip(b,b[1:])]
        L.append(b[0]<<(n-k)); R.append(b[-1]<<(n-k))
    return L,R[::-1]


def cert(p,maxdepth=15):
    stack=[(bernstein(p),0)]
    leaves=0; depth=0
    while stack:
        b,d=stack.pop()
        if min(b)>=0:
            leaves+=1; depth=max(d,depth); continue
        if d==maxdepth or b[0]<0 or b[-1]<0:
            return False,leaves,depth
        a,c=split(b)
        stack.extend(((a,d+1),(c,d+1)))
    return True,leaves,depth


def rows(m):
    """All endpoint blocks; trailing characteristic polynomials Q_0,...,Q_m."""
    ij=list(combinations(range(m),2))
    for bits in product((0,2),repeat=len(ij)):
        a=dict(zip(ij,bits)); q=[[1]]
        for j in range(1,m+1):
            # First interval in the trailing j-vertex block.
            p=[0]+q[-1]
            for l in range(2,j+1):
                p=add(p,scale(q[j-l],-a[m-j,m-j+l-1]))
            q.append(p)
        yield q


def check_upper(m,p,q):
    assert p>q>0
    R=Fraction(p,q)
    t=[1]
    for j in range(1,m):
        t.append(t[-1]+2*sum(t[:-1]))
        assert t[j]<=R**j,(j,t[j],R**j)
    L=q**(2*m)*(p-q)**2
    V=4*q**(2*m+2)
    U=p**(2*m)*(p-q)**2
    K=16*q**(4*m+2)*(p-q)**2
    T=cheby(m)
    pairs=0; maxdepth=0; leaves=0; blocks=0; seen=set()
    for r in rows(m):
        blocks+=1
        A=abs2(r[m],T)
        for mask in product((0,1),repeat=m):
            s=[0]
            for b,f in zip(mask,r):
                if b: s=add(s,f)
            B=abs2(s,T)
            key=(tuple(A),tuple(B))
            if key in seen: continue
            seen.add(key)
            D=add([U],add(scale(A,-L),scale(B,-V)))
            E=add(mul(D,D),scale(mul(A,B),-K))
            for h in (D,E):
                ok,l,d=cert(h)
                assert ok,(m,p,q,r,mask,h)
                leaves+=l; maxdepth=max(maxdepth,d)
            pairs+=1
    assert blocks==2**(m*(m-1)//2)
    print("upper",R,"blocks",blocks,"distinct pairs",pairs,
          "certified leaves",leaves,"max depth",maxdepth)
    return pairs,leaves,maxdepth


def check_lower():
    F=Fraction
    x=(F(95,1000),F(-457,1000))
    def cmul(x,y):
        return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
    def cadd(x,y): return x[0]+y[0],x[1]+y[1]
    def norm(x): return x[0]**2+x[1]**2
    powers=[(F(1),F(0))]
    for j in range(1,9): powers.append(cmul(powers[-1],x))
    D=powers[0]
    for j in (2,3,6,7,8):
        D=cadd(D,(2*powers[j][0],2*powers[j][1]))
    assert norm(x)==F(108937,500000)
    assert norm(x)-norm(D)==F(
        53896739164631055691701783907906508721479,
        976562500000000000000000000000000000000000000)
    assert norm(D)<norm(x)
    assert 1/norm(x)>F(107,50)**2
    print("lower squared rate",1/norm(x),"strict pole witness certified")


if __name__=="__main__":
    check_lower()
    assert check_upper(5,219,100)==(17950,35927,2)
    print("All exact rational/integer growth certificates passed.")
