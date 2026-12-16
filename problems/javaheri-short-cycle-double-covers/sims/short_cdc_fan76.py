"""Literal graph witnesses and small exhaustive words for the fan CDC theorem.
No external dependencies.  Run with Python 3.
"""
from collections import Counter, defaultdict
from itertools import product, combinations


def dual(m):
    """Stacked triangulation: vertex 0 is universal, positive part P_m^2.
    Faces explicitly maintained to recover the cubic primal.
    """
    assert m >= 3
    faces = {frozenset(t) for t in combinations(range(4), 3)}
    for i in range(4, m + 1):
        old = frozenset((0, i - 2, i - 1))
        assert old in faces
        faces.remove(old)
        faces.update(frozenset((*edge, i)) for edge in combinations(old, 2))
    incidences = defaultdict(list)
    for j, f in enumerate(sorted(tuple(sorted(t)) for t in faces)):
        for e in combinations(f, 2):
            incidences[e].append(j)
    expected = {(0, i) for i in range(1, m + 1)} | {
        (i, j) for i in range(1, m + 1) for j in range(i + 1, min(i + 3, m + 1))
    }
    assert incidences.keys() == expected
    assert all(len(js) == 2 for js in incidences.values())
    assert len(faces) == 2 * m - 2
    return incidences


def labels(word):
    # Active triple: common, older-only, newer-only.
    x, y, z = 0, 1, 2
    col = {0: 0, 1: 1, 2: 2}
    lab = [frozenset((x, y)), frozenset((x, z))]
    for move in word:
        if move == 'S':
            d = len(col)
            col[d], = set(range(4)) - {col[x], col[y], col[z]}
            lab.append(frozenset((x, d)))
            x, y, z = x, z, d
        else:
            assert move == 'T'
            lab.append(frozenset((y, z)))
            x, y, z = z, x, y
    return [frozenset()] + lab, col


def literal(m, word, incidences):
    """Check literal dual cuts and primal evenness; return largest length."""
    lab, col = labels(word)
    assert len(lab) == m + 1
    cuts = defaultdict(list)
    for (a, b), js in incidences.items():
        ids = lab[a] ^ lab[b]
        assert len(ids) == 2
        assert len({col[s] for s in ids}) == 2
        for s in ids:
            cuts[s].append(tuple(js))
    for es in cuts.values():
        deg = Counter(v for e in es for v in e)
        assert all(d % 2 == 0 for d in deg.values())
    return max(map(len, cuts.values()))


def witness(m, L):
    w = [1 + min(i, 2) + min(m - 1 - i, 2) for i in range(m)]
    states = {(w[0] + w[1] - 2, w[0], w[1]): ''}
    for d in w[2:]:
        nxt = {}
        for (x, y, z), path in states.items():
            if y <= L:
                nxt[(x + d - 4, z, d)] = path + 'S'
            nxt[(z + d - 2, x, y + d - 2)] = path + 'T'
        states = {s: path for s, path in nxt.items() if max(s) <= L + 1}
    return next((path for s, path in states.items() if max(s) <= L), None)


def optimum(m):
    return m if m <= 7 else 8 if m <= 9 else 9 if m <= 11 else 10


if __name__ == '__main__':
    nwords = 0
    for m in range(3, 16):
        inc = dual(m)
        best = min(literal(m, ''.join(word), inc) for word in product('ST', repeat=m - 2))
        nwords += 2 ** (m - 2)
        assert best == optimum(m), (m, best)
    for m in range(3, 101):
        inc = dual(m)
        L = optimum(m)
        path = witness(m, L)
        assert path is not None and witness(m, L - 1) is None
        assert literal(m, path, inc) == L
        assert literal(m, 'T' * (m - 2), inc) == 2 * m - 2
    print('PASS: exhaustive literal words', nwords, 'for m=3..15;')
    print('98 exact DP witnesses, literal typed edge coverage/primal parity, and')
    print('all-triangle Hamilton length checks, m=3..100.')
