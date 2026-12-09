"""Finite five-color normal-form compatibility, independently of state closure.

Each relation is a tuple of 5 masks: R[c] is the set of preceding colors.
A cut is compatible when R[c] and S^T[c] are disjoint for all c.
The analytic derivation of the complete minimal forms is in the companion note.
"""
from itertools import permutations, product

Q = range(5)
P = list(permutations(Q))
D0 = 0b00111

def mask(*xs):
    return sum(1 << x for x in set(xs))

# Type II: R(0)={1}, R(1)={2,4}, R(2)={0,3}.
BASE = [(mask(1), mask(2, 4), mask(0, 3), d, e)
        for d, e in product((mask(1,2,4), mask(0,2), mask(0,1)),
                            (mask(0,2,3), mask(1,2), mask(0,1)))]
# Type I: initial three singleton columns, complementary doubletons.
INIT = (mask(2), mask(0), mask(1), mask(1,2), mask(0,2))

def rename_mask(m, p):
    return sum(1 << p[u] for u in Q if (m >> u) & 1)

def rename(r, p):
    s = [0] * 5
    for c in Q:
        s[p[c]] = rename_mask(r[c], p)
    return tuple(s)

def transpose(r):
    return tuple(sum(1 << c for c in Q if r[c] >> u & 1) for u in Q)

def compatible(r, s):
    return not any(x & y for x, y in zip(r, transpose(s)))

def orientation(r, d):
    # predecessor -> current on the 3-color triple
    return tuple(next(c for c in Q if d >> c & 1 and r[c] >> u & 1)
                 for u in Q if d >> u & 1)

def triples(r):
    return [d for d in range(32) if d.bit_count() == 3 and
            all(not (r[c] & r[e]) for c in Q for e in Q
                if c < e and d >> c & 1 and d >> e & 1)]

forms = [(rename(r,p), rename_mask(D0,p)) for r in BASE for p in P]
inits = [(rename(INIT,p), rename_mask(D0,p)) for p in P]
assert len(set(forms)) == 1080 and len(set(inits)) == 120
assert all(triples(r) == [d] for r,d in forms+inits)

print('Type II normalized compatibility table')
counts=[]
for j,r in enumerate(BASE):
    matches=[(s,d) for s,d in forms if compatible(r,s)]
    for s,d in matches:
        assert d == D0 and orientation(s,d) == orientation(r,D0)
    counts.append(len(matches))
    print(j, r, 'matches:', [s for s,d in matches])
assert counts == [1,0,1,0,1,1,1,1,0]
assert 120*sum(counts) == 720
matches=[(s,d) for s,d in forms if compatible(INIT,s)]
assert len(matches) == 9
assert all(d == D0 and orientation(s,d) == orientation(INIT,D0) for s,d in matches)
print('Type I/II normalized matches:', len(matches), 'total:', 120*len(matches))
print('PASS: shared triple and orientation, 720 Type II/II and 1080 Type I/II pairs')
