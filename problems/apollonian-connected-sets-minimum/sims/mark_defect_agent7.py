#!/usr/bin/env python3
"""Independent exact finite-field check of the first-over-budget module formula.

No external libraries.  All ranks are modular integer elimination on literal
homogeneous-polynomial coefficient vectors.  The proof is algebraic; these
small instances are regression diagnostics, not premises of the theorem.
"""
from functools import lru_cache
from itertools import combinations
from random import Random
import argparse

P = 101

@lru_cache(None)
def monomials(d, degree):
    if degree < 0:
        return ()
    if d == 1:
        return ((degree,),)
    return tuple((i,) + a for i in range(degree + 1)
                 for a in monomials(d - 1, degree - i))


def poly_product(d, factors):
    """Product of L_z=sum_j z^j Y_j at distinct z in GF(P)."""
    out = {(0,) * d: 1}
    for z in factors:
        coeffs = [pow(z, j, P) for j in range(d)]
        nxt = {}
        for a, c in out.items():
            for i, b in enumerate(coeffs):
                k = a[:i] + (a[i] + 1,) + a[i + 1:]
                nxt[k] = (nxt.get(k, 0) + c * b) % P
        out = {k: v for k, v in nxt.items() if v}
    return out


def sparse_rank(columns):
    basis = {}
    for col in columns:
        c = dict(col)
        while c:
            p = min(c)
            if p not in basis:
                inv = pow(c[p], -1, P)
                basis[p] = {i: x * inv % P for i, x in c.items()}
                break
            scale = c[p]
            for i, v in basis[p].items():
                z = (c.get(i, 0) - scale * v) % P
                if z:
                    c[i] = z
                else:
                    c.pop(i, None)
    return len(basis)


