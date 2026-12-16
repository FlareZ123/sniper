#!/usr/bin/env python3
"""Exact diagnostics for weighted birth rows and the refined reverse-profile law.

All tests use standard-library integer/Fraction arithmetic.  They are diagnostics,
not a replacement for the analytic proof in quantitative-growth-agent51.md.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb, factorial, prod
import argparse


def parameters(d):
    P = [F(i*i, (d+1)**2) for i in range(1, d+2)]
    v = [P[i]/P[i+1] for i in range(d)]
    u = [1/x for x in v]
    theta = [F(i, 2*(d+1)) for i in range(1, d+1)]
    a0 = [P[i]*(1-v[i]) for i in range(d)] + [F(1)]
    lam = 1/sum(a0)
    a = [lam*x for x in a0]
    E = P[0] + sum((P[i+1]-P[i])**2/P[i+1] for i in range(d))
    assert sum(a) == 1 and lam == 1/(2-E) and E <= F(4,d+1)
    assert prod(u) == (d+1)**2
    return P, v, u, theta, a, lam


def rows(d):
    P,v,u,t,a,lam = parameters(d)
    br = F(0)
    for h in range(d+1):
        exact = sum(a[j]*P[h]/P[j]**2 for j in range(h,d+1))
        assert exact == lam
        if h:
            br = (1-v[h-1])*t[h-1] + t[h-1]*br
        direct = sum((1-v[j])*prod(t[j:h]) for j in range(h))
        assert br == direct <= F(2,d+1)
        assert exact + sum(a[j]*prod(u[j:])*prod(t[j:h]) for j in range(h)) == lam*(1+br)
    return d+1


def advance(c, typ, theta, u):
    # typ is zero-indexed (first block,last block); pure iff both equal.
    l,r = typ
    m = [int(l<=i)+int(r<=i) for i in range(len(c))]
    cc = tuple(max(0,x+y-1) for x,y in zip(c,m))
    b = prod(theta[i] for i in range(len(c)) if c[i]==0 and cc[i]>0)
    pv = prod(u[i]**(cc[i]-c[i]) for i in range(len(c)))
    return cc,b,pv


def transitions(d):
    P,v,u,t,a,lam = parameters(d)
    U = (d+1)**2
    count=0
    for c in combinations_with_replacement(range(5),d):
        h = sum(x==0 for x in c)
        weighted = F(0)
        for j in range(d+1):
            cc,b,pv = advance(c,(j,j),t,u)
            if j>=h:
                assert b==1 and pv==P[h]/P[j]**2
            else:
                assert b==prod(t[j:h]) and pv==1/P[j]
            assert list(cc)==sorted(cc)
            weighted += a[j]*b*pv
            count+=1
        assert weighted <= lam*(1+F(2,d+1))
        for l,r in combinations(range(d+1),2):
            cc,b,pv = advance(c,(l,r),t,u)
            assert list(cc)==sorted(cc) and b*pv<=U
            count+=1
    return count


def words(n):
    if n==0:
        yield ()
    else:
        for w in words(n-1):
            for i in range(len(w)+1):
                yield w[:i]+(n,n)+w[i:]


def oddprod(n):
    return prod(range(1,2*n,2))


def multi(ns):
    return factorial(sum(ns))//prod(map(factorial,ns))


def pattern(w, cuts):
    n=len(w)//2
    endpoints=[[] for _ in range(n)]
    j=0
    for k,a in enumerate(w):
        while j<len(cuts) and k>=cuts[j]:
            j+=1
        endpoints[a-1].append(j)
    return tuple(tuple(x) for x in endpoints)


def bad(w,width):
    n=len(w)//2
    where=[[] for _ in range(n)]
    for i,k in enumerate(w): where[k-1].append(i)
    B=set(); H=set()
    for i in range(n):
        for j in range(i+1,min(n,(i//width+1)*width)):
            if where[i][0]<where[j][0]<where[j][1]<where[i][1]:
                B.update((i,j)); H.add(j)
    assert len(B)<=2*len(H)
    return len(B)


def reverse_count(p, sizes):
    b=list(sizes); ans=1
    for l,r in reversed(p):
        if l==r:
            assert b[l]>=2
            ans*=b[l]-1; b[l]-=2
        else:
            assert b[l]>=1 and b[r]>=1 and all(x==0 for x in b[l+1:r])
            b[l]-=1; b[r]-=1
    assert not any(b)
    return ans


def profile_checks(n):
    ws=list(words(n)); total=oddprod(n)
    checked=0; mgfs=0; allcases=0
    for d in range(1,min(3,n-1)+1):
        for inner in combinations(range(1,n),d):
            cuts=tuple(2*i for i in inner)
            sizes=[b-a for a,b in zip((0,)+cuts,cuts+(2*n,))]
            # Independently enumerate complete profiles, and sum T^B conditional on profile.
            width=max(1,n//2); T=2
            counts=Counter(); weighted=defaultdict(int)
            for w in ws:
                p=pattern(w,cuts)
                counts[p]+=1; weighted[p]+=T**bad(w,width)
                allcases+=1
            for p,count in counts.items():
                ms=[0]*(d+1); cs=[0]*(d+1); q=0
                bmgf=F(1)
                for l,r in p:
                    if l==r:
                        ms[l]+=1
                        bmgf*=1+(T*T-1)*min(F(1),F(2*width,2*ms[l]-1))
                    else:
                        q+=1; cs[l]+=1; cs[r]+=1; bmgf*=T*T
                assert reverse_count(p,sizes)==count
                N=n-q
                assert all(2*m+c==b for m,c,b in zip(ms,cs,sizes))
                assert F(count,total)<=F(comb(n+q,2*q)*oddprod(N),total*multi(ms))
                if q<=n//2:
                    assert F(oddprod(N),total)<=F(1,n**q)
                assert F(weighted[p],count)<=bmgf
                checked+=1; mgfs+=1
    return allcases,checked,mgfs


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-n',type=int,default=6); args=ap.parse_args()
    row_count=sum(rows(d) for d in range(1,81))
    step_count=sum(transitions(d) for d in range(1,8))
    checks=[profile_checks(n) for n in range(2,args.max_n+1)]
    sums=tuple(map(sum,zip(*checks)))
    print(f'PASS: {row_count} exact nonuniform phase rows; {step_count} literal pure/crossing carry transitions')
    print(f'PASS: {sums[0]} full-word/cut cases; {sums[1]} refined exact reverse-count/endpoint bounds; {sums[2]} conditional bad-ancestry moment checks')


if __name__=='__main__': main()
