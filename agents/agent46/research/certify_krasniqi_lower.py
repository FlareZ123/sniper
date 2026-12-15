#!/usr/bin/env python3
"""Finite exact certificates for the lower bound p*delta >= 8/3, p>=4.
Uses integer-only outward intervals; analytic proof handles p>=100.
"""
from functools import lru_cache
from certify_krasniqi_exact import (I,S,q,point,err,ZERO,ONE,TWO,LN2,exp_i,
                                    cells,zmul,zscale,N,evaluate)

BLOCKS=((4,5),(6,8),(9,14),(15,25),(26,48),(49,99))

def cpow(z,n):
    out=(ONE,ZERO)
    while n:
        if n&1: out=zmul(out,z)
        n//=2
        if n: z=zmul(z,z)
    return out

def check_tail(p,alpha):
    # u>=24, s=u/p. For all larger s amplitude decreases,
    # and the derivative envelope on [s/2,s] decreases as well.
    s=q(24,p); x=s/TWO
    assert (I(p)*x.sq()).l> S
    A=ONE/(ONE+s.sq())**(p//2)
    M=I(p)*x/(ONE+x.sq())**((p+1)//2)
    B=exp_i(alpha*LN2)-ONE
    C=TWO*alpha/(ONE-alpha)
    lb=ONE-A-B*(ONE+A)-C*M
    assert lb.l>0,(p,lb)
    return lb

def normalized_at(u,p,v):
    # beta*integral_0^1 (1-v)^(-alpha) g'_p(uv)dv,
    # with integration cells t=1-v. Here u is a point.
    assert u.l==u.h
    s=u/I(p); P=p+1
    ratios=[q(P+j,j+1) for j in range(N+1)]
    out=ZERO
    for C in v:
        zc=s*(ONE-C.c); inv=ONE/(ONE+zc.sq())
        ai=(inv,zc*inv); d=s*C.d
        z=(d*ai[1],-d*ai[0])
        R=point(min(d.mag(),(C.d/(ONE-C.c)).h))
        assert 0<=R.l<=R.h<S
        # First omitted binomial coefficient times R^j, via stable recurrence.
        b=ONE; M=None; tail=None
        for j in range(1,N+2):
            b=b*R*ratios[j-1]
            if j<7: continue
            ratio=R*q(P+j,j+1)
            if ratio.h>=S: continue
            rem=b/(ONE-ratio)
            if rem.h<S//2**65 or j==N+1:
                M=j-1; tail=rem; break
        assert M is not None and M<=N,(p,u,C.c,R,b)
        term=cpow(ai,P); a=ZERO
        for j in range(M+1):
            a=a+term[1]*C.m[0][j]
            if j<M: term=zscale(zmul(term,z),ratios[j])
        a=a+err((tail*point(C.mass.h)).h)
        out=out+a
    return out

def check_block(P,p):
    alpha=q(8,3*P)
    lb=check_tail(p,alpha)
    v=cells(alpha)
    @lru_cache(None)
    def H(raw): return normalized_at(point(raw),p,v)
    stack=[(S,24*S,0)]; n=0; depth=0; low=None
    # |H''| <= (p+1)(p+2)/p^2 < 2. Hence H(u) >= min(H(a),H(b))-(b-a)^2/4.
    assert (p+1)*(p+2)<2*p*p
    while stack:
        a,b,d=stack.pop(); A,B=H(a),H(b)
        l=min(A.l,B.l)-(point(b-a).sq()/I(4)).h
        if l>0:
            n+=1; depth=max(depth,d); low=l if low is None else min(low,l)
            continue
        assert d<22,(p,a/S,b/S,A,B)
        m=(a+b)//2
        stack.append((m,b,d+1));stack.append((a,m,d+1))
    print(f'PASS p in [{P},{p}]: alpha={8}/{3*P}, tail={lb}, cells={n}, evals={H.cache_info().misses}, depth={depth}, min={low/S:.16g}',flush=True)

def analytic_constants():
    from fractions import Fraction as F
    from math import factorial
    a=F(2,75); c=F(8,3); b=F(23,25)
    assert sum(b**j/F(factorial(j)) for j in range(7))>F(5,2)
    assert F(25,2)*(1-F(25,200)-F(25,10000)) > 2*c*(1+b)/((1-a)*(1-a*b))
    assert 2*a*(1+b)/((1-a)*(1-a*b))<F(1,2)
    assert F(256)*F(51,10000)<F(112,81)
    assert F(25,4)>2*c/(1-a)*F(25,23)
    assert sum(F(1,j*j) for j in range(1,6))+F(1,5)<F(5,3)
    assert c*F(5,3)/(1-a)<5
    print('PASS analytic constants for p>=100',flush=True)

def check_exception():
    a=q(8,9); v=cells(a); r=evaluate(q(29,16),3,0,24,v,a)
    assert r.h<0
    print('PASS p=3 negative witness at alpha=8/9:',r,flush=True)

if __name__=='__main__':
    import sys
    analytic_constants()
    if len(sys.argv)==1 or '3' in sys.argv[1:]: check_exception()
    for P,p in BLOCKS:
        if len(sys.argv)==1 or str(p) in sys.argv[1:]: check_block(P,p)
