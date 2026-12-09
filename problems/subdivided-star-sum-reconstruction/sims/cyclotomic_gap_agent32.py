#!/usr/bin/env python3
"""Exact residue test for the ten-term relation; no analytic premise.
Usage: python3 cyclotomic_gap_agent32.py [limit] (requires sympy).
"""
import math
import sys
import sympy as sp


def main(limit):
    x = sp.Symbol('x')
    odd = even = odd_hits = 0
    for n in range(2, limit + 1):
        if n % 3 == 0:
            continue
        phi = sp.Poly(sp.cyclotomic_poly(n, x), x)
        coeffs = [int(phi.nth(k)) for k in range(phi.degree())]
        dim = len(coeffs)
        r = [1] + [0] * (dim - 1)
        # Unique remainder of x^j mod Phi_n; encode as a single signed
        # base-2^20 integer. A sum of ten such vectors is checked below
        # against a strict no-carry bound before using the encoding.
        rems = []
        for j in range(n):
            rems.append(r)
            lead = r[-1]
            r = [0] + r[:-1]
            r = [a-lead*b for a,b in zip(r, coeffs)]
        base = 1 << 20
        assert 10 * max(abs(a) for r in rems for a in r) < base
        powers = [sum(a * base**j for j,a in enumerate(r)) for r in rems]
        for i in range(n):
            for h in range(n):
                if n % 2 == 0 and math.gcd(i+h, n) != 1:
                    continue
                left = (3*i+h+2, 3*i+h+1, 2*i+h+1, 2*i+h, 2*i+1)
                right = (i+h+1, i+2, i+1, 1, 0)
                zero = (sum(powers[k % n] for k in left) ==
                        sum(powers[k % n] for k in right))
                if n % 2:
                    odd += 1
                    same = sorted(k % n for k in left) == sorted(k % n for k in right)
                    assert zero == same, (n, i, h)
                    odd_hits += zero
                    if zero and (i+h) % n:
                        assert ((i-1) % n == (h+3) % n == 0 or
                                (2*i+1) % n == (2*h-3) % n == 0), (n,i,h)
                else:
                    even += 1
                    assert not zero, (n,i,h)
    print(f'PASS {odd} odd residue pairs ({odd_hits} exact equalities); '
          f'{even} coprime even residue pairs; n <= {limit}, 3 does not divide n')

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 180)
