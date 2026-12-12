"""Independent exact diagnostic for odd-run two-scale recurrence.
Pure dyadic test: count the upper annulus by divisor enumeration of N-u*u,
then compare with literal residue enumeration and full signed-triple runs.
"""
from math import isqrt, gcd


def divisors(n):
    for d in range(1, isqrt(n)+1):
        if n % d == 0:
            yield d
            if d*d != n:
                yield n//d


def s(n):
    return sum(sum(1 for _ in divisors(n-u*u)) for u in range(1, isqrt(n-1)+1, 2))


def runs(n):
    x = isqrt(n-1)
    even = odd = 0
    for u in range(-x, x+1):
        for a in divisors(n-u*u):
            b = (n-u*u)//a
            if a % 2 == 0 and b % 2 == 0:
                continue
            # No positive predecessor, positive successor.
            if u-a >= -x or u+a > x:
                continue
            if a % 2:
                odd += 1
            else:
                even += 1
    return even, odd


def annular(c,k):
    n = c*4**k
    x = isqrt(n-1)
    rho = sum(sum((z*z-c) % m == 0 for z in range(m)) for m in range(3,x+1,2))
    nu = 0
    for u in range(1,x+1):
        for m in divisors(n-u*u):
            v = m-u
            if m % 2 and m*m > n and u < v <= x:
                nu += 1
    assert rho % 2 == 0
    return rho//2, nu


def squareboundary(n):
    x = isqrt(n)
    return x if x*x == n else 0


def main():
    checks = 0
    for n in range(8,1025,8):
        e,o = runs(n)
        e0,_ = runs(n//4)
        b = squareboundary(n)
        assert o == e+2*e0+b//2
        assert s(4*n) == 4*s(n//4)+2*o+b
        checks += 1
    print('general N:',checks,'exact recurrence checks PASS')
    for c in (1,2):
        for k in range(2,11):
            n = c*4**k
            p,nu = annular(c,k)
            e,o = runs(n)
            assert o == 1+2*(p+nu)
            assert s(4*n) == 4*s(n//4)+2*o+squareboundary(n)
            if k >= 3:
                assert s(4*n)%8 == (2+4*(p+nu))%8
            if k >= 4:
                assert s(4*n)%16 == (10+4*(p+nu))%16
            print(c,k,p,nu,o,'PASS')
    print('18 both-ray exact counts/recurrences PASS')


if __name__ == '__main__':
    main()
