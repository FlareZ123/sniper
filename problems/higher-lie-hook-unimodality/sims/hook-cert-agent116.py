#!/usr/bin/env python3
"""Exact certificates for AHR hook multiplicities, Agent116.
Finite-difference tables certify unbounded parameter regions, not just samples.
Only the Python standard library is used; see accompanying proof for degree bounds.
"""
from collections import defaultdict
from functools import lru_cache
from math import comb


def mu(n):
    p, a = 2, 1
    while p*p <= n:
        if n % p == 0:
            n //= p
            a = -a
            if n % p == 0:
                return 0
        p += 1
    return -a if n > 1 else a


def binom_row(n):
    a = [1]
    for k in range(1, n+1):
        a.append(a[-1]*(n-k+1)//k)
    return a


def single(r):
    ds = [(d, mu(d), binom_row(r//d-1)) for d in range(1, r+1)
          if r % d == 0 and mu(d)]
    out = []
    for k in range(r):
        x = sum(m*(-1 if (k+k//d) % 2 else 1)*b[k//d] for d,m,b in ds)
        assert x % r == 0
        out.append(x//r)
    return out


def weight(r):
    # Independent cyclic-eigenbasis subset DP (sufficient for small r).
    a = [[0]*r for _ in range(r+1)]
    a[0][0] = 1
    for v in range(r):
        for k in range(v, -1, -1):
            for j in range(r):
                a[k+1][(j+v) % r] += a[k][j]
    p = [b[1 % r] for b in a]
    m = single(r)
    assert p == [x+y for x,y in zip(m+[0],[0]+m)]
    return p


def direct_rect(r, S):
    # Direct super-power DP, independent of the rational numerator certificates.
    dp = [{0:1}]+[{} for _ in range(S)]
    for k,n in enumerate(weight(r)):
        if not n:
            continue
        L = min(n,S) if k % 2 else S
        c = [1]
        for j in range(1,L+1):
            c.append(c[-1]*(n-j+1 if k % 2 else n+j-1)//j)
        out = [defaultdict(int) for _ in range(S+1)]
        for s in range(S+1):
            for j in range(min(s,L)+1):
                for d,v in dp[s-j].items():
                    out[s][d+k*j] += v*c[j]
        dp = out
    rows = []
    for s in range(1,S+1):
        lo,hi = min(dp[s]),max(dp[s])
        prev, p = 0, []
        for k in range(lo,hi+1):
            prev = dp[s].get(k,0)-prev
            assert prev >= 0
            p.append(prev)
        assert p[-1] == 0
        rows.append((lo,p[:-1]))
    return rows


def mul(p,q):
    out = defaultdict(int)
    for (a,b),c in p.items():
        for (x,y),z in q.items():
            out[a+x,b+y] += c*z
    return {k:v for k,v in out.items() if v}


def numerator(r):
    # t*(N-D)/(1+t), with u=z*t^2; N odd factors, D even factors.
    N,D = {(0,0):1},{(0,0):1}
    for k,a in enumerate(weight(r)):
        if not a:
            continue
        q = {(l,(k-2)*l):comb(a,l)*((-1)**l if k % 2 == 0 else 1)
             for l in range(a+1)}
        if k % 2:
            N = mul(N,q)
        else:
            D = mul(D,q)
    p = defaultdict(int)
    for (a,b),v in N.items():
        p[a,b+1] += v
    for (a,b),v in D.items():
        p[a,b+1] -= v
    out = {}
    for a in range(max(k[0] for k in p)+1):
        lo = min(k[1] for k in p if k[0] == a)
        hi = max(k[1] for k in p if k[0] == a)
        last = 0
        for b in range(lo,hi+1):
            last = p[a,b]-last
            if last:
                out[a,b] = last
        assert last == 0
    return out


def coeff(r):
    weights = weight(r)
    A,B = weights[2],weights[4]
    C = weights[6] if r >= 7 else 0
    nums = numerator(r)
    @lru_cache(None)
    def G(s,i):
        if s < 0 or i < 0:
            return 0
        if not C:
            return (comb(s-i+A-1,A-1)*comb(i+B-1,B-1)
                    if i <= s else 0)
        if i > 2*s:
            return 0
        return sum(comb(s-i+l+A-1,A-1)*comb(i-2*l+B-1,B-1)*comb(l+C-1,C-1)
                   for l in range(max(0,i-s),i//2+1))
    @lru_cache(None)
    def P(s,k):
        return sum(c*G(s-a,(k-b)//2) for (a,b),c in nums.items() if (k-b) % 2 == 0)
    def det(s,k):
        return P(s,k)**2-P(s,k-1)*P(s,k+1)
    return P,det,2*(A+B+C-2),nums


def diffs(v):
    out = []
    while v:
        out.append(v[0])
        v = [b-a for a,b in zip(v,v[1:])]
    return out


def check1(f,D):
    cs = diffs([f(a) for a in range(D+1)])
    assert min(cs) >= 0 and cs[0] > 0, cs
    return len(cs)


def check2(f,D):
    rows = [diffs([f(a,b) for b in range(D-a+1)]) for a in range(D+1)]
    cs = {(a,b):c for b in range(D+1)
          for a,c in enumerate(diffs([rows[i][b] for i in range(D-b+1)]))}
    assert min(cs.values()) >= 0 and cs[0,0] > 0, cs
    return len(cs)


def certify6():
    P,det,D,N = coeff(6)
    assert D == 6
    count = 0
    # For k=2i+rem, s=i+j, valid center indices: i>=1 if rem=0,
    # j>=1 if rem=1. In i,j>=3 all active shifts are polynomials;
    # the same is true on boundary rays i fixed or j fixed, s>=7.
    for rem in range(2):
        for delta in (-1,0,1):
            for a,b in N:
                if (rem+delta-b) % 2:
                    continue
                c = (rem+delta-b)//2
                assert 3+c >= 0 and 3-a-c >= 0
        count += check2(lambda x,y:det(x+y+6,2*(x+3)+rem),D)
        for i in range(3):
            if rem == 0 and i == 0:
                continue
            count += check1(lambda x:det(x+7,2*i+rem),D)
        for j in range(3):
            if rem == 1 and j == 0:
                continue
            count += check1(lambda x:det(x+7,2*(x+7-j)+rem),D)
    # The interior includes s=6, harmless; all s>=7 covered.
    for s in range(1,7):
        p = [P(s,k) for k in range(2*s+2)]
        assert min(p)>0
        assert [k for k in range(1,len(p)-1) if det(s,k)<0] == [2]
        peak = p.index(max(p))
        assert p[:peak+1] == sorted(p[:peak+1]) and p[peak:] == sorted(p[peak:],reverse=True)
    print('r=6: exact s>=7 strict LC; s<=6 unique failing determinant; certificates',count)


def certify78(r,H=10,J=15):
    P,det,D,N = coeff(r)
    # For k=4h+rem and s=2h+floor(rem/2)+j, j>=0, the shifted
    # denominator index is i'=2h+c, s'=2h+floor(rem/2)+j-a.
    # Ensure summation bounds stabilize on all unbounded regions.
    for rem in range(4):
        e = rem//2
        for delta in (-1,0,1):
            for a,b in N:
                if (rem+delta-b) % 2:
                    continue
                c = (rem+delta-b)//2
                assert J >= a+c-e
                assert H+c//2 >= max(0,c-e+a)
    count = 0
    for rem in range(4):
        e = rem//2
        for kind,F in [('coefficient',P),('LC',det)]:
            count += check2(lambda a,b:F(2*(H+a)+e+J+b,4*(H+a)+rem),D)
            for h in range(H):
                k = 4*h+rem
                if kind == 'LC' and k == 0:
                    continue
                count += check1(lambda b:F(2*h+e+J+b,k),D)
            for j in range(J):
                count += check1(lambda a:F(2*(H+a)+e+j,4*(H+a)+rem),D)
            for h in range(H):
                k = 4*h+rem
                if kind == 'LC' and k == 0:
                    continue
                for j in range(J):
                    s = 2*h+e+j
                    if s == 0:
                        continue
                    assert F(s,k)>0,(r,kind,s,k)
                    count += 1
    print('r=%d: all left-half coefficients and strict LC determinants; certificates %d'%(r,count))


def main():
    count = 0
    for r in range(1,1600):
        p = single(r)
        if r > 2:
            assert p[0] == p[-1] == 0 and p[1] == p[-2] == 1 and min(p[1:-1])>0
        bad = [j for j in range(1,r-1) if p[j]**2 < p[j-1]*p[j+1]]
        assert bad == ([3] if r == 6 else []),(r,bad)
        count += max(0,r-2)
    print('single cycles: exact',count,'determinants, r<=1599; only r=6,k=3 fails')
    for r in [5,6,7,8]:
        P,_,_,_ = coeff(r) if r >= 6 else (None,None,None,None)
        for s,(lo,p) in enumerate(direct_rect(r,30),1):
            assert lo == 2*s-1
            if r == 5:
                assert p == [s]+list(range(2*s-1,0,-1))+[1]
            else:
                assert p == [P(s,k) for k in range(len(p))]
        print('independent exact super-power DP cross-check r=%d, s<=30'%r)
    certify6()
    certify78(7)
    certify78(8)
    print('ALL EXACT CERTIFICATES PASSED')


if __name__ == '__main__':
    main()
