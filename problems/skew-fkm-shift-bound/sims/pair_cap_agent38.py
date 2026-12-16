"""Exact all-order pair-transition certificate, Agent 38.
No external dependencies. All arithmetic decisions are integral.
"""
from math import isqrt
from random import Random
import argparse

def ceil_root(n, k):
    lo, hi = 0, 1
    while hi**k < n:
        hi *= 2
    while hi - lo > 1:
        a = (lo + hi) // 2
        if a**k >= n:
            hi = a
        else:
            lo = a
    return hi if n else 0

def cap(K):
    assert K >= 2 and K % 2 == 0
    return min(K - 1, K // 2 + 2 * ceil_root(K**5, 8))

def diagonal(K, r):
    """Return nonzero-shift pairs; all remaining terms are t^2."""
    assert K % 2 == 0 and 1 <= r < K
    s = K - r
    A = cap(K)
    if max(r, s) <= A:
        w = [(r, s)]
    elif s == 2 or s == 4:
        assert K >= 2*s+s*s
        w = [((K-2*s-s*s)//2, s-1), ((K-2*s+s*s)//2, s+1)]
    elif s == 3:
        assert K >= 22
        w = [(K//2-11, 2), (K//2+3, 4), (1, 1)]
    else:
        assert s >= 5
        c = r*s
        S = isqrt(4*c)
        if S*S < 4*c:
            S += 1
        D = S*S-4*c
        d = isqrt(D)
        if d*d < D:
            d += 1
        if d % 2 != S % 2:
            d += 1
        assert d <= S
        a, b = (S+d)//2, (S-d)//2
        R = c-a*b
        p = isqrt(R)
        h = R-p*p
        w = [(a,b)]
        if p:
            w.append((p,p))
        if h:
            w.append((1,h))
        L = K - sum(a+b for a,b in w)
        assert L >= 0
        while L:
            q = min(L,A)
            w.append((q,0))
            L -= q
    assert len(w) <= s
    assert all(0 <= a <= A and 0 <= b <= A for a,b in w)
    assert sum(a+b for a,b in w) == K
    assert sum(a*b for a,b in w) == r*s
    return w, s-len(w)

def transfer_check(k,r,h):
    K=k+1; s=K-r
    z=[0,0,0]
    for j in range(r+1,k+2):
        if h > j:
            continue
        a = r if j==r+1 else 0
        b = k+2-j if h==j else 0
        z[0]+=a*b; z[1]+=a+b; z[2]+=1
    if h <= r:
        assert z == [0,r,s]
    elif h==r+1:
        w,zero = diagonal(K,r)
        assert z == [r*s,K,s]
        assert [sum(a*b for a,b in w),sum(a+b for a,b in w),len(w)+zero]==z
    else:
        assert z == [0,k+2-h,k+2-h]

def literal(n,t):
    x=[1]*t
    for k in range(1,n):
        if k%2:
            y=[];z=0
            for a in x:
                z+=a;y.append(z)
        else:
            y=[];z=0
            for a in x[::-1]:
                z+=a;y.append(z)
            y.reverse()
        x=y
    return sum(x)

def paired(n,t):
    v=[0,t]
    for k in range(1,n-1,2):
        w=[0]*(k+3)
        K=k+1
        for r in range(1,k+1):
            if not v[r]: continue
            s=K-r
            assert k==1 or s>=2
            words,zero=diagonal(K,r)
            diag=zero*t*t+sum((t+a)*(t+b) for a,b in words)
            for h in range(1,k+3):
                if h<=r: val=s*t*t+r*t
                elif h==r+1: val=diag
                else: val=(k+2-h)*t*(t+1)
                w[h]+=v[r]*val
        v=w
    return sum(v[r]*((n-r)*t+r) for r in range(1,n))

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-K',type=int,default=2000);p.add_argument('--samples',type=int,default=10000);a=p.parse_args()
    count=0
    for K in range(2,a.max_K+1,2):
        for r in range(1,K-1 if K>2 else K):
            diagonal(K,r);count+=1
    rng=Random(383841);large=0
    for _ in range(a.samples):
        K=2*rng.randrange(10**3,10**18)
        r=rng.randrange(1,K-1)
        diagonal(K,r);large+=1
    for k in range(1,42,2):
        for r in range(1,k if k>1 else 2):
            for h in range(1,k+3):transfer_check(k,r,h)
    fact=1
    for n in range(1,21):
        fact*=n
        if n%2==0:
            for t in range(1,n+1):assert paired(n,t)==fact*literal(n,t)
    print('PASS exact diagonals',count,'large samples',large,'literal order evaluations',110)
    for K in (100,1000,10000,1000000,10**9,10**12):
        print('K',K,'cap',cap(K),'excess',cap(K)-K//2)

if __name__=='__main__':main()
