#!/usr/bin/env python3
"""Construct and check Javaheri matched integer pairs using odd-multiple lifting.

Seeds are from Theorem 3.4 (arXiv:2512.08830v2).  The lift and the
all-condition test are independent of the particular seed construction.
"""
from collections import Counter
import argparse
from math import isqrt


def cyclic_sums(a):
    return [x+y for x, y in zip(a, a[1:]+a[:1])]


def check(a, b):
    """Raise on failure of any of Definition 3.1 (I1)--(I5)."""
    n = len(a)
    assert n >= 5 and n % 2 == 1
    assert len(b) == n-1
    assert len({x % n for x in a}) == n, "I1 vertices"
    assert len({x % n for x in cyclic_sums(a)}) == n, "I1 sums"
    assert sum(a) == 0, "I2 total"
    assert [x for x in a if x % n == 0] == [0], "I3 zero"
    assert Counter(a) == Counter(b) + Counter([0]), "I4 permutation"
    assert (b[0], b[-1]) == (a[0], a[-1]), "I4 endpoints"
    assert Counter(cyclic_sums(a)) == Counter(cyclic_sums(b)) + Counter([0]), "I5 integers"


def seed(n):
    # Source examples (including d=9 from Example 3.2).
    if n == 5:
        a, b = [2,-2,-1,0,1], [2,-1,-2,1]
    elif n == 9:
        a, b = [10,-10,-3,4,2,0,-2,-4,3], [10,-4,2,-3,-10,4,-2,3]
    else:
        assert n >= 7 and n % 6 in (1,5)
        k = (n-1)//6 if n % 6 == 1 else (n+1)//6
        a = []
        for i in range(n):
            rho = i % 3
            if n % 6 == 1:
                if i == 0:
                    x = 4*k
                elif i <= 3*k:
                    x = (4*i//3-2*k-1 if rho == 0 else
                         4*(i-1)//3-4*k if rho == 1 else
                         4*(i+1)//3-2)
                else:
                    x = (4*i//3-8*k-2 if rho == 0 else
                         4*(i-1)//3-4*k if rho == 1 else
                         4*(i+1)//3-6*k-3)
            else:
                if i == 0:
                    x = 4*k-2
                elif i == 3*k:
                    x = 0
                elif i < 3*k:
                    x = (8*i//3-2*k-1 if rho == 0 else
                         8*(i-1)//3-4*k+2 if rho == 1 else
                         8*(i+1)//3-6*k-3)
                else:
                    x = (8*i//3-14*k+1 if rho == 0 else
                         8*(i-1)//3-10*k+3 if rho == 1 else
                         8*(i+1)//3-12*k-2)
            a.append(x)
        alpha, beta = (n+1)//4, 3*(n+1)//4
        tau = [0]
        for j in range(2,n):
            if j <= alpha:
                t = n+2-2*j
            elif j <= (n-1)//2:
                t = n+1-2*j
            elif j < beta:
                t = 2*j-n
            else:
                t = 2*j-n+1
            tau.append(t)
        b = [a[t] for t in tau]
    check(a,b)
    return a,b


def lift(a,b,m):
    """Lift any valid pair to odd multiple m, over the integers."""
    assert m >= 1 and m % 2 == 1
    check(a,b)
    d = len(a)
    h = [p if p <= m//2 else p-m for p in range(m)]
    rest = [x+d*c for c in h[1:] for x in a]
    A, B = a+rest, b+rest
    check(A,B)
    return A,B


def seed_divisor(n):
    if n % 3 == 0 and n % 9 == 0:
        return 9
    q = n
    while q % 3 == 0:
        q //= 3
    assert q >= 5
    for p in range(5,isqrt(q)+1,2):
        if q % p == 0:
            return p
    return q


def construct(n):
    assert n >= 5 and n % 2 == 1
    d = seed_divisor(n)
    a,b = seed(d)
    return lift(a,b,n//d)


def test(max_n):
    count, missing, nested = 0,0,0
    for n in range(5,max_n+1,2):
        a,b = construct(n)
        check(a,b)
        count += 1
        if n % 12 == 3 and n >= 51 or n % 36 == 33 and n >= 69:
            missing += 1
        # The lift is compositional; test nesting with a nontrivial seed.
        if n <= 151 and n % 3 != 0:
            A,B = lift(a,b,3)
            check(*lift(A,B,5))
            nested += 1
    # Mutations which preserve some of I1--I4 but violate true integer sums
    # must be rejected; the known source's modular-only example does.
    a = [1,-1,-3,4,2,0,-2,-4,3]
    b = [1,-4,2,-3,-1,4,-2,3]
    assert len({x%9 for x in cyclic_sums(a)}) == 9
    assert Counter(x%9 for x in cyclic_sums(a)) == Counter(x%9 for x in cyclic_sums(b))+Counter([0])
    try:
        check(a,b)
    except AssertionError as e:
        assert str(e) == "I5 integers"
    else:
        raise AssertionError("checker accepted modular-only pair")
    print(f"PASS {count} odd lengths 5..{max_n}; {missing} in source-uncovered families; {nested} nested lifts; exact-I5 negative control")


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--max-n",type=int,default=2001)
    p.add_argument("--show",type=int)
    args = p.parse_args()
    if args.show:
        a,b = construct(args.show)
        print(a)
        print(b)
    else:
        test(args.max_n)
