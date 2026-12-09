#!/usr/bin/env python3
"""Exact GF(2) apolar quotient from three projective evaluations."""


def rank_basis(rows):
    pivots = {}
    chosen = []
    for i, row in enumerate(rows):
        x = row
        while x:
            p = x.bit_length() - 1
            if p not in pivots:
                pivots[p] = (x, 1 << len(chosen))
                chosen.append(i)
                break
            x ^= pivots[p][0]
    return chosen


def model(e):
    D = 2 * e
    # L(X^(D-j)Y^j) = 0 at either endpoint and 1 otherwise.
    moments = [0] + [1] * (D - 1) + [0]
    pieces = []
    monomials = []
    for d in range(D + 1):
        rows = [sum(moments[i+j] << j for j in range(D-d+1))
                for i in range(d+1)]
        chosen = rank_basis(rows)
        idx = len(monomials)
        monomials.extend((d, i) for i in chosen)
        coord = {}
        for mask in range(1 << len(chosen)):
            row = 0
            for j, i in enumerate(chosen):
                if mask >> j & 1:
                    row ^= rows[i]
            assert row not in coord
            coord[row] = mask << idx
        pieces.append([coord[row] for row in rows])
    h = [rank_basis([sum(moments[i+j] << j for j in range(D-d+1))
                    for i in range(d+1)]) for d in range(D+1)]
    h = list(map(len,h))
    expected = [1,2,1] if e == 1 else [1,2] + [3]*(D-3) + [2,1]
    assert h == expected, (e,h)

    def mon(d,i):
        return pieces[d][i] if d <= D else 0

    def mul(a,b):
        c=0
        while a:
            i=(a & -a).bit_length()-1
            a ^= 1 << i
            d,j=monomials[i]
            bb=b
            while bb:
                k=(bb & -bb).bit_length()-1
                bb ^= 1 << k
                f,l=monomials[k]
                c ^= mon(d+f,j+l)
        return c

    def powr(a,n):
        r=mon(0,0)
        while n:
            if n&1:
                r=mul(r,a)
            n//=2
            if n:
                a=mul(a,a)
        return r

    x,y=mon(1,0),mon(1,1)
    c=mon(D,e)
    assert c and x and y and x != y
    assert powr(x,2*e)==powr(y,2*e)==0
    assert powr(mul(x,y),e)==powr(mul(x,x^y),e)==powr(mul(y,x^y),e)==c
    # Frobenius linearity proves the diagonal test on all basis elements.
    assert all(powr(1<<i,2*e)!=c for i in range(len(monomials)))
    assert all(powr(1<<i,2*e)==0 for i in range(1,len(monomials)))
    if e <= 2:
        assert all(powr(a,2*e)!=c for a in range(1<<len(monomials)))
    print(f'e={e}: h={h}, length={sum(h)}, triangle and no loops PASS')


if __name__ == '__main__':
    for e in (1,2,4,8,16,32):
        model(e)
