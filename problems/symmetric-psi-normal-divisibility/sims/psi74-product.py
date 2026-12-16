"""Exact certificate for arbitrary direct factors in degrees 3..19.
No sampling, no floating point, no finite exponent assumption."""
from collections import Counter
from fractions import Fraction
from math import factorial, gcd, lcm, isqrt

def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for k in range(lo, n + 1):
            for p in partitions(n-k, k):
                yield (k,) + p

def histograms(n):
    even, odd = Counter(), Counter()
    for p in partitions(n):
        z = 1
        for k, c in Counter(p).items():
            z *= k**c * factorial(c)
        q, r = divmod(factorial(n), z)
        assert r == 0
        (odd if (n-len(p)) % 2 else even)[lcm(*p)] += q
    assert sum(even.values()) == sum(odd.values()) == factorial(n)//2
    return even, odd

def divisors_of_exponent(n):
    ds = [1]
    for p in range(2, n+1):
        if any(p % d == 0 for d in range(2, isqrt(p)+1)):
            continue
        old = ds[:]
        q = p
        while q <= n:
            ds.extend(q*d for d in old)
            q *= p
    L = lcm(*range(1,n+1))
    assert len(set(ds)) == len(ds) and all(L % h == 0 for h in ds)
    return ds

def check_degree(n):
    even, odd = histograms(n)
    C = 2**(n//4)
    ds = divisors_of_exponent(n)
    worst = Fraction(0)
    thresholds = 0
    for h in ds:
        a, b = Counter(), Counter()
        for d, w in even.items():
            a[2*(d//gcd(d,h))] += w
        for d, w in odd.items():
            b[d//gcd(d,h)] += w
        A = B = 0
        for t in sorted(a.keys() | b.keys(), reverse=True):
            A += t*a[t]
            B += t*b[t]
            assert B <= C*A, (n,h,t,A,B)
            thresholds += 1
            if A:
                worst = max(worst, Fraction(B,A))
        if h == 1:
            assert B < C*A
    return len(ds), thresholds, str(worst)

if __name__ == '__main__':
    H = T = 0
    for n in range(3,20):
        h,t,r = check_degree(n)
        print(n,h,t,r)
        H += h
        T += t
    print('PASS',H,'divisor-degree pairs,',T,'weighted tails')
