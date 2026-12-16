"""Local diagnostic for the analytic global curvature proofs (stdlib only)."""
from itertools import product
from collections import Counter

Q = [(0, 0, 0)] + [tuple(r if i == j else -r for i in range(3))
                    for r in (1, 2) for j in range(3)]


def mate(x):
    return 2-x if x >= 0 else -3-x


def mt(port):
    return tuple(map(mate, port))


def color(port):
    return next(i for i, x in enumerate(port) if port.count(x) == 1)


# Build transitions using ordered local stars, retaining only R stars
# (two rainbow ports and one monochromatic port).
trans = {}
for rows in product(Q, repeat=3):
    ports = tuple(zip(*rows))
    rain = [p for p in ports if len(set(p)) == 3]
    mono = [p for p in ports if len(set(p)) == 2]
    if len(rain) == 2 and len(mono) == 1:
        for a, b in [rain, rain[::-1]]:
            trans.setdefault(a, set()).add((mt(b), color(mono[0]), mono[0]))
# R-only cycles may use only the transitions lying on directed cycles.
reach = {a: {a} for a in trans}
for a in trans:
    reach[a].update(b for b, _, _ in trans[a] if b in trans)
for v in trans:
    for a in trans:
        if v in reach[a]:
            reach[a].update(reach[v])
cyclic = {a: [(b, c, t) for b, c, t in trans[a]
              if b in reach and a in reach[b]] for a in trans}
cyclic = {a: ts for a, ts in cyclic.items() if ts}
assert cyclic
for a, ts in cyclic.items():
    for b, c, t in ts:
        assert sorted(t) == [-1, -1, 2]
        for d, e, _ in cyclic[b]:
            assert c != e
            for _, g, _ in cyclic[d]:
                assert len({c, e, g}) == 3
print('R-only cyclic states/transitions:', len(cyclic), sum(map(len, cyclic.values())))


def pairs(word):
    return sum(a == b for a, b in zip(word, word[1:] + word[:1]))


for j in (1, 2, 3):
    full = [(i+1) % 3 for i in range(6*j-3)]
    max_by_size = {}
    count = 0
    for mask in product((False, True), repeat=len(full)):
        b = [v for v, m in zip(full, mask) if m]
        c = [v for v, m in zip(full, mask) if not m]
        bc = Counter(b)
        if not (bc[0] == bc[1] == bc[2]-1):
            continue
        count += 1
        pb, pc = pairs([2]+b), pairs([2,0]+c+[1])
        assert 2*pc <= len(b)
        assert 2*pb <= len(c)+2
        if j >= 2:
            assert pb+pc <= 4*j-4
        else:
            assert b == [2] and mask[1]
        max_by_size[len(b)] = max(max_by_size.get(len(b), 0), pb+pc)
    print('j=%d: %d allocations, maxima %s' % (j, count, sorted(max_by_size.items())))
print('PASS')
