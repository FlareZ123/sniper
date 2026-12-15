#!/usr/bin/env python3
"""Independent exact checks for Agent82's circle structure manuscript.

Tests arithmetic vertices, quotient lattice diagrams, and exact rational
circle grids. These finite checks support, not replace, the written proof.
"""
from fractions import Fraction as F
from heapq import heappush, heappop
from itertools import product
from math import gcd
from random import Random


def arm_check():
    ntest = 0
    for K in range(13):
        # a in (1/(K+1),1/K]; K=0 separately.
        aa = [F(3, 2), F(2), F(5)] if K == 0 else [
            F(1, K), F(2, 2*K+1), F(3, 3*K+2),
            F(7, 7*K+6), F(11, 11*K+1)
        ]
        for a in aa:
            assert int(1/a) == K
            U = [1-i*a for i in range(K+1)]
            def f(i, L):
                return L*(F(2,3)-i*a-L/2)
            full = sum(f(i,u) for i,u in enumerate(U))
            assert full == F(K+1,12)*(2-4*K*a+K*(2*K+1)*a*a)
            assert full >= F(K+1,6*(2*K+1)) > F(1,12)
            for p in range(K+1):
                for m in range(1,K+2-p):
                    L = U[p+m-1]
                    diff = sum(f(i,L)-f(i,U[i]) for i in range(p,p+m))
                    assert diff == F(m*(m-1),12)*a*(2-(2*m-1)*a)
            # Every possible positive prefix and maximal-block composition.
            for length in range(1,K+2):
                if U[length-1] <= 0:
                    continue
                for mask in range(1 << (length-1)):
                    ends = [i for i in range(length-1) if mask >> i & 1] + [length-1]
                    ll = [F(0)]*(K+1)
                    start = 0
                    for end in ends:
                        ll[start:end+1] = [U[end]]*(end-start+1)
                        start = end+1
                    assert sum(f(i,l) for i,l in enumerate(ll)) > f(0,ll[0])/2, (a,ll)
                    ntest += 1
    print("arm positive vertices checked:", ntest, flush=True)


def quotient(q, r, s, x, y):
    # Lex order of (cost,i,j) is additive and well-founded here.
    ds = [None]*q
    pq = [(0,0,0,0)]
    while pq:
        cost,i,j,Q = heappop(pq)
        if ds[Q] is not None:
            continue
        ds[Q] = (cost,i,j)
        heappush(pq,(cost+x,i+1,j,(Q+r)%q))
        heappush(pq,(cost+y,i,j+1,(Q+s)%q))
    pairs = {(i,j) for _,i,j in ds}
    a = next(i for i in range(1,q+1) if (i,0) not in pairs)
    d = next(j for j in range(1,q+1) if (0,j) not in pairs)
    _,zz,b = ds[(a*r)%q]
    _,c,ww = ds[(d*s)%q]
    assert zz == ww == 0 and a>c>=0 and d>b>=0
    L = {(i,j) for i in range(a) for j in range(d) if i<a-c or j<d-b}
    assert pairs == L and q == a*d-b*c
    assert a*x-b*y >= 0 and d*y-c*x >= 0
    return ds,a,b,c,d


def quotient_check():
    cases = words = 0
    for q in range(1,14):
        for r,s in product(range(q), repeat=2):
            if gcd(gcd(r,s),q)!=1:
                continue
            for x,y in [(1,1),(1,2),(2,1),(2,3),(3,2),(5,1),(1,5)]:
                ds,a,b,c,d = quotient(q,r,s,x,y)
                for I,J in product(range(q+2), repeat=2):
                    _,i,j = ds[(I*r+J*s)%q]
                    kn = d*(I-i)+c*(J-j)
                    ln = b*(I-i)+a*(J-j)
                    assert kn%q == ln%q == 0 and kn>=0 and ln>=0
                    k,l = kn//q,ln//q
                    assert (I,J)==(i+a*k-c*l,j-b*k+d*l)
                    if k>=l:
                        assert b*(k-l)<=j+(d-b)*l
                    else:
                        assert c*(l-k)<=i+(a-c)*k
                    words+=1
                cases+=1
    print("quotient diagrams:",cases,"alternative words:",words, flush=True)


