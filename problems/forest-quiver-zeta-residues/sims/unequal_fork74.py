#!/usr/bin/env python3
"""Exact rank-one two-fork / single-path transfer and valuation diagnostics."""
from fractions import Fraction as F
from itertools import product
from math import gcd
import random


def params(a,b,c,ws,n):
    M=sum(a)+sum(b)+c+sum(ws)
    Bs=[sum(ws[i:]) for i in range(len(ws))]
    r=n-1
    D=sum(M-B for B in Bs)
    ss=[a[i]+b[i] for i in (0,1)]
    # (sign, leading monomial, numerator factors, denominator factors)
    ts=[((-1)**(len(ws)+1),D,[],[n*M]+[M-B for B in Bs])]
    for i in (0,1):
        ts.append((-1,-ss[i],[ss[i]], [r*M-a[i],M-b[i]]+[(n-2)*M+b[i]+B for B in Bs]))
    ts.append((1,(n-2)*M-sum(a),ss,[r*M-a[i] for i in (0,1)]+[(n-2)*M+sum(b)]+[(2*n-3)*M+sum(b)+B for B in Bs]))
    assert all(v>0 for _,_,ns,ds in ts for v in ns+ds)
    return M,ts


def formula(a,b,c,ws,n,x):
    M,ts=params(a,b,c,ws,n)
    out=F(0)
    for sign,exp,ns,ds in ts:
        y=sign*x**exp
        for k in ns:y*=1-x**k
        for k in ds:y/=1-x**k
        out+=y
    C=F(1)
    for i in (0,1):
        B=x**(-(n-1)*M-b[i])
        C*= -B/((1-B)*(1-x**(-a[i]-b[i])))
    return C*x**(n*M)*out


def ideal_chain(a,b,c,ws,n,x):
    # 0,1 incoming sources; 2,3 respective private sinks; 4 center.
    weights=list(a)+list(b)+[c]+list(ws)
    N=len(weights);M=sum(weights)
    edges=[(0,2),(1,3),(0,4),(1,4)]+[(j,j+1) for j in range(4,N-1)]
    E=[weights[i]+M*(n-1)*(1-sum(j==i for j,k in edges)) for i in range(N)]
    vals={0:F(1)}
    for mask in range(1,1<<N):
        if any((mask>>j&1)<(mask>>k&1) for j,k in edges):continue
        e=sum(E[i] for i in range(N) if mask>>i&1)
        z=x**(-e)
        assert z!=1
        vals[mask]=z/(1-z)*sum(v for m,v in vals.items() if m&mask==m)
    return sum(vals.values())


def binom_mul(v,k):
    if k>=len(v):return
    for i in range(len(v)-1,k-1,-1):v[i]-=v[i-k]


