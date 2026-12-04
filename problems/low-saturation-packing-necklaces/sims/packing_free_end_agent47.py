"""Exact all-length boundary certificates for four positive colors and independent zero."""
from itertools import combinations, permutations
P = frozenset(range(1, 5))
C = P | {0}
Q = tuple(permutations(sorted(C), 2))
A2 = [frozenset(a) for a in combinations(sorted(P), 2)]
Efree = [('pp', P-{p}) for p in P] + [('zp', (A, None)) for A in A2] + [('pp', P)]
Eall = [('pp', A) for A in A2] + [('zp', (A, p)) for A in A2 for p in P] + Efree
Ipos = [('p', p) for p in P]
Iall = Ipos + [('z', A) for A in A2]
def ep(e, a, b):
    if a == 0: return False
    k, v = e
    if k == 'pp': return a in v
    A, p = v
    return a != p and len(({a,b}-{0}) | A) <= 3

def it(t, a, b, c):
    if a == c != 0: return False
    k, v = t
    return b != 0 and b != v if k == 'p' else len(({a,b,c}-{0}) | v) <= 3

def step(S, t):
    return frozenset((b,c) for a,b in S for c in C-{b} if it(t,a,b,c))

def close(interior, ends):
    seen = {frozenset((a,b) for a,b in Q if ep(e,a,b)) for e in Eall}
    q = list(seen)
    for S in q:
        for t in interior:
            T = step(S,t)
            if T not in seen:
                seen.add(T); q.append(T)
    assert all(any(ep(e,b,a) for a,b in S) for S in seen for e in ends)
    return len(seen), len(seen)*len(interior), len(seen)*len(ends)

print('positive interior, arbitrary ends:', close(Ipos,Eall))
print('arbitrary interior, one free end:', close(Iall,Efree))
S = frozenset((a,b) for a,b in Q if ep(('pp',frozenset({1,4})),a,b))
S = step(S,('z',frozenset({2,3})))
assert not any(ep(('pp',frozenset({1,4})),b,a) for a,b in S)
print('two-fixed-end obstruction: PASS')
