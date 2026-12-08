"""Independent exact checker for the five-vertex fan K1 join P4 at 7 colors."""
from itertools import product, combinations

Q = 7
C = range(Q)
A = [0, 2, 4, 6, 1, 3, 5]
B = [0,0,0,0,0,0,0,0,6,5,5,2,6,3,0,4,5,5,3,6,3,0,4,1,4,2,6,1,0,6,1,5,3,6,3,0,4,1,4,2,2,3,0,4,1,5,2,2,1]
D = [0, 5, 3, 1, 6, 4, 2]
E = [0,0,0,0,0,0,0,0,4,3,4,3,3,3,0,6,1,6,6,6,1,0,2,5,1,2,2,2,0,5,5,5,6,2,5,0,6,1,1,1,6,1,0,4,4,4,3,4,3]

def rim_guess(x, a, b, c, d):
    return ((x + A[(b-x)%Q])%Q,
            (x + B[((a-x)%Q)*Q+(c-x)%Q])%Q,
            (x + E[((b-x)%Q)*Q+(d-x)%Q])%Q,
            (x + D[(c-x)%Q])%Q)


def rim_wins(x, rim):
    return any(g == c for g, c in zip(rim_guess(x, *rim), rim))


def hub_raw(rim):
    allowed = [x for x in C if x not in rim]
    return next((x for x in allowed if not rim_wins(x, rim)), allowed[0])


def hub(rim):
    a = rim[0]
    return (a + hub_raw(tuple((c-a)%Q for c in rim)))%Q


# The zero rows/columns are unused on proper colorings.
assert all(A[u] not in (0,u) and D[u] not in (0,u) for u in C if u)
assert all(B[Q*u+v] not in (0,u,v) and E[Q*u+v] not in (0,u,v)
           for u,v in product(range(1,Q), repeat=2))
proper = pairs = misses = 0
for rim in product(C, repeat=4):
    if any(a == b for a,b in zip(rim,rim[1:])):
        continue
    allowed = [x for x in C if x not in rim]
    bad = [x for x in allowed if not rim_wins(x, rim)]
    assert len(bad) <= 1, (rim,bad)
    for x in allowed:
        assert rim_wins(x,rim) or hub(rim)==x, (x,rim)
    proper += len(allowed)
    pairs += len(list(combinations(allowed,2)))
    misses += len(bad)
assert (proper,pairs,misses) == (5250,6720,1344)
print(f'PASS: {proper} proper colorings, {pairs} candidate hub pairs, {misses} rim misses; no double miss.')
