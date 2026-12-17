#!/usr/bin/env python3
"""Independent exhaustive replay of the rank-three one-step stock lemma.

The state variables are counts of free rank-one, rank-two, and rank-three
leaves at one depth. A rank-three pair pays one rank-two unit. For V>0,
the greedy rule spends rank-three pairs first, then rank-two leaves, then
the minimum number of rank-one leaves. The V=0 branch is the exceptional
axis-only state from the analytic frontier (H is necessarily 0 or 1).
"""

def greedy(H, V, W, c):
    y = min(c, W // 2)
    r = c - y
    if V == 0:
        if H > 1:
            raise ValueError("V=0 frontier state must have H in {0,1}")
        allowed = [yy for yy in range(min(c, W // 2) + 1)
                   if c - yy in ({0, 2} if H else {0})]
        if not allowed:
            return None
        y = max(allowed)
        r = c - y
        x1 = r // 2
        x2 = 0
    else:
        x1 = 0 if r <= V else (r - V + 1) // 2
        x2 = r - 2 * x1
    if x1 > H or x2 > V:
        return None
    return y, x1, x2


def all_allocations(H, V, W, c):
    for y in range(min(c, W // 2) + 1):
        r = c - y
        for x1 in range(H + 1):
            for x2 in range(V + 1):
                if 2*x1 + x2 == r:
                    yield y, x1, x2


def main():
    checked = 0
    feasible = 0
    for H in range(0, 11):
        for V in range(0, 11):
            if V == 0 and H > 1:
                continue
            for W in range(0, 13):
                for c in range(0, 2*H + V + W//2 + 2):
                    allocations = list(all_allocations(H, V, W, c))
                    got = greedy(H, V, W, c)
                    assert (got is not None) == bool(allocations), (
                        H, V, W, c, got, allocations)
                    if got is not None:
                        feasible += 1
                        y, x1, x2 = got
                        # Maximize retained low-rank stock, then rank-one stock.
                        score = (2*(H-x1) + (V-x2), H-x1)
                        best = max((2*(H-a1)+(V-a2), H-a1)
                                   for _, a1, a2 in allocations)
                        assert score == best, (H, V, W, c, got, best)
                        assert 2*x1 + x2 + y == c
                        assert 2*y <= W and x1 <= H and x2 <= V
                    checked += 1
    print(f"PASS: {checked} exact states, {feasible} feasible; "
          "greedy lexicographic stock optimum")


if __name__ == "__main__":
    main()