def grid(N,q,r,s,u,v,x,y):
    # Standard heap Dijkstra, independent of the C++ integer bucket search.
    nn=N*q
    dist=[None]*nn
    pq=[(0,0,0)]
    while pq:
        w,Q,z=heappop(pq)
        t=Q*N+z
        if dist[t] is not None:
            continue
        dist[t]=w
        heappush(pq,(w+1,Q,(z+1)%N))
        heappush(pq,(w+x,(Q+r)%q,(z+u)%N))
        heappush(pq,(w+y,(Q+s)%q,(z+v)%N))
    assert all(w is not None for w in dist)
    return dist


def envelope(N,q,r,s,u,v,x,y):
    ds,a,b,c,d = quotient(q,r,s,x,y)
    A=a*x-b*y
    B=d*y-c*x
    U=(a*u-b*v)%N
    W=(d*v-c*u)%N
    # Need only extra cost <= N-1; zero gap still bounded by feasibility.
    result=[]
    for Q,(cost,i,j) in enumerate(ds):
        Fvals=list(range(N))
        Gvals=list(range(N))
        for k in range(N//(A+B)+1):
            rem=N-k*(A+B)
            hmax=rem//B if B else (i+(a-c)*k)//c
            if c:
                hmax=min(hmax,(i+(a-c)*k)//c)
            for h in range(hmax+1):
                for t in range(N):
                    Fvals[t]=min(Fvals[t],k*(A+B)+h*B+(t-k*(U+W)-h*W)%N)
            hmax=rem//A if A else (j+(d-b)*k)//b
            if b:
                hmax=min(hmax,(j+(d-b)*k)//b)
            for h in range(hmax+1):
                for t in range(N):
                    Gvals[t]=min(Gvals[t],k*(A+B)+h*A+(t-k*(U+W)-h*U)%N)
        for z in range(N):
            t=(z-i*u-j*v)%N
            result.append(cost+min(Fvals[t],Gvals[t]))
    return result


def pure_sum_exists(N,q,r,s,u,v,x,y):
    for k in range((x+y)//x+1):
        if k*r%q==(r+s)%q and k*x+(u+v-k*u)%N<=x+y:
            return True
    for k in range((x+y)//y+1):
        if k*s%q==(r+s)%q and k*y+(u+v-k*v)%N<=x+y:
            return True
    return False


def grid_check():
    rng=Random(82)
    cases=descents=exclusions=0
    for _ in range(2500):
        N=rng.randrange(1,18)
        q=rng.randrange(1,15)
        r,s=rng.randrange(q),rng.randrange(q)
        if gcd(gcd(r,s),q)!=1:
            continue
        u,v=rng.randrange(N),rng.randrange(N)
        x,y=rng.randrange(1,16),rng.randrange(1,16)
        dist=grid(N,q,r,s,u,v,x,y)
        assert dist==envelope(N,q,r,s,u,v,x,y), (N,q,r,s,u,v,x,y)
        D=max(dist)+1
        V=N*q
        mean=F(sum(dist),V)+F(1,2)
        if D<=x+y or pure_sum_exists(N,q,r,s,u,v,x,y):
            assert 3*mean<2*D,(N,q,r,s,u,v,x,y,mean,D)
            exclusions+=1
        for R,S,U,W,X,Y in [(r,s,u,v,x,y),(s,r,v,u,y,x)]:
            h=gcd(q,R)
            if h<=1:
                continue
            dd=grid(N,q//h,R//h,S%(q//h),U,h*W%N,X,h*Y)
            assert D==max(dd)+1+(h-1)*Y
            assert mean==F(sum(dd),len(dd))+F(1,2)+F((h-1)*Y,2)
            descents+=1
        cases+=1
    print("circle envelope cases:",cases,"descent identities:",descents,
          "strict mixed-free checks:",exclusions, flush=True)


if __name__=="__main__":
    arm_check()
    quotient_check()
    grid_check()
    print("All exact structural checks passed.",flush=True)
