#!/usr/bin/env python3
"""Exact order and discriminant certificate; standard library only.

The companion proof reduces a putative counterexample with cover number two
and w distinct odd primes to 2*n <= (a*a+1)**2, a=2**(w-1), w<=8,
and the two square identities checked below. No numerical approximation.
"""
from math import isqrt, prod


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def possible_orders(w, upper, smallest):
    # Every prime divisor is at most upper / product of the other w-1
    # smallest possible odd primes. Enumerate increasing primes, all powers.
    primes = [p for p in range(3, upper // prod(smallest[:w-1]) + 1, 2)
              if prime(p)]
    out = []

    def rec(start, left, n):
        if left == 0:
            out.append(n)
            return
        for i in range(start, len(primes) - left + 1):
            p = primes[i]
            tail = prod(primes[i+1:i+left])
            if n * p * tail > upper:
                break
            x = n * p
            while x * tail <= upper:
                rec(i+1, left-1, x)
                x *= p

    rec(0, w, 1)
    assert len(out) == len(set(out))
    return sorted(out)


def square(z):
    return z >= 0 and isqrt(z)**2 == z


def test_order(n, a):
    q = a*(a-1)
    bound = (2*q+a)*(4*q+2*a)
    close = 0
    for c in range(1, bound//n+1):
        for d in range(1-2*a, 2*a):
            if d == 0:
                continue
            D1 = d*d+8*n*c
            h = isqrt(D1)
            if h*h != D1 or (h+d) % 4:
                continue
            x = (h+d)//2
            y = (h-d)//2
            assert x > 0 and y > 0 and x*y == 2*n*c
            close += 1
            D2 = (d+1)**2+4*(c-x)
            assert not square(D2), (n, a, c, d, x, y, D2)
    return close


def main():
    smallest = [p for p in range(3, 30, 2) if prime(p)]
    assert len(smallest) == 9
    assert prod(smallest[:2]) == 15 > (2*2+1)**2//2
    assert 2*prod(smallest) > (256*256+1)**2
    # For larger w the primorial grows by >=31, the bound by <16.
    expected = {
        3: [105],
        4: [1155,1365,1785,1995],
        5: [15015,19635,21945,23205,25935,26565,31395],
        6: [255255,285285,345345,373065,435435,440895,451605,465465,504735],
        7: [4849845,5870865,6561555,7402395,7912905,8273265],
        8: [111546435],
    }
    count = 0
    for w in range(3, 9):
        a = 2**(w-1)
        upper = (a*a+1)**2//2
        orders = possible_orders(w, upper, smallest)
        assert orders == expected[w], (w, orders)
        close = sum(test_order(n, a) for n in orders)
        count += len(orders)
        print(f"w={w}: {len(orders)} orders; {close} close factors; 0 second squares")
    assert count == 28
    print("PASS: all 28 candidate orders excluded")


if __name__ == "__main__":
    main()
