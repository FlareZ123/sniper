#!/usr/bin/env python3
"""Exhaustive subgroup-coset involution counts in Sylow 2-subgroups S_2,S_4,S_8."""
from itertools import product
from fractions import Fraction


def wreath(n):
    if n == 1:
        return [(0,)]
    q = n // 2
    sub = wreath(q)
    return [tuple(x + q*swap for x in a) + tuple(x + q*(1-swap) for x in b)
            for swap in range(2) for a,b in product(sub, repeat=2)]


def compose(a,b):
    return tuple(a[j] for j in b)


def exhaustive(n):
    P = wreath(n)
    N = len(P)
    ind = {p:i for i,p in enumerate(P)}
    assert P[0] == tuple(range(n)) and N == 2**(n-1)
    mul = [[ind[compose(a,b)] for b in P] for a in P]
    invol = [i for i in range(N) if mul[i][i] == 0]
    universe = (1 << N) - 1
    imask = sum(1 << j for j in invol)

    def bits(h):
        while h:
            b = h & -h
            yield b.bit_length()-1
            h ^= b

    def extend(h, generators, x):
        # Right multiplication by generating set, starting with H.
        gens = generators + (x,)
        seen = h
        queue = list(bits(h))
        i = 0
        while i < len(queue):
            v = queue[i]
            i += 1
            for u in gens:
                w = mul[v][u]
                b = 1 << w
                if not seen & b:
                    seen |= b
                    queue.append(w)
        return seen, gens

    groups = {1: ()}
    todo = [1]
    index = 0
    best = Fraction(0)
    witness = None
    histogram = {}
    cosets = 0
    maxima = []
    while index < len(todo):
        h = todo[index]
        index += 1
        hbits = list(bits(h))
        size = len(hbits)
        histogram[size] = histogram.get(size,0) + 1
        # All left cosets, including those with no involutions.
        seen = 0
        while seen != universe:
            remaining = universe ^ seen
            x = (remaining & -remaining).bit_length()-1
            coset = sum(1 << mul[x][u] for u in hbits)
            assert not seen & coset and coset.bit_count() == size
            seen |= coset
            cosets += 1
            count = (coset & imask).bit_count()
            val = Fraction(count**2, size)
            if val > best:
                best = val
                witness = (size,count,groups[h],x)
                maxima = []
            if val == best:
                maxima.append((h,x,size,count))
            if x != 0:
                ext,gens = extend(h,groups[h],x)
                if ext not in groups:
                    groups[ext] = gens
                    todo.append(ext)
    print(n,N,len(invol),len(groups),cosets,sorted(histogram.items()),best,witness,len(maxima),flush=True)
    expected_h = sum(1 << j for j in range(N)
                     if all(P[j][v]//4 == v//4 for v in range(n)))
    assert len(maxima) == 1 and maxima[0][0] == expected_h and maxima[0][1] == 0
    return best


if __name__ == '__main__':
    for n,expected in [(2,Fraction(2)),(4,Fraction(9,2)),(8,Fraction(81,4))]:
        assert exhaustive(n) == expected
    # Rational checks of the strict inequalities in the induction:
    # 8 < (sqrt(2)-1)*81/4 iff (1+32/81)^2 < 2.
    assert Fraction(113,81)**2 < 2
    # 96 sqrt(2) < (sqrt(2)-1)*6561/16.
    # iff (6561/(6561-1536))^2 < 2.
    assert Fraction(6561,5025)**2 < 2
    assert 4 < Fraction(9,2)   # sqrt(2) < (9/2)^(1/4)
