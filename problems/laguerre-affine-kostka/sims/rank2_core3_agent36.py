#!/usr/bin/env python3
"""Exact diagnostics for the second-arm-one recurrence (Agent36).

No finite bound is used in the proof. Tests reconstruct symmetric functions in
 the elementary-product basis, apply fresh coefficient operators directly,
 and compare every recurrence coefficient with its formal-series RHS.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from math import comb
import random


def add(*ps):
    z=defaultdict(int)
    for p in ps:
        for k,c in p.items(): z[k]+=c
    return {k:c for k,c in z.items() if c}


def scale(p,c): return {k:v*c for k,v in p.items() if v*c}


def e(*a):
    if min(a,default=0)<0: return {}
    return {tuple(sorted((i for i in a if i),reverse=True)):1}


def mul(*ps):
    z={():1}
    for p in ps:
        d=defaultdict(int)
        for a,x in z.items():
            for b,y in p.items(): d[tuple(sorted(a+b,reverse=True))]+=x*y
        z={k:v for k,v in d.items() if v}
    return z


@lru_cache(None)
def h(n):
    if not n:return e()
    return add(*(scale(mul(e(j),h(n-j)),(-1)**(j-1)) for j in range(1,n+1)))


@lru_cache(None)
def power(n):
    return add(*(scale(mul(e(j),h(n-j)),j*(-1)**(j-1)) for j in range(1,n+1))) if n else {}


@lru_cache(None)
def hook(p,n):
    return add(*(scale(mul(e(p+j),h(n-j)),(-1)**j) for j in range(n+1)))


def plus(*fs): return lambda n:add(*(f(n) for f in fs))
def sc(f,c): return lambda n:scale(f(n),c)
def times(*fs):
    if not fs:return lambda n:e() if n==0 else {}
    if len(fs)==1:return fs[0]
    f,g=fs[0],times(*fs[1:])
    return lru_cache(None)(lambda n:add(*(mul(f(i),g(n-i)) for i in range(n+1))))
def const(p):return lambda n:p if n==0 else {}
def degree(f,r=0):return lambda n:scale(f(n),n+r)
def A(f):return plus(times(power,f),sc(degree(f),-1))
def B(p):return const(e(p))
def K(p):return lambda n:hook(p,n)
def M(p):return A(K(p))
def W():return plus(A(power),power)
def X(p):return plus(times(B(1),M(p)),sc(times(power,B(p+1)),-1))
def V(p):return plus(M(p),K(p),sc(times(plus(const(e()),power),B(p)),-1))
def G(p):return plus(sc(X(p),p),sc(A(X(p)),-1),sc(times(B(p+1),W()),-1))
def delta(p,q):return const(add(e(p,q+1),scale(e(p+1,q),-1)))
def J(p,q):return plus(times(B(q),K(p)),sc(times(B(p),K(q)),-1))
def U(p,q):return plus(times(B(1),J(p,q)),sc(times(power,delta(p,q)),-1))
def Q(p,q):return plus(times(B(p),X(q)),sc(times(B(p+1),V(q)),-1))
def DX(p,q):return plus(sc(times(B(p),X(q)),p),sc(times(B(q),X(p)),-q))
def Y(p,q):return plus(sc(U(p,q),q),sc(Q(p,q),p-q))
def Y1(p,q):return plus(sc(U(p,q),p*q),DX(p,q))
def JJ(p,q):return plus(times(const(hook(q,1)),K(p)),sc(times(const(hook(p,1)),K(q)),-1),delta(p,q))


@lru_cache(None)
def mark(k,r):
    a=[1]+[0]*r
    for x in k:
        for j in range(r,0,-1):a[j]+=x*a[j-1]
    return a[r]


def L(poly,r):return {k:v*mark(k,r) for k,v in poly.items() if mark(k,r)}

# t-series operations, coefficients are u-series in the elementary basis.
def tconst(f):return lambda r:f if r==0 else const({})
def tadd(*fs):return lambda r:plus(*(f(r) for f in fs))
def tsc(f,c):return lambda r:sc(f(r),c)
def tshift(f,k):return lambda r:f(r-k) if r>=k else const({})
def tmul(*fs):
    if not fs:return tconst(const(e()))
    if len(fs)==1:return fs[0]
    f,g=fs[0],tmul(*fs[1:])
    return lru_cache(None)(lambda r:plus(*(times(f(i),g(r-i)) for i in range(r+1))))
def fp(p):return tadd(tconst(const(e())),tshift(tconst(const(e())),1) if p==1 else tsc(tshift(tconst(const(e())),1),p))
def R(r):return times(*([power]*r))
def T(f,p):return tadd(tconst(f),tshift(tmul(R,tconst(degree(f,p))),1))
def changed(f):return lambda r:lambda n:L(f(n),r)


def recurrence_pairs(p,q):
    d=p-q; P=tconst(power); w=tconst(W()); Bp=tconst(B(p)); Bq=tconst(B(q)); E=tconst(B(p+1)); C=tconst(B(q)); D0=tconst(delta(p,q)); xq=tconst(X(q)); xp=tconst(X(p)); z=tconst(const(e())); tt=tshift(z,1)
    t2R=lambda f:tshift(tmul(R,f),2)
    # W, X, V and G identities checked once for both row degrees.
    for r in (p,q):
        yield f'X{r}',X(r),tadd(tmul(fp(1),T(X(r),r)),tsc(t2R(tmul(tconst(B(r+1)),w)),r))
        yield f'V{r}',V(r),tadd(T(V(r),r),tsc(t2R(tmul(tconst(B(r)),w)),r))
        yield f'G{r}',G(r),tadd(tmul(fp(1),T(G(r),r)),tsc(t2R(tmul(tconst(B(r+1)),w)),r*(r+1)))
    yield 'W',W(),T(W(),0)
    Lcoef=tadd(tsc(z,p),tsc(tt,p+p*q-q))
    yield 'J',J(p,q),tadd(tmul(fp(q),T(J(p,q),p)),tsc(t2R(tmul(Bp,tconst(M(q)))),d))
    yield 'U',U(p,q),tadd(tmul(fp(1),fp(q),T(U(p,q),p)),t2R(tadd(tsc(tmul(fp(1),Bp,xq),d),tmul(D0,Lcoef,w),tsc(tmul(tt,E,C,w),d))))
    yield 'Q',Q(p,q),tadd(tmul(fp(p+1),T(Q(p,q),q)),tsc(tshift(T(times(B(p),X(q)),q),2),p),tsc(t2R(tmul(tadd(tmul(fp(p),D0),tsc(tmul(tt,E,C),-1)),w)),q))
    yield 'Y1',Y1(p,q),tadd(tmul(fp(1),fp(q),T(Y1(p,q),p)),t2R(tadd(tsc(tmul(fp(1),Bp,tconst(plus(sc(X(q),q),sc(A(X(q)),-1)))),p*d),tsc(tmul(w,tadd(tmul(tadd(Lcoef,fp(p)),D0),tsc(tmul(tt,E,C),2*d))),p*q))))
    yield 'JJ',JJ(p,q),tadd(tmul(fp(q+1),T(JJ(p,q),p)),t2R(tadd(tconst(Y(p,q)),tshift(tconst(Y1(p,q)),1))))


@lru_cache(None)
def parts(n,m=None):
    if n==0:return ((),)
    if m is None:m=n
    return tuple((i,)+p for i in range(min(n,m),0,-1) for p in parts(n-i,i))


@lru_cache(None)
def coeff(k,mu):
    if sum(k)!=sum(mu):return 0
    if not mu:return int(not k)
    a,*tail=mu
    if a>len(k):return 0
    ans=0
    for S in combinations(range(len(k)),a):
        v=list(k)
        for i in S:v[i]-=1
        ans+=coeff(tuple(sorted((x for x in v if x),reverse=True)),tuple(tail))
    return ans


def mono(poly,mu,profile=()):
    for r in profile:poly=L(poly,r)
    return sum(v*coeff(k,mu) for k,v in poly.items())


def run():
    identities=0
    for p in range(2,7):
        for q in range(1,p):
            for name,f,rhs in recurrence_pairs(p,q):
                for n in range(6):
                    for r in range(6):
                        assert L(f(n),r)==rhs(r)(n),(p,q,n,r,name,L(f(n),r),rhs(r)(n))
                        identities+=1
    print('Exact recurrence coefficients:',identities)
    tests=0
    for p in range(2,7):
        for q in range(1,p):
            for n in range(1,9):
                for f,deg in [(X(q),n+q+1),(V(q),n+q),(G(q),n+q+1),(U(p,q),n+p+q+1),(Q(p,q),n+p+q+1),(DX(p,q),n+p+q+1),(Y1(p,q),n+p+q+1),(JJ(p,q),n+p+q+1)]:
                    if deg>16:continue
                    pol=f(n)
                    for mu in parts(deg):
                        assert mono(pol,mu)>=0,(p,q,n,mu,pol)
                        tests+=1
    print('Base monomial coefficient checks:',tests)
    rng=random.Random(361205)
    tests=0
    for _ in range(1500):
        p=rng.randrange(2,8);q=rng.randrange(1,p);n=rng.randrange(2,9);N=n+p+q+1
        if N>20:continue
        mu=rng.choice(parts(N));profile=tuple(rng.randrange(2,7) for _ in range(rng.randrange(1,7)))
        for f in (U(p,q),Q(p,q),Y(p,q),Y1(p,q),JJ(p,q)):
            assert mono(f(n),mu,profile)>=0,(p,q,n,mu,profile)
            tests+=1
    print('Selected composed coefficient checks:',tests)
    print('PASS')


if __name__=='__main__':run()
