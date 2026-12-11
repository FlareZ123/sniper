"""Direct determinant-signature counts for Hermitian K4 over F_{p^2}.
For each triple, the root-star labels are 1. No cut equivalence is used.
All arithmetic exact. The other root norm assignments have the same count
by the normalized-coordinate theorem in the accompanying note.
"""
from itertools import product
import sys


def count(p):
    q = p * p
    if p == 2:
        d = 1
    else:
        d = next(x for x in range(1, p) if pow(x, (p-1)//2, p) == p-1)
    def mul(x, y):
        a, b = x % p, x // p
        c, e = y % p, y // p
        return (a*c + d*b*e) % p + p*((a*e+b*c+(b*e if p == 2 else 0)) % p)
    M = [[mul(x,y) for y in range(q)] for x in range(q)]
    C = [x % p + p*((- (x//p)) % p) if p != 2 else ((x%p+x//p)%p)+p*(x//p) for x in range(q)]
    N = [M[x][C[x]] for x in range(q)]
    T = [((x%p)+(C[x]%p))%p for x in range(q)]
    assert all(v < p for v in N)
    assert all(C[C[x]] == x for x in range(q))
    seen = set()
    for x,y,z in product(range(1,q), repeat=3):
        triangle = T[M[M[x][z]][C[y]]]
        det = (N[x]+N[y]+N[z]-T[M[x][z]]-T[M[y][C[z]]]-T[M[C[x]][y]])%p
        seen.add((N[x],N[y],N[z],T[x],T[y],T[z],triangle,det))
    s,f=q-1,p-1
    t=(s-f)//2
    expected=(s**3+f**3)//2-3*t*t+t
    assert len(seen)==expected, (p,len(seen),expected)
    print(f'p={p}: {len(seen)} per star norms; {len(seen)*f**3} total',flush=True)


if __name__ == '__main__':
    for p in (map(int,sys.argv[1:]) if len(sys.argv)>1 else (2,3,5,7,11)):
        count(p)
