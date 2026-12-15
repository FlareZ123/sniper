"""Exact rational two-jump circle metrics and aligned-family sharp bound.

All arithmetic is exact. The circle has circumference 1 (or z*q in the
aligned formulas). This is a finite evaluator, not a proof of the unrestricted
circle inequality.
"""
from fractions import Fraction as F
from heapq import heappush, heappop
from math import gcd
from random import Random


def circle_metric(q,r,s,u,v,x,y):
    """Return (mean, supremum, deficit) for q circles, uniform Haar measure."""
    u,v,x,y=map(F,(u,v,x,y))
    if q<1 or gcd(q,gcd(r,s))!=1 or min(x,y)<=0:
        raise ValueError('invalid component generators or nonpositive costs')
    r,s=r%q,s%q
    quotient=[None]*q; quotient[0]=F(0); heap=[(F(0),0)]
    while heap:
        cost,a=heappop(heap)
        if quotient[a]!=cost: continue
        for jump,weight in ((r,x),(s,y)):
            b=(a+jump)%q; new=cost+weight
            if quotient[b] is None or new<quotient[b]:
                quotient[b]=new;heappush(heap,(new,b))
    ub=max(quotient)+1
    starts=[{} for _ in range(q)]
    for i in range(int(ub//x)+1):
        for j in range(int((ub-i*x)//y)+1):
            c=i*x+j*y; Q=(i*r+j*s)%q
            if c>quotient[Q]+1: continue
            p=(i*u+j*v)%1
            if p not in starts[Q] or c<starts[Q][p]: starts[Q][p]=c
    total=D=F(0)
    for points in starts:
        b=min(c+1-p for p,c in points.items()); a=F(0)
        for p,c in sorted(points.items()):
            if p>a:
                total+=(p-a)*(b+(p+a)/2); D=max(D,b+p)
            b=min(b,c-p); a=p
        if a<1:
            total+=(1-a)*(b+(1+a)/2);D=max(D,b+1)
    mean=total/q
    return mean,D,1-mean/D


def aligned_metric(q,x,y,z):
    """Circle circumference q*z; phases 0,z; common component jump 1.

    This independent grid formula uses the two-dimensional finite quotient.
    """
    x,y,z=map(F,(x,y,z))
    if q<1 or min(x,y,z)<=0:raise ValueError('nonpositive parameter')
    if y>=x+z:
        mean=(q-1)*(x+z)/2+z/2;D=(q-1)*(x+z)+z
    else:
        f=[min(d*(x-y),(q-d)*z) for d in range(1,q)]
        g=[min(d*(z-y),(q-d)*x) for d in range(1,q)]
        U=max([F(0)]+f+g)
        D=(q-1)*y+U+z
        M=F((q-1)*(4*q+1),6*q)
        mean=M*y+sum((q-d)*(a+b) for d,(a,b) in enumerate(zip(f,g),1))/q**2+z/2
    return mean,D,1-mean/D


def triangle_sum(q,a,b):
    return sum((q-d)*min(d*a,(q-d)*b) for d in range(1,q))/F(q*q)


def triangle_identity(q,p):
    k=int(q*p);t=q*p-k
    return q*p*(1-p)*(2-p)/6+t*(1-t)*(3*p*q-3*q-2*t+1)/(6*q*q)


def main():
    rng=Random(991204)
    count=0
    for q in range(1,9):
        for _ in range(32):
            x,y,z=(F(rng.randint(1,25),rng.randint(2,8)) for _ in range(3))
            a=aligned_metric(q,x,y,z)
            b=circle_metric(q,1,1,0,F(1,q),x/(q*z),y/(q*z))
            assert (a[0]/(q*z),a[1]/(q*z),a[2])==b,(q,x,y,z,a,b)
            count+=1
    identities=0
    for q in range(2,81):
        for n in range(25):
            p=F(n,24)
            assert triangle_sum(q,1-p,p)==triangle_identity(q,p)
            assert triangle_identity(q,p)<=q*p*(1-p)*(2-p)/6
            identities+=1
    cases=0
    for q in range(2,61):
        optimum=F(1,3)+F(1,6*q*q)
        assert aligned_metric(q,1,1,1)[2]==optimum
        for _ in range(75):
            x,y,z=(F(rng.randint(1,40),rng.randint(1,12)) for _ in range(3))
            assert aligned_metric(q,x,y,z)[2]>=optimum
            cases+=1
    print(f'{count} cross-evaluator checks; {identities} exact triangular identities; {cases} aligned weight checks; all passed')

if __name__=='__main__': main()
