#!/usr/bin/env python3
"""Exact scalar identities and literal determinant endpoint diagnostics.
No floating point is used in the certificates; the asymptotic theorem is analytic.
"""
from fractions import Fraction as F
from itertools import permutations
from math import factorial
from collections import Counter

Q = (2,1,1,0)
PERMS = list(permutations(range(4)))

def parity(p):
    return (-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))

def displacement(p):
    return tuple(Q[i]-Q[p[i]] for i in range(4))

def prod(xs):
    v=1
    for a in xs:v*=a
    return v

def scalar_checks():
    types=Counter(tuple(sorted(displacement(p))) for p in PERMS)
    assert types == {(0,0,0,0):2,(-1,0,0,1):8,(-2,0,0,2):2,
                     (-1,-1,1,1):4,(-1,-1,0,2):4,(-2,0,1,1):4}
    dangerous=[]
    for p in PERMS:
        delta=displacement(p)
        if sorted(delta)==[-1,-1,0,2]:
            v=F(parity(p))
            for i in range(4):v*=F(2+delta[i])**(i-p[i])
            dangerous.append((p,v))
        if -2 in delta: assert p[3]==0
    assert [v for _,v in dangerous]==[F(-1,32),F(1,64),F(1,64),F(-1,128)]
    assert sum(v for _,v in dangerous)==F(-1,128)
    # Independent rational spot checks; the generic polynomial identities
    # are proved in CriticalCaps3.lean, not inferred from these samples.
    for t in map(F,range(1,7)):
        for x in [F(i,7) for i in range(1,7)]:
            a,b,c,e=t-1,1/t,(t-2)/(1+x),(1-x)/(t+1)
            D=t*(1-a*e-b*c+c*e)
            U=t*(c*e-1)**2
            L=t*(2*e-b-a*e*e)
            assert D==(t*(t-1)*x*x+3*t*x+t+2)/((t+1)*(1+x))
            assert U==t*(2*t*x-x+3)**2/((t+1)**2*(1+x)**2)
            assert L==-(t*(t-1)*x*x+4*t*x-t+1)/(t+1)**2
            p,q,z=F(5,3),F(-2,3),F(7,4)
            M=[[1,p,p*c,z],[q,1,a,p*c],[q*e,b,1,p],[0,q*e,q,1]]
            det=sum(parity(P)*prod(M[i][P[i]] for i in range(4)) for P in PERMS)
            assert t*det==1-2*D*p*q+U*(p*q)**2+L*z*q*q
    for a in map(F,range(1,7)):
        for b in map(F,range(1,7)):
            for h in map(F,range(1,7)):
                for r in map(F,range(1,7)):
                    assert (r+a)*(r+h*b)-(r+b)*(r+h*a)==r*(a-b)*(1-h)
    print('scalar identities: PASS; dangerous prefactor = -1/128', flush=True)

def endpoint(d,m,c,limit=None):
    """Integer E_j = C^N f_j, exact truncated coefficient vector."""
    N=4*m; C=m+c; limit=N if limit is None else min(limit,N)
    fac=[1]
    for i in range(1,m+2*d+4):fac.append(fac[-1]*i)
    nf=factorial(N)
    out=[0]*(limit+1); base=[0]*(limit+1); danger=[0]*(limit+1)
    for p in PERMS:
        dl=displacement(p)
        hi=[m+d*dl[i] for i in range(4)]
        lo=[i-p[i] for i in range(4)]
        lens=[hi[i]-lo[i] for i in range(4)]
        if min(lens)<0:continue
        assert sum(lens)==N
        coef=[1]+[0]*limit; deg=0
        for i in range(4):
            for h in range(lo[i],hi[i]):
                a=C-h; b=h; deg=min(deg+1,limit)
                for j in range(deg,0,-1):coef[j]=a*coef[j]+b*coef[j-1]
                coef[0]*=a
        weight=parity(p)*(nf//prod(fac[k] for k in lens))
        group=base if not any(dl) else danger if sorted(dl)==[-1,-1,0,2] else None
        for j,k in enumerate(coef):
            out[j]+=weight*k
            if group is not None:group[j]+=weight*k
    return out,base,danger

def diagnostics():
    # Complete exact signs and integer reserves in these finite cases only.
    for d,m in [(10,14),(10,17),(12,20),(20,28),(20,35),(30,45)]:
        E,B,Q=endpoint(d,m,0)
        N=4*m; assert E[0]==E[N]==0
        reserve=N*(m-1)*m**N
        assert all(v>=reserve for v in E[1:N])
        print('subcritical',d,m,'full reserve PASS',flush=True)
    # Exact low-prefix signs only, not a certificate for uncomputed indices.
    cases=[(64,0,0,[]),(64,12,0,[]),(128,0,0,[]),(128,16,0,[5,6]),
           (128,20,1,[]),(128,36,1,[1,2]),(256,0,0,[]),
           (256,24,0,[5,6,7,8]),(256,24,1,[]),(256,48,1,[1,2,3,4]),
           (256,48,2,[]),(512,25,0,[5,6,7,8]),(512,25,1,[]),
           (512,50,1,[1,2,3,4]),(512,50,2,[])]
    for d,ell,c,expected in cases:
        m=2*d+ell; E,B,Q=endpoint(d,m,c,24)
        neg=[j for j,v in enumerate(E) if v<0]
        assert Q[0]==0
        if c==0:assert E[0]==0
        assert neg==expected,(d,ell,c,neg,expected)
        print('critical prefix',d,ell,c,'negative',neg,flush=True)

if __name__=='__main__':
    scalar_checks();diagnostics()
