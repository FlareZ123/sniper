#!/usr/bin/env python3
"""Exact scalar certificate for mixed-order BGGH at least prime >=101.
Only standard-library integer arithmetic; no sampling or group enumeration.
The manuscript proves the unbounded tail X=sqrt(M)>=3000 analytically.
"""
from math import isqrt

P_MIN = 101
X_MAX = 3000
N_MAX = X_MAX**2


def F(m):
    return 1 + (m+1)**2//4


def Q(c, b):
    assert c >= 0 and b >= 1
    t, r = divmod(c, b)
    return 1 + (b-r)*(F(t)-1) + r*(F(t+1)-1)


def primes(n):
    a = bytearray(b'\x01')*(n+1)
    a[:2] = b'\x00\x00'
    for i in range(2, isqrt(n)+1):
        if a[i]:
            a[i*i::i] = b'\x00'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if a[i]]


def orders():
    # Prime and trivial orders already known. Every composite M<=N_MAX
    # has at most three prime factors counted with multiplicity.
    assert P_MIN**4 > N_MAX
    ps = [p for p in primes(N_MAX//P_MIN) if p >= P_MIN]
    for i, p in enumerate(ps):
        if p*p > N_MAX:
            break
        for j in range(i,len(ps)):
            q = ps[j]
            M = p*q
            if M > N_MAX:
                break
            yield M, (p,q)
            if M*q <= N_MAX:
                for t in range(j,len(ps)):
                    r = ps[t]
                    if M*r > N_MAX:
                        break
                    yield M*r, (p,q,r)


def projection_bound(c, h, l, m_lower):
    # All prime-order l bins have occupancy n<2sqrt(l); cap is an
    # integer upper bound, since n^2<4l. If the extraction budget
    # permits, remove <=l-2 repetitions, then add them back one by one.
    b = (h//l)*isqrt(4*l-1)
    z = max(c+1, Q(c,b))
    if 8*(l-1) <= m_lower:
        e = min(c,l-2)
        z = max(z, Q(c-e,h//l)+e)
    return z, b


def min_quad(A, B, C, lo, hi):
    assert A > 0 and lo <= hi
    t = (-B)//(2*A)
    cand = {lo,hi,max(lo,min(hi,t)),max(lo,min(hi,t+1))}
    return min(A*j*j+B*j+C for j in cand)


def factorization(n):
    out = []
    d = 2
    while d*d <= n:
        while n%d == 0:
            out.append(d)
            n //= d
        d += 1
    if n > 1:
        out.append(n)
    return out


def check():
    # Every p>=101, M>=p^2: density gives 7sqrt(M)/5 <= m.
    # For q<=sqrt(M)/2, c>2m/5-5/2>sqrt(M)/2.
    assert 4*7*101 > 5*5*101  # 2/5 * 7/5 > 1/2
    assert 6*101 > 250  # .06 X > 2.5
    # After global collision deletion: c'>.275m-1.5>.37sqrt(M).
    assert 15*101 > 1500
    assert 101*37**2 > 4*100**2
    # For q>X/2, l>m/8+1, h<2X: h composite would force l^2>2X.
    assert 49*101 > 2*1600
    # Large-X prime lift: a<2sqrt(2X)<=.052X, so c>.64X.
    assert 52**2*3000 > 8*1000**2
    assert 7*1000-52*10-10 > 64*100
    assert 7*3000 > 40*22**2  # l>7X/40, sqrt(l)>22
    assert 11*64**2 > 4*100**2
    # K>=505 implies 101(k-2)^2>100(k^2+k+1).
    assert 505**2-504*505+304 > 0
    # 5-run rectification: k>=163 suffices for both box choices.
    assert 163 > 160 and 13*163 > 2000

    order_count = projection_count = fallback_lifts = fallback_count = 0
    max_fallback_M = 0
    min_margin = 10**100
    endpoint_count = 0
    for M, fs in orders():
        order_count += 1
        k = isqrt(M)
        ds = {1}
        for p in fs:
            ds |= {d*p for d in ds}
        ds -= {1,M}
        # Exactly least m with 2F(m)>M+1. The initial value is
        # below it by the upper estimate F(m)<=1+(m+1)^2/4.
        lo = isqrt(2*M-2)-2
        while 2*F(lo) <= M+1:
            lo += 1
        assert 2*F(lo-1) <= M+1 < 2*F(lo)
        hi = isqrt(4*M-1)  # m^2<4M
        for h in sorted(ds):
            q = M//h
            l = next(p for p in fs if h%p==0)
            # a< m/sqrt(q); s>=floor(m/2)-2. The real lower bound
            # c>m(1/2-1/sqrt(q))-5/2 increases with m, so this
            # conservative integer lower bound holds for every m>=lo.
            c = max(0,lo//2-3-isqrt(lo*lo//q))
            z, cap = projection_bound(c,h,l,lo)
            projection_count += 1
            if z < q:
                # A nonfull projected support lifted over an invalid
                # subgroup can only have this prime-order lift, which
                # must be the invalid subset's own generated subgroup.
                assert h == l, (M,h,'composite residual')
                fallback_lifts += 1
                max_fallback_M = max(max_fallback_M,M)
                B = (h+1)//2
                for m in range(lo,hi+1):
                    if F(m-1) >= M:
                        continue
                    s0 = m//2-2
                    # Sharp origin bound by saturation/minimality.
                    a = isqrt(4*min(h-1,(F(m)-1)//q)-1)-1
                    assert 0 <= a < s0 <= k-1
                    # 4*cap*[ B*(1+(s-a)^2/(4cap)+(s-a)/2)-T(s)-1 ]
                    A = B-2*cap
                    C = 2*cap*B-2*B*a-2*cap
                    D = 4*cap*B+B*a*a-2*cap*B*a-4*cap
                    z0 = min_quad(A,C,D,s0,k-1)
                    assert z0 >= 0, (M,m,h,s0,a,z0)
                    min_margin = min(min_margin,z0)
                    fallback_count += 1
            # For m in {2k-1,2k}, s>=k-1, a<m/sqrt(q).
            # This suffices for the KST repair and both endpoint
            # disjoint full-quotient projections.
            c = max(0,k-2-isqrt((2*k)**2//q))
            z, _ = projection_bound(c,h,l,2*k-1)
            assert z >= q, (M,h,'endpoint projection residual')
            endpoint_count += 1

    small_endpoint_rows = []
    for k in range(101,505,2):
        M = k*k+k+1
        fs = factorization(M)
        if len(fs) == 1 or fs[0] < P_MIN:
            continue
        # k>=163 for two-pair rectification. Largest run has
        # >=ceil((2k+1)/5) points; half is sign-consistent.
        assert k >= 163, (k,M,fs)
        n = ((2*k+5)//5)//2
        assert fs[0]*n*n > 4*M, (k,M,fs,n)
        small_endpoint_rows.append((k,M,fs[0],n))
    print('orders', order_count)
    print('projection rows', projection_count, 'prime-lift fallbacks', fallback_lifts,
          'max fallback M', max_fallback_M)
    print('triangle product rows', fallback_count, 'min scaled margin', min_margin)
    print('endpoint projection rows', endpoint_count, 'all PASS')
    print('small odd middle endpoint rows', len(small_endpoint_rows), small_endpoint_rows)
    print('PASS: all finite projection, fallback and endpoint arithmetic; no residual')


if __name__ == '__main__':
    check()
