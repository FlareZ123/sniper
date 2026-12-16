#!/usr/bin/env python3
"""Exact scalar certificates and independent forced-vacancy diagnostic."""
from fractions import Fraction as F
from math import comb
from random import Random
from collections import Counter

# density bound, hazard bound, exponential moment evaluation point,
# rational upper bounds on y(a*x) along x=1,z1,z2,..., comparison ratio, truncation
ROWS=[
 (F(11,60),F(27,50),F(8,5),[F(x,10000) for x in [12599,13733,14353,14738,14996,15179,15314,15416]],F(4),5),
 (F(1,6),F(3,8),F(7,5),[F(x,10000) for x in [12269,13062,13383]],F(7,2),4),
 (F(1,8),F(1,5),F(6,5),[F(x,10000) for x in [11554,11871]],F(3),2),
 (F(1,10),F(7,50),F(8,7),[F(x,10000) for x in [11184,11354]],F(11,4),2),
 (F(1,12),F(109,1000),F(9,8),[F(x,10000) for x in [10956,11063]],F(5,2),3),
]

def log_lb(z):
    w=(z-1)/(z+1)
    return 2*(w+w**3/3+w**5/5)


def mul(a,b):
    q=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):q[i+j]+=x*y
    return q


def plus(n):return [F(comb(n,k)) for k in range(n+1)]


def coeffs(a,R):
    C=1/(1-a*R); D=F(3,2)*C+C*C
    K=(R-C*a-D*a*a)/a**3
    assert K>0
    return C,D,K


def block_cert(a,R,c,j):
    C,D,K=coeffs(a,R)
    p=mul([0,C,D,K],plus(j));q=[F(0)]*len(p)
    for k in range(1,j+1):
        for i,b in enumerate(plus(j-k)):q[k+i]+=c**k*b/(k+1)
    q=[x-y for x,y in zip(q,p)]
    assert q[0]==0
    q=q[1:]; deg=len(q)-1
    # alpha=a*z/(1+z); coefficients of (1+z)^deg (Q(alpha)/alpha)
    out=[sum(q[k]*a**k*comb(deg-k,i-k) for k in range(i+1)) for i in range(deg+1)]
    assert min(out)>0
    return len(out)


def scalar_checks():
    checks=0
    for a,R,Z,zs,c,j in ROWS:
        C,D,K=coeffs(a,R)
        assert log_lb(Z)>a*Z*Z and C*(Z-1)<1
        B=1/(1-C*(Z-1))
        x=F(1)
        for y in zs:
            assert y<=Z and log_lb(y)>a*x*y
            x=y; checks+=1
        v=B
        for y in reversed(zs):v=1+C*(y-1)*v
        assert v-1<R
        checks+=block_cert(a,R,c,j)
        print('moment row',a,R,'depth',len(zs),'nested upper',float(v-1),'block ratio',c)
    A,Rs,*_=ROWS[0]; Cs=1/(1-A*Rs)
    a,R,*_=ROWS[3]; Ct,Dt,Kt=coeffs(a,R)
    gamma=F(13,24)*Cs*Cs*(1+Rs)
    assert A/2<=a
    # lower larger-meter p_s exceeds upper smaller-meter r_t at alpha=A;
    # after dividing by alpha the difference is a decreasing polynomial.
    assert 1-gamma*A>(1+A)*(Ct/2+Dt*A/4+Kt*A*A/8)
    assert F(3,4)*Ct*Ct*(1+R)<F(9,10)
    assert R/a==F(7,5)
    assert (R-a-F(5,2)*a*a)/a**3==15
    checks+=5
    print('scalar checks:',checks)


def step(q,n,s,a):
    x=next((x for x in range(a,n+1) if x not in q),None)
    if x is None:return None
    return (q+(x,))[-s:]


def run(n,s,w):
    q=()
    for a in w:
        q=step(q,n,s,a)
        if q is None:return None
    return q


def injection_checks():
    rng=Random(271208); trials=0; changes=0
    for _ in range(20000):
        n=rng.randrange(2,32); s=rng.randrange(1,n); m=rng.randrange(s,4*s+3)
        w=tuple(rng.randrange(1,n+1) for _ in range(m)); q=run(n,s,w)
        if q is None or n in q:continue
        B=m-s; q0=run(n,s,w[:B]); assert q0 is not None
        # old retained queue is oldest to youngest; early missing oldest slots pad it
        tau=(s-len(q0)+q0.index(n)+1) if n in q0 else 0
        trials+=1
        for j in range(B+tau,m):
            v=w[:j]+(n,)+w[j+1:]
            out=run(n,s,v)
            assert out is not None and n in out and v[-s:].count(n)==1
            changes+=1
    print('successful final-vacant samples:',trials,'forced-slot checks:',changes)


def exact_small():
    ncases=0
    for s,n in [(1,6),(1,9),(2,11),(2,15),(3,17),(3,20)]:
        alpha=F(s,n);A,R,*_=ROWS[0];C=1/(1-A*R)
        lo=alpha/(1+alpha)*(1-C*C*(1+R)*F(s+1,2*n))
        dist=Counter({():1})
        for m in range(1,3*s+5):
            nd=Counter()
            for q,v in dist.items():
                for a in range(1,n+1):
                    q1=step(q,n,s,a)
                    if q1 is not None:nd[q1]+=v
            dist=nd
            if m>=s:
                total=sum(dist.values());occupied=sum(v for q,v in dist.items() if n in q)
                assert F(occupied,total)>=lo
                ncases+=1
    print('exact occupied-bound DP cases:',ncases)

if __name__=='__main__':
    scalar_checks();injection_checks();exact_small()
