"""Exact diagnostics for primitive-axis restriction and order-three losses.

The theorem is analytic; these tests check literal character fibers, exact
cyclotomic support of feasible origin-row pairs and rank budget arithmetic.
No external package or floating-point arithmetic is used.
"""
from functools import lru_cache
from math import gcd,isqrt
from random import Random
from itertools import product

@lru_cache(None)
def divisors(n):
    return tuple(sorted({d for j in range(1,isqrt(n)+1) if n%j==0 for d in (j,n//j)}))

def phi(n):
    return sum(gcd(i,n)==1 for i in range(n))

def divmod_monic(a,b):
    a=list(a); d=len(b)-1
    assert b[-1]==1
    q=[0]*max(0,len(a)-d)
    for i in range(len(a)-1,d-1,-1):
        c=a[i]; q[i-d]=c
        if c:
            for j in range(d+1): a[i-d+j]-=c*b[j]
    return q,a[:d]

@lru_cache(None)
def cyclo(n):
    a=[-1]+[0]*(n-1)+[1]
    for d in divisors(n)[:-1]:
        a,r=divmod_monic(a,cyclo(d)); assert not any(r)
    return tuple(a)

def active_orders(u):
    n=len(u); active=set()
    for d in divisors(n):
        a=[0]*d
        for y,v in enumerate(u): a[y%d]+=v
        _,r=divmod_monic(a,cyclo(d))
        if any(r): active.add(d)
    return active

def order(j,n): return n//gcd(j,n)

def test_fibers():
    count=0
    for n in range(9,2401,6):
        k=n//3
        for t in range(k):
            d=order(t,k)
            orders=[order(t+j*k,n) for j in range(3)]
            if d%3==0: assert orders==[3*d]*3
            else: assert sorted(orders)==[d,3*d,3*d]
            count+=1
    return count

def test_rows():
    rng=Random(2103); count=0; fibers=0; degenerate=0
    for n in (9,15,21,27,33,45,63,75,81,105,135,189,225,315,405):
        k=n//3
        for g1 in range(-4,3):
            g2=-2-g1; g=[2,g1,g2]
            for signs in (product((-1,1),repeat=(n-1)//2) if n==9 else
                          ([rng.choice((-1,1)) for _ in range((n-1)//2)] for _ in range(20))):
                # Integers are scaled by four, so f(0,0)=4, f(P/2,0)=0.
                u=[0]*n; u[0]=2
                for y,s in zip(range(1,(n+1)//2),signs):
                    u[y]=s*g[y%3]; u[-y]=-s*g[(-y)%3]
                # If one g coset is zero, its u row is forced zero but the
                # opposite coset can have arbitrary values. Exercise this too.
                if g1==0 or g2==0:
                    j=2 if g1==0 else 1
                    for y in range(j,n,3): u[y]=rng.randrange(-5,6)
                    degenerate+=1
                for y in range(n):
                    h=g[y%3]; hh=g[(-y)%3]
                    assert (u[y]+h)*(u[-y]+hh)==(16 if y==0 else 0)
                    assert (u[y]-h)*(u[-y]-hh)==0
                A=active_orders(u)
                for t in range(k):
                    lifts=[order(t+j*k,n) for j in range(3)]
                    assert sum(d in A for d in lifts)>=2, (n,g,t,lifts,A)
                    fibers+=1
                count+=1
    return count,fibers,degenerate

def test_budgets():
    count=0
    for p in (2,3,5,7,11,13,17,19):
        for a in range(1,8):
            P=p**a; t=P-P//p
            for m in range(3,1200,2):
                if gcd(P,m)>1 or P<m-1: continue
                for e in divisors(m)[1:]:
                    w=phi(e)
                    if w>=4: assert t*w>=P+m-1
                    elif w==2: assert e==3
                if m%3==0 and m>=9:
                    k=m//3
                    if p==2:
                        assert P+k-1+t+k>=P+m-1
                        assert P+k-1+2*t>=P+m-1
                    else:
                        assert P+k-1+t>=P+m-1
                count+=1
    return count

if __name__=='__main__':
    print('literal character fibers:',test_fibers())
    print('feasible origin-row pairs, exact support fibers, degenerate pairs:',test_rows())
    print('dominant rank budget profiles:',test_budgets())
    print('PASS')
