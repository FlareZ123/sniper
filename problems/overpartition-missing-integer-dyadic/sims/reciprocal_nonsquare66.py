#!/usr/bin/env python3
"""Independent integer tests of reciprocal nonsquare chamber pairing."""
from collections import defaultdict
from functools import lru_cache
from math import isqrt
import argparse


@lru_cache(None)
def divisors(n):
    ds = []
    for a in range(1, isqrt(n)+1):
        if n % a == 0:
            ds.append(a)
            if a*a != n:
                ds.append(n//a)
    return sorted(ds)


def v2(n):
    assert n != 0
    return (abs(n)&-abs(n)).bit_length()-1


def gt_radical(a, b):
    """a > b*sqrt(2), both arguments nonnegative except a."""
    return a > 0 and a*a > 2*b*b


def digit(m):
    return isqrt(2*(1 << (2*m))) & 1


def literal(m):
    R = 1 << m
    count = 0
    pairs = set()
    unit_companion = 0
    unit = 0
    small = 0
    direct_small = 0
    for u in range(1, isqrt(2*R*R-1)//2+1):
        j = v2(u)
        h = m-j-1
        Q = 1 << h
        p = u >> j
        D = 2*Q*Q-p*p
        assert D > 0 and D % 2 == 1
        for A in divisors(D):
            B = D//A
            assert A%8 in (1,7)
            hit = gt_radical((1 << (j+1))*B-p, Q)
            assert hit == ((A+2*u)**2 < 2*R*R)
            count += hit
            if A==1:
                unit += hit
                if B!=1:
                    unit_companion += gt_radical((1 << (j+1))*A-p,Q)
            if A%8 == 1 and A>1:
                assert B%8==7
                pairs.add((u,A))
            if D!=1:
                # A<L and A<T, with irrational strict endpoints.
                small += hit and (
                    (1 << (j+1))*A-p <= 0 or
                    ((1 << (j+1))*A-p)**2 < 2*Q*Q
                )
    # Independent interval-root expression without enumerating divisors of D.
    for j in range(m-1):
        Q=1 << (m-j-1)
        k=1 << (j+1)
        a=1
        while (a*(k*k+1))**2 < 8*Q*Q*k*k:
            for p in range(1,isqrt(2*Q*Q-1)+1,2):
                if (p*p-2*Q*Q)%a:
                    continue
                if (k*p+a)**2 >= 2*Q*Q*k*k:
                    continue
                if gt_radical(k*a-p,Q):
                    continue
                direct_small+=1
            a+=2
    assert direct_small==small
    assert count%2 == (int(m>=2)+small)%2  # unique fixed divisor D=1, u=R/2
    return count, pairs, unit, unit_companion


@lru_cache(None)
def stable(r):
    H = 1 << r
    rows = []
    for sigma in (-1,1):
        for prod in range(1,3*H,2):
            P = H-sigma*prod
            if P <= 0 or P*P <= 2*prod*prod:
                continue
            for x in divisors(P):
                c = P//x
                for a in divisors(prod):
                    b = prod//a
                    for i in range(1,r+1):
                        y,z = a<<i,c<<i
                        if x <= 2*y or b*b >= 2*z*z:
                            continue
                        Q = 1 << (r+i)
                        p = sigma*x*b+2*y*z
                        A,B = x*x-2*y*y,2*z*z-b*b
                        assert x*z+sigma*y*b == Q
                        assert A*B == 2*Q*Q-p*p
                        assert A>1 and A%8==1 and B>0 and B%8==7
                        assert 0<abs(p) and p%2==1
                        # Minimal q for each side; integer inequalities only.
                        tb=ta=i+1
                        while not gt_radical((B << (tb-i))-abs(p), Q):
                            tb+=1
                        while not gt_radical((A << (ta-i))-abs(p), Q):
                            ta+=1
                        assert ta<=r+1
                        rows.append((i,Q,p,A,B,tb,ta))
    return tuple(rows)


def paired(m):
    total=0
    seen=set()
    layers=defaultdict(lambda:[0,0])
    for r in range(1,m):
        q=m-r
        for i,Q,p,A,B,tb,ta in stable(r):
            if q<=i:
                continue
            u=abs(p) << (q-i-1)
            key=(u,A)
            assert key not in seen, (m,r,key)
            seen.add(key)
            total += (q>=tb)+(q>=ta)
            layers[r][0] += q>=tb
            layers[r][1] += q>=ta
    U=0
    G=0
    depth0=0
    for r in range(1,(m-1)//2+1):
        rows=[row for row in stable(r) if row[0]==r]
        assert len(rows)==sum(1 for b in range((1<<r)+1,isqrt(2*(1<<r)**2-1)+1,2))
        assert all(row[-1]==r+1 for row in rows)
        depth0+=len(rows)
    for h in range(m):
        j=m-h-1
        Q=1<<h
        for p in range(1,isqrt(2*Q*Q-1)+1,2):
            D=2*Q*Q-p*p
            U+=gt_radical((D << (j+1))-p,Q)
            G+=D!=1 and gt_radical((1 << (j+1))-p,Q)
    assert (U+G)%2 == (digit(m-1)+digit(m)+digit((m-1)//2))%2
    if m>=3:
        assert (G+depth0)%2==1
        assert (total+U+G)%2 == (total-depth0+digit(m-1)+digit(m))%2
    return total+U+G,seen,U,G,layers


def window_threshold(m):
    ans=digit(m-1)+digit(m+7)
    reduced=ans
    if m%2==0:
        ans+=digit(m//2-1)+digit(m//2+3)
    for r in range(1,m+7):
        for i,Q,p,A,B,tb,ta in stable(r):
            for tau in (tb,ta):
                weight=sum(m+k-r>=tau for k in range(8))
                if tau==ta and r<=(m-1)//2:
                    assert weight==8
                ans+=weight
            reduced+=sum(m+k-r>=tb for k in range(8))
            if i<r and r>(m-1)//2:
                reduced+=sum(m+k-r>=ta for k in range(8))
    if m>=3:
        assert reduced%2==ans%2
    return ans%2


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-m',type=int,default=11)
    args=parser.parse_args()
    counts=[]
    for m in range(1,args.max_m+1):
        a,ka,ua,ga=literal(m)
        b,kb,ub,gb,layers=paired(m)
        assert (a,ka,ua,ga)==(b,kb,ub,gb),(m,a,b,ka-kb,kb-ka)
        counts.append(a)
        print(f'm={m:2} C={a:8} reciprocal_pairs={len(ka):7} U={ua:6} G={ga:6}',flush=True)
    for m in range(1,args.max_m-6):
        assert window_threshold(m)==sum(counts[m-1:m+7])%2
    print('PASS: literal counts, reciprocal pair sets, unit terms, interval-root counts, threshold bound, depth-zero cancellation, complete eight-windows')

if __name__=='__main__':
    main()
