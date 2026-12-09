from itertools import product, combinations
from fractions import Fraction


def points(q, d):
    # q prime; normalize first nonzero coordinate to 1.
    return [v for v in product(range(q), repeat=d)
            if any(v) and next(x for x in v if x) == 1]


def rref(q, d, a):
    # Enumerate each a-dimensional dual subspace exactly once.
    for piv in combinations(range(d), a):
        slots = [(i, j) for i in range(a) for j in range(piv[i]+1, d)
                 if j not in piv]
        for vals in product(range(q), repeat=len(slots)):
            mat = [[int(j == piv[i]) for j in range(d)] for i in range(a)]
            for (i, j), v in zip(slots, vals):
                mat[i][j] = v
            yield mat


def verify(q, d, a):
    P = points(q, d)
    rows = (1 << len(P)) - 1
    cols = []
    for M in rref(q, d, a):
        bits = sum(1 << j for j, p in enumerate(P)
                   if any(sum(x*y for x,y in zip(p,r)) % q for r in M))
        cols.append(bits)
    assert len(set(cols)) == len(cols)
    g = (d+a-1)//a
    R = (q**(d-a)-q**max(d-2*a,0))//(q-1)
    rho = Fraction(q**d-q**(d-a), q**d-1)
    assert all(c.bit_count() == rho*len(P) for c in cols)
    degs = [sum(bool(c >> j & 1) for c in cols) for j in range(len(P))]
    assert min(degs) == max(degs) == rho*len(cols)
    assert max((c & ~e).bit_count() for c,e in combinations(cols,2)) == R
    checked = 0
    for s in range(1, g):
        for inds in combinations(range(len(cols)), s):
            u = 0
            for i in inds:
                u |= cols[i]
            assert u != rows
            checked += 1
    for inds in combinations(range(len(cols)), g):
        u = 0
        for i in inds:
            u |= cols[i]
        if u == rows:
            break
    else:
        raise AssertionError('no cover')
    print(q,d,a,'points',len(P),'types',len(cols),'R',R,'gamma',g,
          'density',rho,'slope',1/(g*rho),'tested insufficient covers',
          checked,'witness',inds)


if __name__ == '__main__':
    for params in [(3,3,1), (2,4,1), (2,5,2), (2,5,1), (3,4,1), (2,6,1)]:
        verify(*params)
