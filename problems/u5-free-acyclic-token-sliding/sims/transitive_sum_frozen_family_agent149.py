#!/usr/bin/env python3
"""Exhaustive regression for the U5-free frozen transitive-sum family."""
from itertools import combinations, permutations

H_ARCS = {
    (0, 2), (1, 0), (1, 2), (2, 3), (2, 4),
    (3, 0), (3, 1), (4, 0), (4, 1), (4, 3),
    (5, 0), (5, 1), (5, 2), (5, 3), (5, 4),
}
B = frozenset((2, 3, 4, 5))
S = frozenset((0, 1, 3, 4, 5))


def make_out(n, arcs):
    out = [0] * n
    for u, v in arcs:
        out[u] |= 1 << v
    return tuple(out)


def arc(out, u, v):
    return bool((out[u] >> v) & 1)


def transitive(out, vertices):
    return all(
        not (
            (arc(out, a, b) and arc(out, b, c) and arc(out, c, a))
            or (arc(out, a, c) and arc(out, c, b) and arc(out, b, a))
        )
        for a, b, c in combinations(vertices, 3)
    )


def u5_out():
    arcs = {
        (i, j) for i in range(5) for j in range(5)
        if i != j and (j - i) % 5 in (1, 2)
    }
    arcs.remove((0, 1))
    arcs.add((1, 0))
    return make_out(5, arcs)


def is_u5(out, vertices, target):
    return any(
        all(
            arc(out, vertices[p[i]], vertices[p[j]]) == arc(target, i, j)
            for i in range(5) for j in range(5) if i != j
        )
        for p in permutations(range(5))
    )


def slides(out, state):
    state = frozenset(state)
    result = []
    for u in state:
        for v in range(len(out)):
            if v not in state and arc(out, u, v):
                nxt = (state - {u}) | {v}
                if transitive(out, nxt):
                    result.append((u, v, frozenset(nxt)))
    return result


def family(m):
    # The quotient is the transitive order K1 -> H1 -> ... -> Hm.
    n = 1 + 6 * m
    arcs = [(0, v) for v in range(1, n)]
    for i in range(m):
        off = 1 + 6 * i
        arcs.extend((off + u, off + v) for u, v in H_ARCS)
        for j in range(i + 1, m):
            other = 1 + 6 * j
            arcs.extend((off + u, other + v) for u in range(6) for v in range(6))
    return make_out(n, arcs)


def main():
    h = make_out(6, H_ARCS)
    target = u5_out()
    assert len(H_ARCS) == 15
    assert all(arc(h, u, v) ^ arc(h, v, u)
               for u in range(6) for v in range(u + 1, 6))
    assert transitive(h, B)
    assert not any(transitive(h, B | {v}) for v in set(range(6)) - B)
    assert slides(h, B) == []
    assert transitive(h, S) and len(S) == 5
    assert all(not is_u5(h, x, target) for x in combinations(range(6), 5))

    for m in (1, 2, 3):
        out = family(m)
        n, k = len(out), 4 * m + 1
        frozen = {0} | {1 + 6 * i + x for i in range(m) for x in B}
        alternate = {1 + x for x in S} | {
            1 + 6 * i + x for i in range(1, m) for x in B
        }
        assert len(frozen) == len(alternate) == k and frozen != alternate
        assert transitive(out, frozen) and transitive(out, alternate)
        assert slides(out, frozen) == []
        five_sets = list(combinations(range(n), 5))
        assert all(not is_u5(out, x, target) for x in five_sets)
        states = [x for x in combinations(range(n), k) if transitive(out, x)]
        state_set = set(map(frozenset, states))
        assert frozen in state_set and alternate in state_set
        print(
            f"m={m}: n={n}, k={k}, transitive states={len(states)}, "
            f"U5 checks={len(five_sets)}, frozen outdegree=0"
        )

    print("PASS: K1 -> H1 -> ... -> Hm is U5-free and TS_(4m+1) is non-strong for m=1,2,3")


if __name__ == "__main__":
    main()
