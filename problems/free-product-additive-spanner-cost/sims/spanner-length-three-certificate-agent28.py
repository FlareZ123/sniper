"""Exact finite certificate for the C3*C3 syllable-length <=3 theorem.
No dependencies. A relation is a nonempty subset of Z3 x Z3.
"""
from collections import Counter, deque
from itertools import product

A = range(3)
U = tuple(product(A, A))

# (type, quotient path word, 1-based position), two types per relation.
CERT = {
    '00,11': (('11', '+1+', 1), ('00', '+1+', 2)),
    '00,12': (('12', '+1+', 1), ('00', '+1-', 1)),
    '01,02': (('01', '+1+', 1), ('02', '+2+', 1)),
    '01,10': (('01', '+1+', 1), ('10', '+1-', 2)),
    '01,12': (('12', '+1-', 1), ('01', '+1-', 2)),
    '00,01,02': (('01', '+1+', 1), ('02', '+2+', 1)),
    '00,01,10': (('01', '+1+', 1), ('10', '+2+', 2)),
    '00,01,11': (('00', '+1-', 2), ('11', '+2+', 2)),
    '00,01,12': (('12', '-1+', 1), ('00', '+1-1+', 1)),
    '00,01,20': (('01', '+1-', 1), ('20', '-1+', 2)),
    '00,01,21': (('00', '+1-', 2), ('21', '+2+', 2)),
    '00,01,22': (('22', '-1+', 2), ('01', '+1+1+', 1)),
    '01,02,10': (('10', '-1+', 1), ('01', '+1+1+', 1)),
    '01,02,12': (('01', '+1-', 2), ('12', '-1+', 1)),
    '00,01,02,10': (('10', '-1+', 1), ('01', '+1+1+', 1)),
    '00,01,02,11': (('11', '-1+', 1), ('02', '+1-1+', 1)),
    '00,01,02,12': (('12', '-1+', 1), ('00', '+1-1+', 1)),
}
SMALL = {'00', '01', '00,01'}


def relation(mask):
    return frozenset(U[i] for i in range(9) if (mask >> i) & 1)


def key(M):
    return ','.join(str(x) + str(y) for x, y in sorted(M))


def canonical(M):
    variants = []
    for sign, shift, transpose in product((1, -1), A, (False, True)):
        N = {((sign*x+shift) % 3, (sign*y+shift) % 3) for x, y in M}
        if transpose:
            N = {(y, x) for x, y in N}
        variants.append(tuple(sorted(N)))
    return key(min(variants))


def universal_lift(M):
    """All nonbacktracking quotient path words have a lift in G."""
    N = frozenset((y, x) for x, y in M)
    start = frozenset(A)
    seen = {start}
    todo = deque([start])
    while todo:
        X = todo.popleft()
        for R in (M, N):
            Y = frozenset(y for x, y in R if x in X)
            if not Y:
                return False
            for d in (1, 2):
                Z = frozenset((y-d) % 3 for y in Y)
                if Z not in seen:
                    seen.add(Z)
                    todo.append(Z)
    return True


def degree_criterion(M):
    """Simple sufficient cases in the proof, exactly the universal cases."""
    rows = [sum(x == i for x, y in M) for i in A]
    cols = [sum(y == i for x, y in M) for i in A]
    if min(rows) > 0 and min(cols) > 0:
        return True
    if len(M) >= 5:
        return True
    if len(M) == 4:
        return max(rows + cols) <= 2
    return False


def states(M):
    return tuple(sorted([(x, y, '+') for x, y in M] +
                        [(y, x, '-') for x, y in M]))


def lifts(V, word):
    paths = [(s,) for s in V if s[2] == word[0]]
    for i in range(1, len(word), 2):
        d, sign = int(word[i]), word[i+1]
        paths = [p+(s,) for p in paths for s in V
                 if s[2] == sign and (p[-1][1]-s[0]) % 3 == d]
    return paths


def closable(V, path):
    """A positive-length allowed transition path from last state to first."""
    target = path[0]
    reached = {s for s in V if path[-1][1] != s[0]}
    todo = deque(reached)
    while todo:
        u = todo.popleft()
        if u == target:
            return True
        for v in V:
            if u[1] != v[0] and v not in reached:
                reached.add(v)
                todo.append(v)
    return False


def verify_cert(M, entries):
    V = states(M)
    types = set()
    for typ, word, j in entries:
        paths = lifts(V, word)
        assert paths, (M, word, 'empty')
        fixed = {p[j-1] for p in paths}
        assert len(fixed) == 1, (M, word, j, fixed)
        x, y, sign = next(iter(fixed))
        got = str(x)+str(y) if sign == '+' else str(y)+str(x)
        assert got == typ, (M, typ, got)
        assert any(closable(V, p) for p in paths), (M, word, 'nonrecurrent')
        types.add(typ)
    assert len(types) >= 2


def main():
    counts = Counter()
    orbits = {}
    for mask in range(1, 512):
        M = relation(mask)
        k = canonical(M)
        good = universal_lift(M)
        assert good == degree_criterion(M), M
        typ = 'universal' if good else ('length2' if k in SMALL else 'forced')
        assert k not in orbits or orbits[k] == typ
        orbits[k] = typ
        counts[typ] += 1
    bad = {k for k, typ in orbits.items() if typ == 'forced'}
    assert bad == set(CERT)
    assert {k for k, typ in orbits.items() if typ == 'length2'} == SMALL
    for k, entries in CERT.items():
        M = frozenset((int(s[0]), int(s[1])) for s in k.split(','))
        assert canonical(M) == k
        verify_cert(M, entries)
    print('PASS 511 nonempty relations;', dict(counts))
    print('PASS 73 symmetry classes;', dict(Counter(orbits.values())))
    print('PASS 34 explicit forced-generator witnesses of length <=3')


if __name__ == '__main__':
    main()
