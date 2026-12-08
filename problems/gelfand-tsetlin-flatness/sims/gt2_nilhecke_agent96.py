#!/usr/bin/env python3
"""Exact standard-library certificate for the characteristic-two JM rank drop.

The proof uses the published Brundan--Kleshchev and Hu--Mathas theorems
and a two-strand nilHecke factor. This program only checks the finite
partition and interpolation data; it does not compute modular group rank.
"""
from collections import Counter, defaultdict
from itertools import product

WORD = (0,1,0,1,0,1,0,1,0,0,1,0)
# beta-set finite window: all negative beads below -16 remain fixed.
# A box of content c moves a bead from c-1 to c.
LO, HI = -16, 16
START = frozenset(range(LO, 0))


def paths():
    out = [(START, (), 0)]
    counts = [1]
    for i, r in enumerate(WORD):
        nxt = []
        for beads, cs, deg in out:
            for c in range(LO+1, HI+1):
                if c % 2 != r or c-1 not in beads or c in beads:
                    continue
                # Positions 9,10 are the only equal-residue run.
                # Choose the unique increasing-content order within it.
                if i == 9 and c <= cs[-1]:
                    continue
                b = (beads - {c-1}) | {c}
                d = sum((int(z-1 in b)-int(z in b))
                        for z in range(LO+1, c) if z % 2 == r)
                nxt.append((frozenset(b), cs+(c,), deg+d))
        out = nxt
        counts.append(len(out))
    return out, counts


def shape(beads):
    return tuple(x+i for i,x in enumerate(sorted(beads, reverse=True),1)
                 if x+i > 0)


def compressed_point(cs):
    y = tuple(c-r for c,r in zip(cs, WORD))
    return y[:8]+(y[8]+y[9], y[8]*y[9])+y[10:]


def main():
    data, counts = paths()
    # Add 1 to the increasing-order degree for the two-strand run.
    hist = Counter((shape(b), d+1) for b,cs,d in data)
    expected = {
        (3,2,1,1,1,1,1,1,1): (-1,3,1,3),
        (3,2,2,2,1,1,1): (-1,6,1,6),
        (3,3,3,2,1): (-1,3,1,3),
        (5,2,1,1,1,1,1): (0,9,2,9),
        (5,2,2,2,1): (0,9,2,9),
        (5,4,1,1,1): (1,9,3,9),
        (5,4,3): (2,3,4,3),
        (7,2,1,1,1): (1,9,3,9),
        (7,4,1): (2,6,4,6),
        (9,2,1): (2,3,4,3),
    }
    want = Counter({(lam,k):m for lam,(a,u,b,v) in expected.items()
                    for k,m in ((a,u),(b,v))})
    assert hist == want, (hist, want)
    assert len(data) == 120
    H = Counter()
    for (lam,d),m in hist.items():
        for (lam2,e),k in hist.items():
            if lam == lam2:
                H[d+e] += m*k
    assert H == {-2:54, 0:270, 2:540, 4:540, 6:270, 8:54}
    points = {compressed_point(cs) for b,cs,d in data}
    assert len(points) == 120
    A = ((0,-2,-2,0,2), (0,0,2,-2,-2))
    B = ((-4,-4,2,4,0), (-4,0,2,0,-16),
         (2,0,-4,0,-16), (2,4,-4,-4,0))
    C = ((-6,-6),(-2,-2),(0,2),(4,6))
    a, b, c = (1,-1), (1,-1,-1,1), (-1,1,1,-1)
    support = {x+y+z: a[i]*b[j]*c[k]
               for (i,x),(j,y),(k,z) in product(enumerate(A),enumerate(B),enumerate(C))}
    assert len(support) == 32 and support.keys() <= points
    assert sum(a) == sum(b) == sum(c) == 0
    assert all(sum(b[j]*B[j][i] for j in range(4)) == 0 for i in range(4))
    assert all(sum(c[j]*C[j][i] for j in range(4)) == 0 for i in range(2))
    # Optional direct check of every monomial of weighted degree at most 4.
    weights = (1,1,1,1,1,1,1,1,1,2,1,1)
    xs = list(support)
    coeff = list(support.values())
    def monomials(start, remaining, values):
        assert sum(a*b for a,b in zip(coeff,values)) == 0
        n = 1
        for i in range(start,len(weights)):
            if weights[i] <= remaining:
                n += monomials(i, remaining-weights[i],
                               [v*x[i] for v,x in zip(values,xs)])
        return n
    nmons = monomials(0,4,[1]*len(xs))
    print('compressed prefix counts:', counts)
    print('compressed shape-degree histogram:', sorted(hist.items()))
    print('compressed corner dimensions:', sorted(H.items()))
    print('120 distinct points; 32-point product support; all',nmons,
          'weighted monomials through degree 4 annihilated; PASS')

if __name__ == '__main__':
    main()
