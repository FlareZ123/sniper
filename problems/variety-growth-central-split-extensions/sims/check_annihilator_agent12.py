#!/usr/bin/env python3
"""Independent literal GF(2) term-function closure for annihilator extensions.
Each function is a packed bit plane per output coordinate on every input tuple.
The predicted dimension uses coefficient-array ranks, not term enumeration.
No external dependencies. Run: python3 check_annihilator_agent12.py
"""
from itertools import product
from random import Random
from math import comb


def rank2(a, b):
    """Rank of a two-column binary matrix, represented by packed columns."""
    return (a != 0) + (b != 0 and b != a)


def pack(values, z):
    return sum(v << (z * i) for i, v in enumerate(values))


def formula(s, t, z, C, n):
    m = (2**n - 1) if s else 0
    aa = [(i, j) for i in range(s) for j in range(s) if i != j]
    an = [(i, j) for i in range(s) for j in range(s, s+t)]
    nn = [(i, j) for i in range(s, s+t) for j in range(s, s+t)]
    ranks = [rank2(pack([C[i][j] for i,j in P], z),
                   pack([C[j][i] for i,j in P], z)) for P in (aa, an, nn)]
    diag = False
    for x in range(1 << t):
        value = 0
        for i,j in nn:
            if ((x >> (i-s)) & 1) and ((x >> (j-s)) & 1):
                value ^= C[i][j]
        diag |= value != 0
    a,b,c = ranks
    return n + m + a*comb(m,2) + b*m*n + c*comb(n,2) + int(diag)*n


def closure(s, t, z, C, n):
    d = s+t+z
    rows = (1 << d)**n
    mask = (1 << rows)-1
    planes = []
    for i in range(d*n):
        run = 1 << i
        # 0^run 1^run repeated in row order; exact bitplane of input bit i.
        pat = ((1 << run)-1) << run
        full = pat
        width = 2*run
        while width < rows:
            full |= full << width
            width *= 2
        planes.append(full & mask)
    variables = [sum(planes[d*j+i] << (rows*i) for i in range(d)) for j in range(n)]
    terms = [(i,j,k) for i in range(s+t) for j in range(s+t)
             for k in range(z) if (C[i][j] >> k) & 1]
    def mul(a,b):
        A = [(a >> (rows*i)) & mask for i in range(s+t)]
        B = [(b >> (rows*i)) & mask for i in range(s+t)]
        out = sum((A[i]&B[i]) << (rows*i) for i in range(s))
        for i,j,k in terms:
            out ^= (A[i]&B[j]) << (rows*(s+t+k))
        return out
    pivots, basis = {}, []
    def add(x):
        while x:
            k = x.bit_length()-1
            if k not in pivots:
                pivots[k] = x
                basis.append(x)
                return
            x ^= pivots[k]
    for x in variables:
        add(x)
    i = 0
    while i < len(basis):
        a = basis[i]
        for j in range(i+1):
            b = basis[j]
            add(mul(a,b))
            if i != j:
                add(mul(b,a))
        i += 1
    return len(basis)


def main():
    count = 0
    max_rows = 0
    max_rank = 0
    rng = Random(20261205)
    for s,t in [(1,0),(0,1),(2,0),(1,1),(0,2),(3,0),(2,1),(1,2),(0,3)]:
        d = s+t
        for entries in product(range(2),repeat=d*d):
            C = [entries[i*d:(i+1)*d] for i in range(d)]
            for n in (1,2) if d==3 else (1,2,3):
                expected = formula(s,t,1,C,n)
                actual = closure(s,t,1,C,n)
                assert actual == expected, (s,t,1,n,C,expected,actual)
                count += 1
                max_rows = max(max_rows, 2**((d+1)*n))
                max_rank = max(max_rank,actual)
        print('exhaustive',s,t,'PASS')
    for s,t,z,n in [(2,1,1,3),(1,2,1,3),(3,0,1,3),(0,3,1,3),
                    (2,1,2,2),(1,2,2,2),(2,0,2,3),(0,2,2,3)]:
        d=s+t
        for _ in range(20):
            C = [[rng.randrange(1<<z) for _ in range(d)] for _ in range(d)]
            expected=formula(s,t,z,C,n)
            actual=closure(s,t,z,C,n)
            assert actual == expected, (s,t,z,n,C,expected,actual)
            count += 1
            max_rows=max(max_rows,2**((d+z)*n))
            max_rank=max(max_rank,actual)
        print('random',s,t,z,n,'PASS')
    print(f'PASS {count} closures; maximum input rows {max_rows}; maximum rank {max_rank}')


if __name__ == '__main__':
    main()