def poly_value(a,b,c,ws,n,p,f,indices=(0,1,2,3),precision=None):
    """Exact valuation of a common-denominator numerator, if below precision.
    Valuation normalized to nu(x)=1. Positive denominator exponents are units.
    The polynomial is computed modulo x^precision before specialization.
    """
    M,allts=params(a,b,c,ws,n)
    ts=[allts[i] for i in indices]
    shift=min(t[1] for t in ts)
    # Use common multiset denominator with maximum multiplicities.
    from collections import Counter
    den=Counter()
    for _,_,_,ds in ts:den |= Counter(ds)
    if precision is None:precision=3*M+2
    count=precision-shift
    assert count>0
    coeff=[0]*count
    for sign,exp,ns,ds in ts:
        v=[0]*count
        if exp-shift>=count:continue
        v[exp-shift]=sign
        for k in ns+list((den-Counter(ds)).elements()):binom_mul(v,k)
        for i,k in enumerate(v):coeff[i]+=k
    g=gcd(M,f);d=M//g;e=f//g
    q=p**e
    out=[0]*d
    for i,v in enumerate(coeff):
        if v:out[i%d]+=v*q**(i//d)
    def vp(k):
        v=0
        while k%p==0:k//=p;v+=1
        return v
    vals=[F(i+shift)+F(M,f)*vp(k) for i,k in enumerate(out) if k]
    if not vals or min(vals)>=precision:return None
    return min(vals)


def predicted(a,b,c,ws,n,p,f):
    """The proved scope and necessary conditions of the residual binary ties."""
    s=[a[i]+b[i] for i in (0,1)];A=sum(a);M=sum(s)+c+sum(ws)
    if n>=3 or p!=2:return True
    if sum(v==max(*s,A) for v in (*s,A)) in (1,3):return True
    if s[0]==s[1]>A:return F(M,f)!=s[0]-A
    i=0 if s[0]>s[1] else 1;j=1-i
    assert s[i]==A>s[j]
    return ws[-1]!=a[i]-s[j]


def forced_prefix(a,b,d,U):
    """Unique suffix-gap set that kills coefficients 0..U in F_2."""
    h=a+d;s=a+b;v=b+d
    mask=(1<<(U+h+1))-1
    P=1;Pb=1;S=[]
    def mul(x,y):
        z=0
        while y:
            bit=y&-y;z^=x<<(bit.bit_length()-1);y^=bit
        return z&mask
    for j in range(U+1):
        k=mul((1^P)>>h,Pb)
        z=k^(k<<(s+h))^P^(P<<s)
        if z>>j&1:
            S.append(j)
            P=(P^(P<<(h+j)))&mask
            Pb=(Pb^(Pb<<(v+j)))&mask
    return S


def forced_diagnostics():
    count=0
    for a in range(1,8):
        for d in range(1,8):
            h=a+d;s=2*a
            S=forced_prefix(a,a,d,150)
            expected=[0];k=s+h
            while k-h<=150:expected.append(k-h);k*=2
            assert S==expected,(a,d,S,expected)
            for L in range(1,len(S)+1):
                ps=S[:L];U=ps[-1]
                ws=[ps[i]-ps[i-1] for i in range(len(ps)-1,0,-1)]+[d]
                A=d+s
                for c in set([1,2,7,max(1,U-s)]):
                    M=2*d+5*a+c+U
                    val=poly_value([A,a],[a,a],c,ws,2,2,1,indices=(1,2,3))
                    assert val is not None and val<M-s,(a,d,c,ps,val,M)
                    assert poly_value([A,a],[a,a],c,ws,2,2,1) is not None
                    count+=1
    print('geometric forced-prefix and high-denominator checks:',count)


def run():
    rng=random.Random(7411)
    for k in range(90):
        a=[rng.randint(1,4) for _ in range(2)];b=[rng.randint(1,4) for _ in range(2)]
        c=rng.randint(1,4);ws=[rng.randint(1,4) for _ in range(rng.randint(1,4))]
        n=rng.randrange(2,5);x=F(rng.randrange(2,5))
        assert formula(a,b,c,ws,n,x)==ideal_chain(a,b,c,ws,n,x)
    print('literal rational ideal-chain checks: 90')
    count=0;ties=0;unresolved=0
    for k in range(4000):
        a=[rng.randrange(1,10) for _ in range(2)];b=[rng.randrange(1,10) for _ in range(2)]
        c=rng.randrange(1,10);ws=[rng.randrange(1,13) for _ in range(rng.randrange(1,7))]
        n=rng.randrange(2,6);p=rng.choice([2,3,5,7]);f=rng.randrange(1,5)
        if k%4==0:
            # Equal-total higher-rank tests including unequal individual masses.
            n=rng.randrange(3,6);p=2
            s=rng.randrange(2,14)
            a=[rng.randrange(1,s) for _ in range(2)];b=[s-x for x in a]
        if k%4==1:
            # Force an exact opposite tie, and sometimes its secondary tie.
            n=2;b[0]=a[1]
            a[0]=a[1]+b[1]+ws[-1]
        v=poly_value(a,b,c,ws,n,p,f)
        assert v is not None, (a,b,c,ws,n,p,f)
        count+=1
        if not predicted(a,b,c,ws,n,p,f):ties+=1
        if n==2 and p==2 and not predicted(a,b,c,ws,n,p,f):
            v0=poly_value(a,b,c,ws,n,p,f,indices=(1,2,3))
            if v0 is None:unresolved+=1
    print('exact ramified valuation checks:',count,'residual tie cases:',ties,'undetected tail valuations:',unresolved)
    forced_diagnostics()


if __name__=='__main__':run()
