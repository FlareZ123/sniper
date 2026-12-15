"""Independent exhaustive check of the conditional six-primary mask endgame.
No claim about which abstract mask families are realized by Q-polynomial graphs.
"""
from itertools import combinations, product

U = frozenset(range(6))
MASKS = [frozenset(c) for n in range(4) for c in combinations(U, n)]


def no_overlap(F, R):
    return all(not (R | a | b == U and R & (a | b))
               for a, b in combinations(F, 2))


def singleton_private(F):
    return {next(iter(U - (a | b))) for a, b in combinations(F, 2)
            if len(a | b) == 5}


def minimal_covers(F):
    return [c for c in combinations(F, 3) if frozenset.union(*c) == U]


def main():
    cases = surviving = extensions = controls = 0
    for p, q in combinations(U, 2):
        K = U - {p, q}
        for w0, w1 in product(K, repeat=2):
            if w0 == w1:
                continue
            R0, R1 = K - {w0}, K - {w1}
            options = ((True, False), (False, True), (True, True))
            for (a, b), (c, d) in product(options, repeat=2):
                cases += 1
                def m(t, w, yes):
                    return frozenset({t, w} if yes else {t})
                common = {m(p, w0, a), m(q, w0, b),
                          m(p, w1, c), m(q, w1, d)}
                F, G = common | {R0}, common | {R1}
                if not (no_overlap(F, R0) and no_overlap(G, R1)):
                    continue
                surviving += 1
                if a and c and not b and not d:
                    isolated, other = q, p
                elif b and d and not a and not c:
                    isolated, other = p, q
                else:
                    raise AssertionError('unexpected attachment orientation')
                for H, R in ((F, R0), (G, R1)):
                    for extra in MASKS:
                        if {p, q} <= extra:
                            continue
                        H1 = H | {extra}
                        if no_overlap(H1, R):
                            extensions += 1
                            assert all(isolated not in x or x == {isolated}
                                       for x in H1)
                            assert other not in singleton_private(H1)
                # Both normalized support families are genuinely possible
                # as set systems, not asserted to occur in an actual graph.
                assert singleton_private(F) | singleton_private(G) == {isolated}
                assert all(len(x | y) < 6 for H in (F, G)
                           for x, y in combinations(H, 2))
                for H, Opp in ((F, G), (G, F)):
                    for cover in minimal_covers(H):
                        priv = [x - frozenset.union(*(y for y in cover if y != x))
                                for x in cover]
                        assert not all(any(t <= z for z in Opp) for t in priv)
                controls += 1
    assert (cases, surviving, controls) == (1620, 360, 360)
    print(f'attachment cases={cases}; surviving={surviving}; '
          f'admissible single-mask extensions={extensions}; controls={controls}')

    # The binary-sixteen implication: each of p,q,r is at most 5.
    assert not any(p*r <= 16 and q*r <= 16 for p, q, r in
                   product(range(3, 17, 2), repeat=3) if len({p, q, r}) == 3)
    print('All exact finite support and arithmetic checks passed.')


if __name__ == '__main__':
    main()
