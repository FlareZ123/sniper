#!/usr/bin/env python3
"""Exact higher omega-moment pole regression (standard library only).

Constructs actual monoids from the sharp word-length Apéry family; computes
intercepts independently by shortest paths on allowed atoms. Tests pole
orders by integer cyclotomic division of the *moment numerator*, not by
floating point Fourier evaluation. The analytic proof is separate.
"""
from collections import deque
from functools import lru_cache
from itertools import product
import argparse
import heapq
import math
import random


def divisors(n):
    return [d for d in range(1, n+1) if n%d == 0]


def blocks(n):
    out = []
    p = 2
    while p*p <= n:
        q = 1
        while n%p == 0:
            q *= p
            n //= p
        if q > 1:
            out.append((p, q))
        p += 1
    if n > 1:
        out.append((n, n))
    return out


def phi(n):
    v = n
    for p, _ in blocks(n):
        v -= v//p
    return v


def mu(n):
    b = blocks(n)
    return 0 if any(p != q for p, q in b) else (-1)**len(b)


def ramanujan(q, r):
    return sum(d*mu(q//d) for d in divisors(math.gcd(q, r)))


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def divmod_monic(p, q):
    p, q = trim(p), trim(q)
    assert q and q[-1] == 1
    if len(p)<len(q):
        return [], p
    ans = [0]*(len(p)-len(q)+1)
    for i in range(len(ans)-1, -1, -1):
        a = p[i+len(q)-1]
        ans[i] = a
        if a:
            for j,b in enumerate(q):
                p[i+j] -= a*b
    return trim(ans), trim(p)


@lru_cache(None)
def cyclo(n):
    p = [-1]+[0]*(n-1)+[1]
    for d in divisors(n):
        if d == n:
            break
        p, rem = divmod_monic(p, cyclo(d))
        assert not rem
    return tuple(p)


def val(p, q, cap):
    """Cyclotomic multiplicity capped at cap, also for zero polynomial."""
    for j in range(cap):
        p, rem = divmod_monic(p, cyclo(q))
        if rem:
            return j
    return cap


def apery(m, atoms):
    inf = None
    a = [inf]*m
    a[0] = 0
    heap = [(0, 0)]
    while heap:
        d,r = heapq.heappop(heap)
        if a[r] != d:
            continue
        for b in atoms:
            s = (r+b)%m
            nd = d+b
            if a[s] is None or nd<a[s]:
                a[s] = nd
                heapq.heappush(heap,(nd,s))
    return a


def minimal_atoms(m,w):
    # Every non-m atom is an Apéry representative; strict decomposition test.
    return [m]+[w[r] for r in range(1,m) if not any(w[s]+w[(r-s)%m]==w[r]
                                                      for s in range(1,m) if s!=r)]


def intercepts(m, atoms, w=None):
    """Independently find maximal m-ray intercepts via positive-cost Dijkstra."""
    w = apery(m,atoms) if w is None else w
    assert all(v is not None for v in w)
    C = [None]*m
    for y in w:
        allowed = [b for b in atoms if b>m and y-b<w[(y-b)%m]]
        # Shortest walks by total loss; weights positive, hence simple minima.
        loss = [None]*m
        loss[0] = 0
        heap = [(0,0)]
        while heap:
            d,r = heapq.heappop(heap)
            if loss[r]!=d:
                continue
            for b in allowed:
                s=(r+b)%m
                nd=d+b-m
                if loss[s] is None or nd<loss[s]:
                    loss[s]=nd
                    heapq.heappush(heap,(nd,s))
        for s,d in enumerate(loss):
            if d is not None:
                r=(s-y)%m
                v=y-d
                if C[r] is None or v>C[r]:
                    C[r]=v
    assert all(c is not None and c>=0 and (c+r)%m==0 for r,c in enumerate(C))
    return C


def first_index(C,q):
    """First nonzero Fourier power by integer cyclotomic remainder."""
    m=len(C)
    for j in range(1,m):
        p=[0]*q
        for r,c in enumerate(C):
            p[r%q]+=c**j
        if divmod_monic(p,cyclo(q))[1]:
            return j
    raise AssertionError(('Vandermonde failure',C,q))


def word_dist(m,spectrum):
    A=[x for x in range(1,m) if m//math.gcd(m,x) in spectrum]
    dist=[None]*m
    dist[0]=0
    Q=deque([0])
    while Q:
        x=Q.popleft()
        for y in A:
            z=(x+y)%m
            if dist[z] is None:
                dist[z]=dist[x]+1
                Q.append(z)
    assert all(d is not None for d in dist)
    return dist


def prime_power(q):
    return len(blocks(q))==1


def make_table(m,U):
    B=blocks(m)
    if m==1:
        return [0]
    u=[0]*m
    occ=[0]*m
    for p,Q in B:
        b=(m//Q)*(Q+1)
        inv=pow(b,-1,Q)
        for r in range(m):
            u[r]+=b*((r*inv)%Q)
            occ[r]+=int(r%Q!=0)
    M=1+2*sum(phi(q) for q in U)
    V=[M*occ[r]+sum(phi(q)-ramanujan(q,r) for q in U) for r in range(m)]
    K=1+2*len(B)*max(u)
    w=[u[r]+m*K*V[r] for r in range(m)]
    assert w[0]==0 and all(w[r]>m and w[r]%m==r for r in range(1,m))
    assert all(w[(a+b)%m]<=w[a]+w[b] for a in range(m) for b in range(m))
    return [(m+1)*v for v in w]


def moment_numerator(C,k):
    """Exact coefficient of (1-t^m)^(k+1) times the all-n>=0 tail model.
    This is finite difference convolution, independent of Fourier formula.
    """
    m=len(C)
    p=[0]*(m*(k+1))
    for r,c in enumerate(C):
        h=(r+c)//m
        for l in range(k+1):
            p[r+m*l]=sum((-1)**i*math.comb(k+1,i)*(h+l-i)**k for i in range(l+1))
        # Verify the next value cancels (all higher ones by polynomial degree).
        assert sum((-1)**i*math.comb(k+1,i)*(h+k+1-i)**k for i in range(k+2))==0
    return p


def check_profile(C,expected=None,maxmoment=4):
    m=len(C)
    S={q:first_index(C,q) for q in divisors(m) if q>1}
    support={q for q,s in S.items() if s==1}
    d=word_dist(m,support)
    for q,s in S.items():
        J=len(blocks(q))
        bound=(m//q)*2**(J-1)
        assert d[m//q]<=s<=bound,(m,q,s,d[m//q],bound)
        if J==1:
            assert s==1
        if expected is not None:
            assert s==expected[m//q],(m,q,s,expected[m//q])
    tests=0
    for k in range(1,maxmoment+1):
        P=moment_numerator(C,k)
        assert val(P,1,k+1)==0
        for q,s in S.items():
            actual=k+1-val(P,q,k+1)
            assert actual==max(0,k+1-s),(m,q,k,s,actual)
            tests+=1
    return S,tests


def merged_block_monoid(m,groups):
    return [m]+[(m//Q)*(Q+1) for Q in groups]


def literal_omega(m,atoms,lo,hi):
    """Unpruned exact allowed-support DP over the full finite excess union."""
    ap={b:apery(b,atoms) for b in atoms}
    Y=sorted(set(v for a in ap.values() for v in a))
    groups={}
    for y in Y:
        allowed=tuple(b for b in atoms if y in ap[b])
        groups.setdefault(allowed,[]).append(y)
    result=[0]*(hi-lo+1)
    for allowed,ys in groups.items():
        mx=hi+max(ys)
        if mx<0:
            continue
        dp=[-1]*(mx+1)
        dp[0]=0
        for n in range(1,mx+1):
            for b in allowed:
                if n>=b and dp[n-b]>=0:
                    dp[n]=max(dp[n],dp[n-b]+1)
        for y in ys:
            for n in range(max(lo,-y),hi+1):
                result[n-lo]=max(result[n-lo],dp[n+y])
    return result


def check_literal(m,atoms,C,maxmoment=3):
    w=apery(m,atoms)
    F=max(w)-m
    B=max(atoms)
    T=max(F+1,(m-1)*B,m*(F+B),0)
    lo=min(0,-F)
    hi=T+(maxmoment+2)*m
    omega=literal_omega(m,atoms,lo,hi)
    assert all(omega[n-lo]==(n+C[n%m])//m for n in range(T,hi+1))
    s={q:first_index(C,q) for q in divisors(m) if q>1}
    tests=0
    for ordinary in [False,True]:
        def f(n,k):
            if n<lo or n>hi or (ordinary and (n<0 or n<w[n%m])):
                return 0
            return omega[n-lo]**k
        for k in range(1,maxmoment+1):
            P=[sum((-1)**j*math.comb(k+1,j)*f(n-j*m,k) for j in range(k+2))
               for n in range(lo,hi+1)]
            assert all(a==0 for a in P[-m:])
            assert val(P,1,k+1)==0
            for q,v in s.items():
                assert k+1-val(P,q,k+1)==max(0,k+1-v)
                tests+=1
    return tests


def run():
    rng=random.Random(44)
    patterns=poles=profiles=literal=0
    # Every mixed-factor pattern through m=60, plus seeded larger patterns.
    for m in range(2,61):
        U=[q for q in divisors(m) if q>1 and not prime_power(q)]
        for flags in product([False,True],repeat=len(U)):
            chosen={q for q,b in zip(U,flags) if b}
            w=make_table(m,chosen)
            A=minimal_atoms(m,w)
            assert apery(m,A)==w
            C=intercepts(m,A)
            assert C==[w[-r%m] for r in range(m)]
            expected=word_dist(m,chosen|{q for q in divisors(m) if q>1 and prime_power(q)})
            _,n=check_profile(C,expected,maxmoment=max(3,len(blocks(m))))
            patterns+=1;poles+=n
    for m in [66,70,72,84,90,105,120,126,150,180,210]:
        U=[q for q in divisors(m) if q>1 and not prime_power(q)]
        for _ in range(3):
            chosen={q for q in U if rng.randrange(2)}
            w=make_table(m,chosen); A=minimal_atoms(m,w)
            assert apery(m,A)==w
            C=intercepts(m,A)
            assert C==[w[-r%m] for r in range(m)]
            expected=word_dist(m,chosen|{q for q in divisors(m) if q>1 and prime_power(q)})
            _,n=check_profile(C,expected,maxmoment=max(3,len(blocks(m))))
            patterns+=1;poles+=n
    # Independent CRT prime-block families give sharp support-size delays.
    for m in [6,12,30,42,60,105,210]:
        B=[q for p,q in blocks(m)]
        partitions=[B,[m],[math.prod(B[:2]),*B[2:]]]
        for g in partitions:
            A=merged_block_monoid(m,g)
            C=intercepts(m,A)
            S,n=check_profile(C,maxmoment=len(B)+1);poles+=n;profiles+=1
            for q,s in S.items():
                assert s==sum(math.gcd(q,b)>1 for b in g)
    # Random actual monoids, not assumed to be scaled Apéry realizations.
    for _ in range(180):
        m=rng.randrange(2,41)
        G=sorted({m,*[rng.randrange(m+1,5*m) for _ in range(rng.randrange(2,8))]})
        if math.gcd(*G)!=1:
            continue
        A=minimal_atoms(m,apery(m,G))
        C=intercepts(m,A)
        _,n=check_profile(C,maxmoment=4);poles+=n;profiles+=1
        if m<=10 and literal<25:
            poles+=check_literal(m,A,C);literal+=1
    print('PASS',patterns,'constructed sharp spectra;',profiles,'other profiles;',literal,
          'literal ordinary/extended series; ',poles,'exact nontrivial pole-order comparisons')


if __name__=='__main__':
    run()
