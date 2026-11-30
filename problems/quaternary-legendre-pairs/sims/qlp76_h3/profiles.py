"""Enumerate canonical 4x19 compressions for pairs invariant under t -> 7t mod 19."""
from collections import defaultdict
from itertools import product
import sys

Q = ((1, 0), (0, 1), (-1, 0), (0, -1))
ZERO = (0, 0)
ONE_I = (1, 1)

def add(x, y): return (x[0]+y[0], x[1]+y[1])
def sub(x, y): return (x[0]-y[0], x[1]-y[1])
def mul(x, y): return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def conj(x): return (x[0], -x[1])
def norm(x): return x[0]**2+x[1]**2

def paf(x, s):
    v = ZERO
    for j in range(4):
        v = add(v, mul(x[j], conj(x[(j+s)%4])))
    return v

h = {ZERO}
for _ in range(6):
    h = {add(x, y) for x in h for y in Q}
S = {add(u, (3*v[0], 3*v[1])) for u in Q for v in h
     if norm(add(u, (3*v[0], 3*v[1]))) <= 109}
assert len(S) == 84
E = {z: norm(z) for z in S}

def compressed(total):
    out = defaultdict(list)
    for a, b, c in product(S, repeat=3):
        # A has DC sum zero; normalize its nonzero row 0 by a phase.
        if total == ZERO and not (a[0] > 0 and a[1] >= 0):
            continue
        z = sub(sub(sub(total, a), b), c)
        if z not in S:
            continue
        e = E[a]+E[b]+E[c]+E[z]
        if e > 112:
            continue
        x = (a, b, c, z)
        out[e, paf(x, 1), paf(x, 2)].append(x)
    return out

def canon(x, phase):
    return min(tuple(mul(u, x[(j+k)%4]) for j in range(4))
               for k in range(4) for u in (Q if phase else (Q[0],)))

def rev(x): return x[:1]+x[:0:-1]

def sym(x, y):
    # Common reversal and conjugation preserve pair autocorrelation sum;
    # after conjugation restore B's DC 1+i by multiplication by i.
    xx = tuple(map(conj, x))
    yy = tuple(mul(Q[1], conj(z)) for z in y)
    return min((canon(t, True), canon(u, False))
               for t, u in ((x, y), (rev(x), rev(y)), (xx, yy), (rev(xx), rev(yy))))

A, B = compressed(ZERO), compressed(ONE_I)
assert sum(map(len, A.values())) == 2934
assert sum(map(len, B.values())) == 10056
pairs = set()
raw = 0
for (e, p1, p2), xs in A.items():
    ys = B.get((116-e, sub((-38, 0), p1), sub((-38, 0), p2)), ())
    raw += len(xs)*len(ys)
    for x in xs:
        for y in ys:
            pairs.add(sym(x, y))
assert raw == 1344
assert len(pairs) == 28
print('84 row sums; 1344 matching normalized pairs; 28 symmetry classes', file=sys.stderr)
for x, y in sorted(pairs):
    print(*(c for z in x+y for c in z))