def rref(rows, width):
    a = [[x % P for x in row] for row in rows]
    r = 0
    pivots = []
    for c in range(width):
        p = next((i for i in range(r, len(a)) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        v = pow(a[r][c], -1, P)
        a[r] = [v * x % P for x in a[r]]
        for i in range(len(a)):
            if i != r and a[i][c]:
                z = a[i][c]
                a[i] = [(x - z * y) % P for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
    return a[:r], pivots


def annihilator(rows, width):
    a, pivots = rref(rows, width)
    out = []
    for j in range(width):
        if j in pivots:
            continue
        x = [0] * width
        x[j] = 1
        for i, p in enumerate(pivots):
            x[p] = -a[i][j] % P
        out.append(x)
    return out


def common_dimension(spaces, width):
    rows = [v for space in spaces for v in annihilator(space, width)]
    return width - len(rref(rows, width)[1])


def module_rank(d, degree, generators, width):
    """Each generator is (linear-factor list, coefficient-space row vectors)."""
    if degree < 0:
        return 0
    mons = monomials(d, degree)
    ind = {a: i for i, a in enumerate(mons)}
    block = len(mons)

    def columns():
        for factors, vectors in generators:
            delta = degree - len(factors)
            if delta < 0:
                continue
            poly = poly_product(d, tuple(factors))
            for b in monomials(d, delta):
                coords = {ind[tuple(x+y for x, y in zip(a, b))]: c for a, c in poly.items()}
                for v in vectors:
                    yield {i*block+j: x*c % P for i, x in enumerate(v) if x
                           for j, c in coords.items() if x*c % P}
    return sparse_rank(columns())


def correction_dimension(d, degree, old, marks, spaces, width):
    """Exact first-excess correction using top Ext, with m=1 exception."""
    if degree < 0:
        return 0
    common = common_dimension(spaces, width)
    if common == 0:
        return 0
    private = []
    for i, mark in enumerate(marks):
        other = set().union(*(set(x) for k, x in enumerate(marks) if k != i))
        unique = tuple(sorted(set(mark) - other))
        if not unique:
            return 0
        private.append(unique)
    factors = list(old) + private if len(old) >= 2 else private
    return common * (len(monomials(d, degree)) -
                     module_rank(d, degree, [(x, [[1]]) for x in factors], 1))


def verify_case(d, old, marks, spaces, width, degrees, mode):
    assert all(spaces) and all(marks)
    assert len(set().union(*(set(a) for a in old), *(set(a) for a in marks))) < P
    m, t = len(old), len(marks)
    N = sum(map(len, old)) + len(set().union(*(set(a) for a in marks)))
    old_generators = list(zip(old, spaces))
    marked_generators = [(tuple(f) + tuple(g), vs) for f, vs in old_generators for g in marks]
    @lru_cache(None)
    def H(D):
        return module_rank(d, D, old_generators, width)
    coeff = {}
    for mask in range(1 << t):
        union = set().union(*(set(marks[i]) for i in range(t) if mask >> i & 1))
        u = len(union)
        coeff[u] = coeff.get(u, 0) + (-1)**mask.bit_count()
    count = 0
    positive = 0
    for D in degrees:
        quotient = H(D) - module_rank(d, D, marked_generators, width)
        ie = sum(v*H(D-k) for k,v in coeff.items())
        if mode == 'first-excess':
            assert m+t == d+2
            defect = correction_dimension(d, N-d-D, old, marks, spaces, width)
        elif mode == 'in-budget':
            assert m+t <= d+1
            defect = 0
        elif mode == 'independent':
            # Direct-sum coefficient spaces => pd of M is zero.
            assert t <= d
            assert sum(len(rref(v, width)[1]) for v in spaces) == len(rref(sum(spaces, []), width)[1])
            defect = 0
        else:
            raise AssertionError(mode)
        assert quotient == ie+defect, (d, old, marks, spaces, D, quotient, ie, defect)
        count += 1
        positive += defect > 0
    return count, positive


def path_bad(n, j):
    return sum(any(v-u > 1 for u,v in zip(S,S[1:])) for S in combinations(range(n),j))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--trials', type=int, default=32)
    args = parser.parse_args()
    rng = Random(2026121507)
    cases = checks = positive = 0
    def test(*a):
        nonlocal cases, checks, positive
        c,p = verify_case(*a)
        cases += 1
        checks += c
        positive += p
    # The P6 obstruction, with full module and positive correction.
    test(5, [(1,), (2,), (3,)], [(4,), (5,), (6,), (7,)],
         [[[1]], [[1]], [[1]]], 1, range(4), 'first-excess')
    assert (path_bad(6,4), path_bad(5,4), path_bad(4,4)) == (12,3,0)
    assert sum(set((0,1,3,4)) <= set(S) and any(v-u > 1 for u,v in zip(S,S[1:]))
               for S in combinations(range(6),4)) == 1
    # m=1 special case: old module is free; no old F in defect ideal.
    test(3, [(1,2)], [(3,), (4,), (5,), (6,)], [[[1,0],[0,1]]], 2,
         range(5), 'first-excess')
    # Strict improvement of the raw group budget using direct-sum spaces.
    test(5, [(1,), (2,), (3,)], [(4,), (5,), (6,), (7,), (8,)],
         [[[1,0,0]],[[0,1,0]],[[0,0,1]]], 3, range(4), 'independent')
    for trial in range(args.trials):
        d = rng.choice((3,4,5))
        m = rng.randrange(1,d-1)
        t = d+2-m if trial%3 else d+1-m
        k = 1 if trial%4 else 2
        width = rng.choice((1,2,3))
        old = [tuple(range(1+h*k, 1+(h+1)*k)) for h in range(m)]
        start = 1 + m*k
        marks = [[start+i] for i in range(t)]
        # Shared variables, sometimes destroy privacy of one mark.
        if trial%2:
            for i in range(t):
                if rng.randrange(2):
                    marks[i].append(start+t)
        if trial%5 == 0 and t>1:
            marks[1].append(marks[0][0])
        marks = [tuple(sorted(set(g))) for g in marks]
        spaces = []
        for h in range(m):
            if trial%4 == 1:
                vs = [[1]+[0]*(width-1)] # common line
            elif trial%4 == 2:
                vs = [[int(i==h%width) for i in range(width)]]
            else:
                vs = [[rng.randrange(5) for _ in range(width)] for _ in range(rng.randrange(1,width+1))]
                vs = rref(vs,width)[0] or [[1]+[0]*(width-1)]
            spaces.append(vs)
        mode = 'first-excess' if m+t==d+2 else 'in-budget'
        N = m*k + len(set().union(*map(set,marks)))
        # Small degrees and defect grades near the boundary, keeping ranks small.
        degrees = sorted(set(range(min(4,max(1,N-d+1)))) | {max(0,N-d-1),max(0,N-d)})
        degrees = [D for D in degrees if D<=5 and N-d-D<=5]
        test(d,old,marks,spaces,width,degrees,mode)
    print(f'PASS cases={cases} exact_hilbert_coefficients={checks} positive_defects={positive} prime={P}')
    assert positive > 0

if __name__ == '__main__':
    main()
