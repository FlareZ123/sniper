"""Exact local coefficient identities and interval-error checks for the height theorem.

The asymptotic estimate itself is proved analytically in the manuscript. This
script verifies local Euler coefficients, parity factor, a rigorous finite
lower bound on the Euler product, and exact CRT count-error inequalities.
"""
from fractions import Fraction
from math import gcd, isqrt
from verify_root_frequency_agent33 import root_count, prime_powers


def omega(n):
    return len(prime_powers(n))


def tau(n):
    return sum(1 if k*k == n else 2 for k in range(1, isqrt(n)+1) if n % k == 0)


def divisors(n):
    return [k for k in range(1,n+1) if n % k == 0]


def factors(n):
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p,0)+1
            n //= p
        p += 1
    if n > 1:
        out[n] = out.get(n,0)+1
    return out


LOCAL = {(0,0):1, (2,0):-1, (0,2):-1, (1,1):-4,
         (2,1):4, (1,2):4, (2,2):-3}
ODD_LOCAL = {(i,j): a*b for i,a in enumerate((1,-2,1))
                       for j,b in enumerate((1,-2,1))}


def convolution_coeff(u,v,odd=False):
    fu,fv = factors(u),factors(v)
    ans = 1
    for p in set(fu)|set(fv):
        table = ODD_LOCAL if odd and p == 2 else LOCAL
        ans *= table.get((fu.get(p,0),fv.get(p,0)),0)
    return ans


def chi(n):
    return 0 if n % 2 == 0 else (1 if n % 4 == 1 else -1)


def check_local():
    # Coefficient-level check at each exponent up to 8. The same polynomial
    # expansion applies at all primes; beyond degree 2 it is convolved with
    # the exact tau local series with coefficient exponent+1.
    for i in range(9):
        for j in range(9):
            target = 1 if i == j == 0 else (2 if min(i,j) == 0 else 0)
            result = sum(c*(i-a+1)*(j-b+1) for (a,b),c in LOCAL.items()
                         if a <= i and b <= j)
            assert result == target
            result_odd = sum(c*(i-a+1)*(j-b+1) for (a,b),c in ODD_LOCAL.items()
                             if a <= i and b <= j)
            assert result_odd == (i == j == 0)
    val = sum(Fraction(c, 2**(i+j)) for (i,j),c in LOCAL.items())
    val_odd = sum(Fraction(c, 2**(i+j)) for (i,j),c in ODD_LOCAL.items())
    assert val == Fraction(5,16) and val_odd == Fraction(1,16)
    for p in range(1,65):
        for q in range(1,65):
            G = (2**(omega(p)+omega(q))) if gcd(p,q)==1 else 0
            G_odd = G if p%2==q%2==1 else 0
            G_twist = G*chi(p)*chi(q)
            for odd,target in [(False,G),(True,G_odd)]:
                calc=sum(convolution_coeff(u,v,odd)*tau(p//u)*tau(q//v)
                         for u in divisors(p) for v in divisors(q))
                assert calc == target
            odd_lane = G if p%2==q%2==1 and (p+q)%4==0 else 0
            assert G_odd-G_twist == 2*odd_lane
    print('PASS: Euler-polynomial convolution identities, local prime-2 ratio 1/5, parity twist')


def check_error():
    # For A=(1+eta)*2^omega(pq), coefficient gamma=A/(p*sqrt(qh)).
    # Exact square comparison of |C-gamma*sqrt(d)| <= 3*A.
    checked=0
    for p in range(2,129):
        for q in range(1,p):
            if gcd(p,q)!=1:
                continue
            eta=int(p%2==q%2==1 and (p+q)%4==0)
            A=(1+eta)*2**(omega(p)+omega(q))
            den=p*p*q*(p-q)
            for d in (1,8,14,1000,10**5,10**10,10**30):
                C=root_count(d,p,q)
                # stronger upper error A; conservative lower error 3A.
                assert max(0,C-A)**2*den <= A*A*d
                assert A*A*d <= (C+3*A)**2*den
                checked += 1
    print(f'PASS: exact uniform coefficient error on {checked} CRT counts, degrees through 10^30')


def check_euler_lower():
    primes=[p for p in range(2,1001) if all(p%q for q in range(2,isqrt(p)+1))]
    K=Fraction(1)
    for p in primes:
        val=Fraction((p-1)**3*(p+3),p**4)
        assert 1-Fraction(6,p*p) <= val < 1
        K *= val
    # Remaining product >= 1 - sum_{n>1000}6/n^2 >= 1 - 6/1000.
    lower=K*(1-Fraction(6,1000))
    assert lower > Fraction(114,1000) and K < Fraction(116,1000)
    # pi > 3.14 gives explicit liminf coefficient > 0.00205.
    assert Fraction(11,1920)*Fraction(314,100)*lower > Fraction(205,100000)
    print('PASS: exact rational Euler-product lower bound kappa > 0.114; liminf > 0.00205')


if __name__ == '__main__':
    check_local()
    check_error()
    check_euler_lower()
