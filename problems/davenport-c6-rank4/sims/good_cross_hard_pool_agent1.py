"""Exact integer dual for the residual pure good-cross mass-p branch.

No field census, floating-point rank computation, or external dependency.
The analytic bridge is in hard-branch-pool-proof-agent1.md.
"""
from itertools import product
from math import comb

E = (4, 5, 8, 12)
U = (6, 7, 9, 10, 11, 13, 14, 15)
# (type4 bit, type5 bit, number of the five type8 positions, dual weight)
CERT = (
    (0, 0, 0, -2),
    (0, 0, 2,  2),
    (0, 1, 0, -1),
    (0, 1, 4,  1),
    (1, 0, 0,  3),
    (1, 0, 2, -8),
    (1, 0, 4,  5),
    (1, 1, 0, -2),
    (1, 1, 2,  2),
)

OTHER_CERT = (
    (0,0,0,-2), (0,0,1,3), (0,0,2,2), (0,0,3,-4),
    (0,0,5,1), (0,1,0,-1), (0,1,1,2), (0,1,3,-2),
    (0,1,4,1),
)
# (pool type, negative singleton type, five-position type, interior extras, dual)
CASES = (
    (12,4,8,(6,7),CERT),
    (12,8,4,(6,7),OTHER_CERT),
    (4,8,12,(6,10),OTHER_CERT),
)

def hit(w, g):
    return (w & g).bit_count() % 2

def gap(w, Q):
    return sum(hit(w, g) for g in U) - 2*sum(hit(w, g) for g in Q)

def column(pool, neg, mid, w, i, j, ell, a, b, k):
    """Complement-symmetrized character times a squarefree orbit sum."""
    sign = (-1)**(hit(w, neg)*a + hit(w, 5)*b + hit(w, mid)*k)
    opposite = (-1)**(hit(w, pool) + hit(w, neg)*(1-a)
                      + hit(w, 5)*(1-b) + hit(w, mid)*(5-k))
    return (sign*comb(a, i)*comb(b, j)*comb(k, ell)
            + opposite*comb(1-a, i)*comb(1-b, j)*comb(5-k, ell))

def verify_case(pool, neg, mid, Q, cert):
    assert set((pool,neg,mid)) == {4,8,12}
    assert min(gap(w,Q) for w in range(16)) >= 0
    assert all(0 <= a <= 1 and 0 <= b <= 1 and 0 <= k <= 5 for a,b,k,_ in cert)
    assert all(-a+2*b+k in {-1,0,1,2,3,5,6} for a,b,k,_ in cert)
    assert sum(t for a,b,k,t in cert if (a,b,k)==(0,0,0)) == -2
    raw = 0
    distinct = set()
    for w in range(16):
        for i,j,ell in product(range(2), range(2), range(6)):
            if gap(w,Q)+i+j+ell > 2:
                continue
            raw += 1
            c = tuple(column(pool,neg,mid,w,i,j,ell,a,b,k) for a,b,k,_ in cert)
            assert sum(t*v for v,(_,_,_,t) in zip(c,cert)) == 0, (w,i,j,ell,c)
            if any(c):
                distinct.add(c)
    print(f'PASS: pool={pool},negative={neg},middle={mid},Q={Q}; '
          f'16 gaps;9 rows;{raw} raw columns;{len(distinct)} restricted columns;RHS -2')

def verify():
    assert tuple(gap(w,(6,7)) for w in range(16)) == (0,3,2,3,1,2,3,2,6,1,0,1,1,2,3,2)
    for case in CASES:
        verify_case(*case)

if __name__ == '__main__':
    verify()
