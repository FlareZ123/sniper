"""Anchor-order independent-left and strong induced matching widths.

Self-contained reference implementation; uses the exact strict grounded-L graph.
Run `python anchor_width.py` for seeded exhaustive checks.
"""
from itertools import combinations
from random import Random


def graph(shapes):
    n = len(shapes)
    assert all(shapes[i][0] < shapes[i + 1][0] for i in range(n - 1))
    assert all(x < r for x, r, h in shapes)
    assert len({h for x, r, h in shapes}) == n
    adj = [0] * n
    edges = []
    for i, (x, r, h) in enumerate(shapes):
        for j in range(i + 1, n):
            X, R, H = shapes[j]
            if X < r and h < H:
                adj[i] |= 1 << j
                adj[j] |= 1 << i
                edges.append((i, j))
    return adj, edges


def chain_width(shapes, strong=False):
    """Quadratic-in-edges reference DP, globally over all prefix cuts."""
    _, edges = graph(shapes)
    edges.sort(key=lambda e: shapes[e[1]][0])
    dp = [1] * len(edges)
    prev = [-1] * len(edges)
    for j, (c, d) in enumerate(edges):
        xc, _, hc = shapes[c]
        xd = shapes[d][0]
        for i in range(j):
            a, b = edges[i]
            xa, ra, _ = shapes[a]
            _, rb, hb = shapes[b]
            if (xc < xa and ra <= xd and hb <= hc
                    and (not strong or rb <= xd) and dp[i] + 1 > dp[j]):
                dp[j] = dp[i] + 1
                prev[j] = i
    if not dp:
        return 0, []
    j = max(range(len(dp)), key=dp.__getitem__)
    length = dp[j]
    chain = []
    while j != -1:
        chain.append(edges[j])
        j = prev[j]
    return length, chain[::-1]


def brute_width(shapes, strong=False):
    adj, edges = graph(shapes)
    best = 0
    for t in range(len(shapes) - 1):
        cand = [(a, b) for a, b in edges if a <= t < b]
        def ok(e, f):
            a, b = e
            c, d = f
            return (a != c and b != d and not (adj[a] >> c & 1)
                    and not (adj[a] >> d & 1) and not (adj[c] >> b & 1)
                    and (not strong or not (adj[b] >> d & 1)))
        def visit(cand, size):
            nonlocal best
            best = max(best, size)
            if size + len(cand) <= best:
                return
            for i, e in enumerate(cand):
                visit([f for f in cand[i + 1:] if ok(e, f)], size + 1)
        visit(cand, 0)
    return best


def bipartite(adj, mask):
    unseen = mask
    while unseen:
        root = unseen & -unseen
        todo = root
        A = root
        B = 0
        unseen ^= root
        while todo:
            bit = todo & -todo
            todo ^= bit
            u = bit.bit_length() - 1
            same = A if bit & A else B
            if adj[u] & same:
                return False
            new = adj[u] & unseen
            unseen ^= new
            todo |= new
            if bit & A:
                B |= new
            else:
                A |= new
    return True


def list3(shapes, lists, prune=True):
    """Lists are bit masks (1, 2, 4), allowed zero. Returns feasibility."""
    n = len(shapes)
    adj, _ = graph(shapes)
    states = {(0, 0, 0)}
    max_states = 1
    suffix = (1 << n) - 1
    for u in range(n):
        bit = 1 << u
        suffix ^= bit
        nxt = set()
        for state in states:
            for c in range(3):
                if lists[u] >> c & 1 and not (state[c] & bit):
                    T = tuple((S | (adj[u] if c == d else 0)) & suffix
                              for d, S in enumerate(state))
                    if not prune or all(bipartite(adj, S) for S in T):
                        nxt.add(T)
        states = nxt
        max_states = max(max_states, len(states))
        if not states:
            return False, max_states
    return True, max_states


def brute_color(shapes, lists):
    adj, _ = graph(shapes)
    def dfs(i, colors):
        if i == len(shapes):
            return True
        for c in range(3):
            if lists[i] >> c & 1 and not (adj[i] & colors[c]):
                cs = colors[:]
                cs[c] |= 1 << i
                if dfs(i+1, cs):
                    return True
        return False
    return dfs(0, [0, 0, 0])


def run_tests():
    rng = Random(8402)
    tests = 0
    for n in range(1, 10):
        for _ in range(350):
            heights = rng.sample(range(1, n+1), n)
            # Even anchors and odd endpoints eliminate endpoint equality.
            shapes = [(2*i, rng.randrange(2*i+1, 2*n+2, 2), heights[i])
                      for i in range(n)]
            w, _ = chain_width(shapes)
            s, _ = chain_width(shapes, True)
            assert w == brute_width(shapes)
            assert s == brute_width(shapes, True)
            lists = [rng.randrange(8) for _ in range(n)]
            expected = brute_color(shapes, lists)
            assert list3(shapes, lists)[0] == expected
            assert list3(shapes, lists, False)[0] == expected
            if expected:
                assert w <= 3*s
            tests += 1
    for m in range(1, 13):
        # Two nonadjacent universal-to-matching hubs, hence 2-connected.
        shapes = [(-4, 10*m, -1), (-2, 10*m, -2)]
        for i in range(1, m+1):
            x = m+3*i
            shapes += [(m-i, x+1, 2*i), (x, x+1, 2*i+1)]
        shapes.sort()
        adj, _ = graph(shapes)
        assert chain_width(shapes)[0] == m
        assert chain_width(shapes, True)[0] == m
        assert all((adj[j] & 3) == 3 for j in range(2, 2*m+2))
        assert list3(shapes, [1,1]+[6]*(2*m))[0]
    print(f"PASS: {tests} random exact width/color comparisons; 12 hub-matching instances")

if __name__ == '__main__':
    run_tests()
