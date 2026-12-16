#!/usr/bin/env python3
"""Exact 3-colouring DP for one-sided grounded-L representations.

For distinct ground coordinates x_i, right endpoints r_i>x_i and heights h_i,
vertices i<j are adjacent iff r[i] >= x[j] and the selected height comparison
holds. Reflecting the vertical axis switches the comparison direction.
The DP sweeps x and stores colours on active projections [x_i,r_i].
"""
from itertools import product
from random import Random


def grounded_edges(x, r, h, earlier_higher=True):
    n = len(x)
    assert len(r) == len(h) == n
    assert len(set(x)) == n, "ground coordinates must be distinct"
    assert all(x[i] < r[i] for i in range(n)), "nondegenerate horizontal arms required"
    order = sorted(range(n), key=lambda i: x[i])
    edges = set()
    for p, i in enumerate(order):
        for j in order[p + 1:]:
            height_ok = h[i] >= h[j] if earlier_higher else h[i] <= h[j]
            if r[i] >= x[j] and height_ok:
                edges.add((min(i, j), max(i, j)))
    return edges


def pathwidth_3color(x, r, h, earlier_higher=True):
    """Return (is_3_colorable, maximum active width, maximum state count)."""
    edges = grounded_edges(x, r, h, earlier_higher)
    active, states = [], {()}
    max_width = max_states = 0
    events = {}
    for i in range(len(x)):
        events.setdefault(x[i], [[], []])[0].append(i)
        events.setdefault(r[i], [[], []])[1].append(i)

    for coord in sorted(events):
        starts, ends = events[coord]
        # Starts before ends implements closed-segment endpoint contact.
        for v in starts:
            new_states = set()
            for state in states:
                for color in range(3):
                    if all(cu != color or (min(u, v), max(u, v)) not in edges
                           for u, cu in zip(active, state)):
                        new_states.add(state + (color,))
            states = new_states
            active.append(v)
            max_width = max(max_width, len(active))
            max_states = max(max_states, len(states))
            if not states:
                return False, max_width, max_states
        for v in ends:
            pos = active.index(v)
            states = {s[:pos] + s[pos + 1:] for s in states}
            active.pop(pos)
            max_states = max(max_states, len(states))
    return bool(states), max_width, max_states


def brute_3color(x, r, h, earlier_higher=True):
    n = len(x)
    edges = grounded_edges(x, r, h, earlier_higher)
    return any(all(colors[i] != colors[j] for i, j in edges)
               for colors in product(range(3), repeat=n))


def regression(seed=143, trials=1000):
    for direction in (True, False):
        assert pathwidth_3color([0,1,2,3], [4,4,4,4], [4,3,2,1], direction)[0] is False
        assert pathwidth_3color([0,1,2,3], [4,4,4,4], [1,2,3,4], direction)[0] is True
        assert pathwidth_3color([0,1,2,3], [1,2,3,4], [4,3,2,1], direction)[0] is True
    rng = Random(seed)
    for _ in range(trials):
        n = rng.randrange(1, 10)
        x = list(range(n))
        r = [rng.randrange(i + 1, n + 1) for i in range(n)]
        h = [rng.randrange(1, n + 1) for _ in range(n)]
        direction = bool(rng.randrange(2))
        dp = pathwidth_3color(x, r, h, direction)[0]
        brute = brute_3color(x, r, h, direction)
        assert dp == brute, (x, r, h, direction, dp, brute)
    print(f"PASS {trials} random representations against exhaustive 3^n colouring")


if __name__ == "__main__":
    regression()
