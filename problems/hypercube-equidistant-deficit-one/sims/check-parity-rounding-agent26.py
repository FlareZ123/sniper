#!/usr/bin/env python3
"""Exact finite certificate for the folded-hypercube domination theorem.

No numerical optimization or graph search is used. Pair smoothing reduces every
Poisson-binomial rounding law to an ordinary binomial law with integer mean.
"""
from fractions import Fraction
from math import comb, factorial, isqrt

def primes(n):
    return [p for p in range(3, n + 1, 2)
            if all(p % j for j in range(2, isqrt(p) + 1))]

def kernel(n, d):
    m, r = n // 2 - 1, (d - 1) // 2
    a = (-1)**r * factorial(2*r) * factorial(2*m - 2*r)
    b = factorial(r) * factorial(m-r) * factorial(m)
    assert a % b == 0
    return a // b

def central_bad_threshold(n, p, kernels):
    # Odd distances d correspond to L/2=n/2-d, always odd.
    bad = [abs(n//2-d) for d, K in kernels.items()
           if K % p != 0 or (n-2*d) % p == 0]
    return min(bad, default=n//2+1)

def conditional_bound(m, h):
    """Max conditional bad probability over all binomials of size <=m,
    integer mean, conditional on odd centered deviation. Reflection t->l-t
    is exact, so only 1<=t<=floor(l/2) is needed.
    """
    best = Fraction(0)
    count = 0
    argmax = None
    for l in range(2, m+1):
        for t in range(1, l//2+1):
            den = num = 0
            for s in range((t+1) % 2, l+1, 2):
                w = comb(l,s) * t**s * (l-t)**(l-s)
                den += w
                if abs(s-t) >= h:
                    num += w
            assert den > 0
            assert m*num < den, (m,h,l,t,num,den)
            count += 1
            if num*best.denominator > best.numerator*den:
                best = Fraction(num, den)
                argmax = (l,t)
    return best, argmax, count

def main():
    total = 0
    global_best = (Fraction(0),None)
    for n in range(12,221,4):
        m=n//2-1
        kernels={d:kernel(n,d) for d in range(1,n,2)}
        p=max(primes(n),key=lambda p:central_bad_threshold(n,p,kernels))
        h=central_bad_threshold(n,p,kernels)
        assert h>=3 and h%2==1
        for d,K in kernels.items():
            if abs(n//2-d)<h:
                assert K%p==0 and (n-2*d)%p!=0
        best,arg,count=conditional_bound(m,h)
        total+=count
        if m*best>global_best[0]:global_best=(m*best,(n,p,h,arg))
        if n==32:
            assert (p,h)==(11,5)
            assert best==Fraction(771191383703679,27368368148803711)
        print(n,p,h,count,str(m*best))
    print('PASS: dimensions',len(range(12,221,4)), 'binomial laws',total,
          'global worst',global_best)

if __name__=='__main__':main()
