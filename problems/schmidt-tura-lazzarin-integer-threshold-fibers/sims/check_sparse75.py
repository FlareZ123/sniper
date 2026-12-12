"""Exact sparse jump certificates; floating point used only for display ratios."""
from bisect import bisect_right
from fractions import Fraction
from math import log


def plan(N, h_num=1, h_den=20, trim_num=1, trim_den=20):
    k = 6 ** N
    K = k * (k + 1)
    ds = sorted(2 ** a * 3 ** b for a in range(N + 1) for b in range(N + 1))
    trim = (trim_num*N + trim_den - 1)//trim_den
    p = 6 ** trim
    limit = 6 ** (N-trim)
    i = p
    start = p
    weighted = 0
    jumps = []
    bound = Fraction(0)
    while True:
        target = min(limit, p*(h_den+h_num)//h_den)
        idx = bisect_right(ds, target)-1
        s = ds[idx]
        q = ds[bisect_right(ds, (p+s)//2)-1]
        if q <= p:
            # Skip to a feasible next endpoint. For large N, central divisor
            # density makes this fallback unnecessary for fixed h_num/h_den.
            q = ds[bisect_right(ds,p)] if p < k else k
            idx = bisect_right(ds, max(p, 2*q-p-1))
            if idx >= len(ds):
                break
            s = ds[idx]
            if s > limit or s <= q:
                break
        if s > limit or q <= p or s <= q:
            break
        assert K % p == K % q == K % s == 0
        assert 2*q <= p+s and p <= 2*i
        a = K//p-K//q
        assert a > 0 and a*p < K
        # Cross multiplication for the exact nonzero step; intervening zeros
        # simply increment the state by one.
        assert K*p + a*p*q == K*q
        assert 2*q*i*a >= K*(q-p)
        weighted += i*a
        bound += Fraction(q-p,2*q)
        jumps.append((i,p,q,s,a))
        i += s-q
        p = s
    a_c = K//p-k
    assert K == p*(k+a_c) and a_c >= 1 and p <= k
    weighted += i*a_c
    m = weighted + i*(i-1)//2
    assert Fraction(m,K) >= bound
    assert i <= p <= k
    return k, start, jumps, i, p, a_c, m, bound


def explicit_check(N):
    k, p0, jumps, c, terminal, ac, m, _ = plan(N)
    K=k*(k+1)
    word=[0]*c
    for i,p,q,s,a in jumps:
        word[i-1]=a
    word[-1]=ac
    p=Fraction(1)
    for a in word[:-1]:
        assert K-a*p>0
        p=1+K*p/(K-a*p)
        assert p<=k
    assert K==(k+word[-1])*p and p==terminal
    assert sum((i+1)*a for i,a in enumerate(word))+c*(c-1)//2==m


if __name__ == '__main__':
    for N in range(1,7):
        explicit_check(N)
    print('explicit exact recurrence: N=1..6 PASS')
    for N in [10,20,50,100,200,400]:
        k, start, jumps, c, p, ac, m, bound = plan(N)
        print(f'N={N:3d} jumps={len(jumps):5d} edge/(K log k)={float(Fraction(m,k*(k+1)))/log(k):.9f}')
