from fractions import Fraction as F
from itertools import product


def template(mask, group, n):
    p = {0, 1, 2, 5}
    return {i for i in range(n) if (bool(mask >> i & 1) if i < 40 else i % 8 in p) == (group == 1)}


def holes(a, b, n):
    return set(range(n)) - {x + y for x in a for y in b if x + y < n}


def eroded(h):
    return int(0 in h) + sum(t > 0 and t - 1 in h for t in h)


def dilation(a, m):
    return {m * x + r for x in a for r in range(m)}


def check_seed():
    expected = [({0, 1, 2, 3, 31}, {0, 1, 3, 17, 22, 30, 31, 33}, {0, 1, 2, 31, 32}),
                ({3, 6, 7, 17}, {1, 3, 6, 8}, {7, 8})]
    for g in (1, 2):
        a, b = [template(mask, g, 87) for mask in (0x6E004325EC, 0xB2801211DA)]
        h = tuple(holes(x, y, 87) for x, y in ((a, a), (b, b), (a, b)))
        assert h == expected[g - 1]
        residues = {0, 1, 2, 5} if g == 1 else {3, 4, 6, 7}
        assert {(x + y) % 8 for x in residues for y in residues} == set(range(8))
        assert 2 * eroded(h[2]) - eroded(h[0]) - eroded(h[1]) == 1
        for m in range(1, 9):
            aa, bb = dilation(a, m), dilation(b, m)
            hh = tuple(holes(x, y, 87 * m) for x, y in ((aa, aa), (bb, bb), (aa, bb)))
            assert all(len(v) == len(u) + (m - 1) * eroded(u) for u, v in zip(h, hh))
            assert 2 * len(hh[2]) - len(hh[0]) - len(hh[1]) == m - (3 + g)
            assert max(hh[2], default=-1) < 33 * m
    print('seed and dilation: PASS')


def upward_families(n):
    for fam in range(1 << (1 << n)):
        if all(not (fam >> s & 1) or all(fam >> (s | 1 << j) & 1 for j in range(n))
               for s in range(1 << n)):
            yield [s for s in range(1 << n) if fam >> s & 1]


def check_law():
    n, k = 4, 4
    rows = [tuple(F(v, 10) for v in x) for x in ((1, 2, 3, 4), (4, 1, 2, 3), (3, 4, 1, 2), (2, 3, 4, 1))]
    initial = (F(1, 4),) * k
    tau = F(1, 10)
    groups = ({0, 1}, {2, 3})
    masks = ({0, 2}, {1, 3}, set(range(k)), {0, 3})
    families = list(upward_families(n))
    assert len(families) == 168
    for cluster_mode in (False, True):
        allowed = masks if cluster_mode else (groups[0], groups[1], set(range(k)), groups[0])
        laws = [[F(0)] * (1 << n) for _ in range(k)]
        total = F(0)
        for word in product(range(k), repeat=n):
            p = q = F(1)
            for x, i in enumerate(word):
                row = initial if x == 0 else rows[word[x - 1]]
                p *= row[i]
                if i not in allowed[x]:
                    q = F(0)
                elif cluster_mode:
                    group = next(g for g in groups if i in g)
                    q *= row[i] * sum(row[j] for j in group) / sum(row[j] for j in group & allowed[x])
                else:
                    q *= row[i] / sum(row[j] for j in allowed[x])
            total += q
            assert q <= p * (1 / (tau if cluster_mode else 2 * tau)) ** 3
            for i in range(k):
                s = sum(1 << x for x, j in enumerate(word) if i == j)
                laws[i][s] += q
        assert total == 1
        for i in range(k):
            possible = sum(1 << x for x in range(n) if i in allowed[x])
            independent = [tau ** s.bit_count() * (1 - tau) ** (possible.bit_count() - s.bit_count())
                           if s & ~possible == 0 else F(0) for s in range(1 << n)]
            assert sum(independent) == 1
            for family in families:
                assert sum(laws[i][s] for s in family) >= sum(independent[s] for s in family)
    checks = 0
    for a0, f0, lam in product(range(1, 6), range(6), range(1, 5)):
        for a in range(a0, lam * a0 + 1):
            for f in range(f0, lam * f0 + 1):
                assert F(a + f, a) <= F(a0 + f0, a0) ** lam
                assert a + f <= lam * (a0 + f0)
                checks += 1
    assert 10304 * 256 <= 2**22 and 2576 * 128 < 2**22
    print(f'conditional domination: {2*k*len(families)} exact upward-event checks; entropy gates: {checks}; PASS')


if __name__ == '__main__':
    check_seed()
    check_law()
