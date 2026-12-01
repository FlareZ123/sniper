"""Exact certificate for whole-product-density-agent11.md (Python 3, stdlib)."""
from math import comb, prod
from fractions import Fraction as F

ROWS = [
    (3, F(1,12), F(3,25), F(61,50), 17919, 3),
    (4, F(1,5), F(31,100), F(61,50), 8642, 5),
    (5, F(1,3), F(2,5), F(6,5), 2425, 1),
    (6, F(43,100), F(231,500), F(5,4), 788, 1),
]
K = 100

def passes(d, n, k, l):
    if l < d:
        return True
    b = F(n*prod(range(l-d+1,l+1)),prod(range(n-d+1,n+1))) * F(
        d*(n-d)-(d-1)*(l-d), n-d)
    x, y = b.numerator, b.denominator
    if x > y*(l-k+1):
        return False
    return (prod(y*(l-i)-x for i in range(k))*comb(n,k)
            >= y**k*prod(l-i for i in range(k))*comb(n-k-1,k))

def base_ln(r):
    assert 1 <= r <= 2
    y = (r-1)/(r+1)
    t, s, m = y, F(0), 18
    for j in range(m):
        s += t/(2*j+1)
        t *= y*y
    return 2*s, 2*(s+t/((2*m+1)*(1-y*y)))

LN2 = base_ln(F(2))

def ln(r):
    assert r >= 1
    z = 0
    while r >= 2:
        r /= 2
        z += 1
    lo, hi = base_ln(r)
    return lo+z*LN2[0], hi+z*LN2[1]

def g(c,b):
    return ln(c/(c-b))

def integral(c,b):
    assert c-1 > b > 0
    x, y, z = ln(c/(c-1)), g(c,b), g(c-1,b)
    return (b*x[0]+(c-b)*y[0]-(c-1-b)*z[1],
            b*x[1]+(c-b)*y[1]-(c-1-b)*z[0])

def main():
    for d, a, b, c, cases, leaves in ROWS:
        count = 0
        for k in range(11,K):
            for n in range((k*b.denominator+b.numerator-1)//b.numerator,
                           (k*a.denominator-1)//a.numerator+1):
                if n <= 2*k:
                    continue
                count += 1
                assert passes(d,n,k,int(c*k)), (d,n,k)
        assert count == cases
        q = c*b
        assert q < 1 and (1-q)*(d-(d-1)*q) >= 2*q
        assert d*(d-2) >= (d-1)**2*q
        def repair(p):
            beta = (c*p)**d*(d-(d-1)*c*p)/p
            assert beta < c-1
            return (integral(c,beta)[1]+(g(c-1,beta)[1]-g(c,beta)[0])/K)/p
        def path(p):
            return integral(1/p,F(1))[0]/p
        def cert(a,b,depth=0):
            if path(a) >= repair(b):
                return 1,depth
            assert depth < 20
            mid = (a+b)/2
            x, y = cert(a,mid,depth+1), cert(mid,b,depth+1)
            return x[0]+y[0], max(x[1],y[1])
        count_intervals, depth = cert(a,b)
        assert count_intervals == leaves
        print(d, count, count_intervals, depth, "PASS")

if __name__ == "__main__":
    main()
