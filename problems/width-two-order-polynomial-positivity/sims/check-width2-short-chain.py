#!/usr/bin/env python3
"""Finite exact certificate of order-polynomial positivity for a chain of size <=6.

Uses only integer sparse-polynomial arithmetic and the monomial AM-GM inequality.
Run `python check_width2_short_chain.py 6` to check the largest chain size;
run without arguments to check all six sizes. No numerical optimization is used.
"""
from collections import Counter, defaultdict
from math import comb, factorial
import sys


def patterns(m):
    """All Catalan interleavings of sorted left/right endpoints, ties allowed."""
    def go(a, b, word):
        if a == b == m:
            yield word
            return
        if a < m:
            yield from go(a+1, b, word+'L')
        if b < a:
            yield from go(a, b+1, word+'U')
    yield from go(0, 0, '')


def falling_coefficients(r):
    p = [1]
    for i in range(r):
        p = [-i*p[0]] + [p[j-1]-i*p[j] for j in range(1,len(p))] + [p[-1]]
    return p


def multiply_sum_plus(p, units, h):
    """Multiply by (sum of all variables)+h; bit-field monomials never carry."""
    out = defaultdict(int)
    for key,c in p.items():
        if c:
            if h:
                out[key] += h*c
            for u in units:
                out[key+u] += c
    return out


def numerator(m, word, maxpow):
    bits = (m+maxpow).bit_length()
    mask = (1<<bits)-1
    units = [1<<(bits*i) for i in range(2*m+1)]
    falling = [falling_coefficients(r) for r in range(m+1)]
    fac = [factorial(r) for r in range(m+1)]
    a = b = 0
    eligible = [[] for _ in range(m)]
    for i,c in enumerate(word,1):
        if c == 'L': a += 1
        else: b += 1
        for j in range(b,a): eligible[j].append(i)
    # Assign selected rows in order to nondecreasing segments. Count assignments
    # by segment multiplicities, which are encoded in bit-field keys.
    terms = [Counter() for _ in range(m+1)]
    def go(i,last,k,key):
        if i == m:
            terms[k][key] += 1
            return
        go(i+1,last,k,key)
        for j in eligible[i]:
            if j >= last:
                go(i+1,j,k+1,key+units[j])
    go(0,0,0,0)
    N = defaultdict(int)
    for s,ts in enumerate(terms):
        W = defaultdict(int)
        for key,count in ts.items():
            p = {0:1}
            scale = fac[s]*count
            div = 1
            for i,u in enumerate(units):
                k = (key>>(bits*i))&mask
                if k:
                    div *= fac[k]
                    p = {old+u*j:c*a for old,c in p.items()
                         for j,a in enumerate(falling[k]) if a}
            assert scale%div == 0
            for key,c in p.items(): W[key] += (scale//div)*c
        # W = s! times the polynomial counting s nonnesting rooks.
        for h in range(m-s): W = multiply_sum_plus(W,units,h)
        for key,c in W.items(): N[key] += (-1)**s*c
    return N, units, bits, mask


def amgm_certificate(N, units, bits, mask):
    """Try to express 2N as positive monomials plus weighted AM-GM triples.
    Every accepted allocation h consumes h of each positive endpoint and 2h
    of the negative midpoint. No rounding, search oracle, or LP is involved.
    """
    capacity = {key:2*c for key,c in N.items() if c>0}
    negative = [(key,-c) for key,c in N.items() if c<0]
    opts = {}
    for key,c in negative:
        choices = []
        nonzero = [u for i,u in enumerate(units) if (key>>(bits*i))&mask]
        for i,u in enumerate(nonzero):
            for v in nonzero[i+1:]:
                q,r = key+u-v,key-u+v
                if capacity.get(q,0)>0 and capacity.get(r,0)>0:
                    assert q+r == 2*key
                    choices.append((q,r))
        opts[key] = choices
    negative.sort(key=lambda t:(len(opts[t[0]]),-t[1]))
    remainder = 0
    for key,c in negative:
        for q,r in sorted(opts[key],key=lambda t:-min(capacity[t[0]],capacity[t[1]])):
            h = min(c,capacity[q],capacity[r])
            assert h>=0
            capacity[q] -= h
            capacity[r] -= h
            c -= h
            if not c: break
        remainder += c
    return remainder == 0


def run(m):
    outcomes = Counter()
    for word in patterns(m):
        N,units,bits,mask = numerator(m,word,4)
        for power in range(5):
            if amgm_certificate(N,units,bits,mask):
                outcomes[power] += 1
                break
            if power<4: N = multiply_sum_plus(N,units,0)
        else:
            raise AssertionError(('certificate failed',m,word))
    assert sum(outcomes.values()) == comb(2*m,m)//(m+1)
    print(m,dict(sorted(outcomes.items())),flush=True)


if __name__ == '__main__':
    for m in ([int(x) for x in sys.argv[1:]] or range(1,7)):
        assert 1<=m<=6
        run(m)
