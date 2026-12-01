#!/usr/bin/env python3
"""Exact rational certificate for intermediate star thresholds.
Only standard library. Floating point proposes rational witnesses; every
proof comparison is exact on its whole interval.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

# Claimed thresholds, checked rather than assumed.
THRESHOLDS = {3:19,4:20,5:22,6:24,7:27,8:30,9:33,10:36,11:38,12:41,13:44,14:47,15:50,16:53,17:56,18:59,19:62,20:65}
SCALE = 10**6

def powlin(a,b,p):
    return [comb(p,j)*a**(p-j)*b**j for j in range(p+1)]

def add(*terms):
    p=max(len(t) for t in terms)
    return [sum(t[i] for t in terms if i<len(t)) for i in range(p)]

def mul(c,a): return [c*x for x in a]

@lru_cache(None)
def restricted(n,k,p):
    # k negative leaves at -1, v positive leaves at (k+x)/v, center -x.
    # Numerator and denominator multiplied by v**(p-1).
    v=n-1-k; s=v**(p-1)
    N=add([s*k],powlin(k,1,p),mul(s,powlin(0,1,p)))
    D=add(mul(s*k,powlin(1,-1,p)),powlin(k,v+1,p))
    return N,D

@lru_cache(None)
def projective4(n,k,chart):
    # inputs A,B; either (A,B)=(t,1) or (1,t). Multiply by n**4.
    v=n-1-k
    A,B=((0,1),(1,0)) if chart==0 else ((1,0),(0,1))
    S=tuple(k*A[i]+v*B[i] for i in (0,1))
    U=tuple(n*A[i]-S[i] for i in (0,1))
    V=tuple(n*B[i]-S[i] for i in (0,1))
    N=add(powlin(*S,4),mul(k,powlin(*U,4)),mul(v,powlin(*V,4)))
    D=mul(n**4,add(mul(k,powlin(*A,4)),mul(v,powlin(*B,4))))
    return N,D

def ev(a,x):
    ans=0
    for c in reversed(a): ans=ans*x+c
    return ans

def ratio(n,k,p,x):
    N,D=restricted(n,k,p)
    assert 0<x<1 and ev(D,x)>0
    return ev(N,x)/ev(D,x)

def bernstein(a,lo,hi):
    # power coefficients of P(lo+(hi-lo)t), then Bernstein coefficients
    p=len(a)-1
    power=[sum(a[j]*comb(j,i)*lo**(j-i) for j in range(i,p+1))*(hi-lo)**i for i in range(p+1)]
    return [sum(power[i]*F(comb(j,i),comb(p,i)) for i in range(j+1)) for j in range(p+1)]

def certify_positive(a,lo=F(0),hi=F(1),depth_limit=50):
    root=bernstein(a,lo,hi); stack=[(root,0)]; nodes=0; maxdepth=0
    while stack:
        b,depth=stack.pop();nodes+=1;maxdepth=max(maxdepth,depth)
        if min(b)>0: continue
        assert b[0]>0 and b[-1]>0 and depth<depth_limit, (depth,b[0],b[-1])
        # de Casteljau subdivision exactly at 1/2
        left=[b[0]];right=[b[-1]]
        while len(b)>1:
            b=[(b[i]+b[i+1])/2 for i in range(len(b)-1)]
            left.append(b[0]);right.append(b[-1])
        stack.append((left,depth+1));stack.append((right[::-1],depth+1))
    return nodes,maxdepth

def compare(q,N,D,lo=F(0),hi=F(1)):
    # D positive on the parameter charts (nonzero input).
    a=add(mul(q.numerator,D),mul(-q.denominator,N))
    return certify_positive(a,lo,hi)

def verify(witnesses):
    total_cases=total_nodes=maxdepth=0
    for p,(Nstar,rows) in sorted(witnesses.items()):
        assert p>=3 and len(rows)==Nstar-2  # n=4..Nstar+1 inclusive
        subtotal=0;depth=0
        for n,num in enumerate(rows,4):
            k_win=1 if n<=Nstar else 2
            x=F(num,SCALE);q=ratio(n,k_win,p,x)
            assert q>1,(p,n,q)
            # At first failure just prove k=2 beats every one-exceptional vector in the formula.
            klose=range(2,(n-1)//2+1) if n<=Nstar else (1,)
            for k in klose:
                if p==4:
                    # Even at failure, bound the *full* one-exceptional subspace.
                    for chart in (0,1):
                        t,d=compare(q,*projective4(n,k,chart),F(-1),F(1))
                        total_cases+=1;subtotal+=t;depth=max(depth,d)
                else:
                    t,d=compare(q,*restricted(n,k,p));total_cases+=1;subtotal+=t;depth=max(depth,d)
            if p==4 and n<=Nstar:
                # Exclude every one-exceptional vector outside the conjectured center/sign domain.
                v=n-2
                for chart,lo,hi in ((0,F(0),F(1)),(1,F(0),F(1)),(1,F(-1,v),F(0))):
                    t,d=compare(q,*projective4(n,1,chart),lo,hi)
                    total_cases+=1;subtotal+=t;depth=max(depth,d)
        total_nodes+=subtotal;maxdepth=max(maxdepth,depth)
        print(f'p={p:2d} N*={Nstar:3d} certificate_nodes={subtotal:6d} depth={depth}',flush=True)
    print(f'PASS comparisons={total_cases} Bernstein_nodes={total_nodes} max_depth={maxdepth}')

def propose(n,k,p):
    # The search is NOT a proof of unimodality or optimality. It just selects
    # one rational test input; even a bad proposal cannot make compare pass.
    v=n-1-k
    def f(x):
        a=(k+x)/v
        return (k+v*a**p+x**p)/(k*(1-x)**p+v*(a+x)**p)
    lo,hi=0.,1.
    for _ in range(60):
        a=(2*lo+hi)/3; b=(lo+2*hi)/3
        if f(a)<f(b): lo=a
        else: hi=b
    return round((lo+hi)*SCALE/2)

if __name__=='__main__':
    verify({p:(ns,[propose(n,1 if n<=ns else 2,p) for n in range(4,ns+2)])
            for p,ns in THRESHOLDS.items()})
