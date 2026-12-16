"""Exact lift enumeration and counterexamples; no external solver."""
from itertools import combinations, product


def iso(F, d):
    for x in F:
        steps = sum(1 << i for i in range(d) if x ^ (1 << i) in F)
        if any(x != y and not ((x ^ y) & steps) for y in F):
            return False
    return True


def am(F, d):
    return iso(F, d) and all(iso({x for x in F if not x & (1 << i)
                                  and x ^ (1 << i) in F}, d)
                            for i in range(d))


def bad(F, d):
    out = []
    for I in combinations(range(d), 3):
        dirs = [1 << i for i in I]
        mask = sum(dirs)
        corners = [sum(b for b, t in zip(dirs, bits) if t)
                   for bits in product((0, 1), repeat=3)]
        for base in range(1 << d):
            if base & mask:
                continue
            missing = [base | c for c in corners if base | c not in F]
            if len(missing) == 1 and (missing[0] & mask).bit_count() <= 1:
                out.append((missing[0], mask))
    return out


def missing_pairs(F, d):
    return [(i, j) for i, j in combinations(range(d), 2)
            if all(x & ((1 << i) | (1 << j)) for x in F)]


def check_lifts():
    for missing, expected in [(0, set()), (1, {56816, 62924})]:
        good = set()
        count = 0
        for states in product((1, 2, 3), repeat=7):
            F = {x + 8*k for x, s in zip([x for x in range(8) if x != missing], states)
                 for k in range(2) if s & (1 << k)}
            if am(F, 4):
                count += 1
                if not bad(F, 4):
                    good.add(sum(1 << x for x in F))
        assert count == 157 and good == expected, (missing, count, good)
        print('lift', missing, '2187 cases, AM', count, 'exceptions', sorted(good))


def check_examples():
    C = {5, 6, 7, 9, 10, 11, 13, 14, 15}
    A = {5, 7, 6, 14, 10}
    B = {5, 13, 9, 11, 10}
    F = {x | 48 for x in C} | {x | 32 for x in A} | {x | 16 for x in B} | {5}
    assert len(F) == 20 and am(F, 6) and not bad(F, 6)
    assert A & B == {5, 10} and not iso(A & B, 4)
    assert missing_pairs(F, 6) == [(0, 1), (2, 3)]
    t, b = 16, 32
    P = {0, 128, 192}
    G = {x | u for x in F for u in (P if x & t else {0, 64, 128, 192})}
    assert len(G) == 66 and am(G, 8) and not bad(G, 8)
    assert missing_pairs(G, 8) == [(0, 1), (2, 3)]
    assert any(not x & (t | b) for x in G)
    projection = {x & ~t for x in G}
    assert (74, 224) in bad(projection, 8)
    print('20-vertex disconnected boundary and 66-vertex non-global lift exception: PASS')


if __name__ == '__main__':
    check_lifts()
    check_examples()
