#!/usr/bin/env python3
"""Diagnostics for the sharp odd-cycle peak theorem and prime-gated shortcut.
Requires only the companion odd_tadpole_formula_agent17.py, standard library.
The manuscript's universal upper proof is analytic, not inferred from tests.
"""
from functools import lru_cache
from math import isqrt, inf
from odd_tadpole_formula_agent17 import (
    divisors, largest_proper, prime_power, divisor_formula, power_formula)


@lru_cache(None)
def gate(g):
    """Whether the exact first high two-tail witness exists for modulus g."""
    J = largest_proper(g)
    if J == 1:
        return True
    H = max([(J-1)//2] + [d for d in divisors(g)[1:-1]
                          if J % d and 2*d >= J+3])
    return any(largest_proper(q) == 1 for q in range(J, H, -2) if q >= 3)


def modulus_value(m, n, g, upper=False):
    """Exact gated value; for ungated g, retain proved upper witnesses only."""
    h, K, J = m//2, m//g, largest_proper(g)
    if J == 1:
        return K + (n >= h)
    j = (J-1)//2
    if n <= h-j:
        if prime_power(g):
            return K
        return K+1 if n >= h-(g-5)//2 else inf
    if n <= h+j+1:
        return K + min(n-h+j, 2*j)
    if n >= h+J+1:
        return K+1
    if gate(g):
        return K+2
    if not upper:
        raise ValueError('high witness gate absent')
    return K+2*j


def gated_formula(m, n, upper=False):
    h, G = m//2, largest_proper(m)
    if n >= h+G+1:
        return 2
    return min([n+1] + [modulus_value(m,n,g,upper) for g in divisors(m)[1:]])


def predicted_power_peak(p, a):
    if a == 1:
        return 2
    if a == 2:
        return p
    if a % 2:
        return 2*p**(a//2)-1
    R = p**(a//2)
    return R + (2 if p == 3 and a >= 6 else 1)


def power_peak_breakpoints(p,a):
    m, h = p**a, p**a//2
    # Every per-modulus value and n+1 is nondecreasing between drop points.
    candidates = {h, h+(p**(a-1) if a>1 else 1)+1}
    for r in range(2,a+1):
        J = p**(r-1)
        candidates.update((h+(J+1)//2, h+J))
    return max(power_formula(p,a,n) for n in candidates)


def main():
    count=0
    # Full exact divisor enumeration on a mixed-order diagnostic grid.
    for m in (15,21,35,45,63,75,99,105,135,147,165,175,189,225,231,245,273,315,375,441):
        assert all(gate(g) for g in divisors(m)[1:]),m
        for n in range(1,m//2+largest_proper(m)+2):
            assert gated_formula(m,n)==divisor_formula(m,n),(m,n)
            count+=1
    print('mixed-order gated formula comparisons',count,flush=True)
    count=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for a in range(1,21):
            # Closed breakpoints need no divisor enumeration for very large powers.
            if p**a>10**10:
                break
            assert power_peak_breakpoints(p,a)==predicted_power_peak(p,a),(p,a)
            count+=1
    print('prime-power peak breakpoint checks',count,flush=True)
    count=0
    for m in range(3,2000,2):
        h,G=m//2,largest_proper(m)
        # All witness values are monotone between their finitely many entry/drop points.
        points={1,h,h-1,h+G+1}
        for g in divisors(m)[1:]:
            J=largest_proper(g)
            points.update((h-(g-5)//2-1,h-(J-1)//2,h+(J+1)//2,h+J))
        for n in sorted(x for x in points if x>=1):
            k=gated_formula(m,n,upper=True)
            assert 3*k*k<=4*m,(m,n,k)
            # For n<h and large k, the separate short-tail witness is needed
            # to certify the total-order bound for arbitrary non-gated moduli.
            if n<h and n>=2:
                T=2*(h-n)+5
                g=min(d for d in divisors(m) if d>=T)
                k=min(k,m//g+1)
            assert 9*k*k-3*k<=8*(m+n),(m,n,k)
            count+=1
    print('universal bound breakpoint witness checks',count,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    main()
