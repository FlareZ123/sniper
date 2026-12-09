#!/usr/bin/env python3
"""Exact finite lower bound for saturated rank-two rank-three gap regions.

For marker M=b^i a b^j, t=i+j, and rank-two exteriors left[s],right[s],
the allowed rank-three internal gap pairs are
    (v >= t or u < j + left[v]) and
    (u >= t or v < i + right[u]),
where left[v], right[u] are used only below t.

The allowed set is a finite boundary set together with the full quadrant
u,v >= t.  The first E points, E=sum(left)+sum(right), can therefore be
found by a finite enumeration: include the boundary points and the first E
quadrant diagonals, then take the E smallest by u+v.
"""


def allowed(t, i, left, right, u, v):
    j = t - i
    return ((v >= t or u < j + left[v]) and
            (u >= t or v < i + right[u]))


def min_sum_allowed(t, i, left, right):
    if len(left) != t or len(right) != t:
        raise ValueError("left and right must have length t")
    if not (0 <= i <= t):
        raise ValueError("i must lie in [0,t]")
    E = sum(left) + sum(right)
    if E == 0:
        return 0, []

    j = t - i
    boundary = set()

    # Rows with v<t: first condition bounds u; the second is checked when u<t.
    for v in range(t):
        for u in range(j + left[v]):
            if u >= t or v < i + right[u]:
                boundary.add((u, v))

    # Columns with u<t: second condition bounds v; the first is checked when v<t.
    for u in range(t):
        for v in range(i + right[u]):
            if v >= t or u < j + left[v]:
                boundary.add((u, v))

    points = list(boundary)

    # The quadrant u,v>=t has at least E points among diagonals d=0,...,E-1.
    for d in range(E):
        for du in range(d + 1):
            u = t + du
            v = t + d - du
            points.append((u, v))

    points = sorted(set(points), key=lambda p: (p[0] + p[1], p[0], p[1]))
    chosen = points[:E]
    if len(chosen) != E:
        raise AssertionError("finite candidate set did not contain E points")
    if any(not allowed(t, i, left, right, u, v) for u, v in chosen):
        raise AssertionError("enumerator produced a forbidden gap pair")
    return sum(u + v for u, v in chosen), chosen


def brute_min(t, i, left, right):
    E = sum(left) + sum(right)
    if E == 0:
        return 0
    bound = 2 * t + E + max(left + right, default=0) + 2
    pts = [(u, v) for u in range(bound + 1) for v in range(bound + 1)
           if allowed(t, i, left, right, u, v)]
    pts.sort(key=lambda p: (p[0] + p[1], p[0], p[1]))
    return sum(u + v for u, v in pts[:E])


def self_test():
    from itertools import product
    cases = 0
    for t in range(1, 5):
        for i in range(t + 1):
            for vals in product(range(3), repeat=2 * t):
                left, right = list(vals[:t]), list(vals[t:])
                E = sum(left) + sum(right)
                if E > 5:
                    continue
                got, _ = min_sum_allowed(t, i, left, right)
                want = brute_min(t, i, left, right)
                if got != want:
                    raise AssertionError((t, i, left, right, got, want))
                cases += 1
    print(f"finite-region enumeration passed {cases} small cases")


if __name__ == "__main__":
    self_test()
