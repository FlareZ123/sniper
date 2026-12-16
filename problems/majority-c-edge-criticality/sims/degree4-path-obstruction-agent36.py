"""Exact subset-partition certificates for degree-four majority C-critical graphs.
Python 3.10+; no third-party dependencies. Leaves are represented by counts.
"""
from functools import lru_cache


def value(n, edges, leaf_counts, deletion=None):
    adj = [0] * n
    leaves = list(leaf_counts)
    extra = 0
    if deletion is not None and deletion[1] >= n:
        leaves[deletion[0]] -= 1
        extra = 1  # deleted pendant edge creates an isolated vertex
    for u, v in edges:
        if deletion == (u, v):
            continue
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    req = [(adj[i].bit_count() + leaves[i] + 1) // 2 - leaves[i]
           for i in range(n)]
    by_anchor = [[] for _ in range(n)]
    for mask in range(1, 1 << n):
        x = mask
        while x:
            bit = x & -x
            v = bit.bit_length() - 1
            if (adj[v] & mask).bit_count() < req[v]:
                break
            x ^= bit
        if x:
            continue
        reach = mask & -mask
        todo = reach
        while todo:
            bit = todo & -todo
            todo ^= bit
            new = adj[bit.bit_length() - 1] & mask & ~reach
            reach |= new
            todo |= new
        if reach == mask:
            by_anchor[(mask & -mask).bit_length() - 1].append(mask)

    @lru_cache(None)
    def dp(mask):
        if not mask:
            return 0
        ans = -n
        for s in by_anchor[(mask & -mask).bit_length() - 1]:
            if s & mask == s:
                ans = max(ans, 1 + dp(mask ^ s))
        return ans

    return dp((1 << n) - 1) + extra


def witness25():
    # 0..2 triangle, 3 centre, 4..6 intermediate hubs,
    # 7..9 terminal hubs, 10..15 ports; one leaf at each intermediate and port.
    n = 16
    edges = [(0, 1), (1, 2), (2, 0)]
    for i in range(3):
        edges.extend([(3, 4+i), (4+i, 7+i), (i, 10+2*i), (i, 11+2*i),
                      (7+i, 10+2*i), (7+i, 11+2*i)])
    leaves = [int(4 <= i <= 6 or 10 <= i <= 15) for i in range(n)]
    return n, edges, leaves


def small_triangle(pairs, hub_edge):
    # All possible graphs at order 11 after the structural restrictions.
    n = 11
    edges = [(0, 1), (1, 2), (2, 0)]
    for i in range(3):
        x, y = 3+2*i, 4+2*i
        edges.extend([(i, x), (i, y)])
        if i < pairs:
            edges.extend([(x, y), (x, 9), (y, 10)])
        else:
            edges.extend([(x, 9), (x, 10), (y, 9), (y, 10)])
    if hub_edge:
        edges.append((9, 10))
    return n, edges, [0]*n


if __name__ == '__main__':
    n, edges, leaves = witness25()
    m = value(n, edges, leaves)
    vals = [value(n, edges, leaves, e) for e in edges]
    pendant = [value(n, edges, leaves, (v, n+j))
               for j, v in enumerate(i for i in range(n) if leaves[i])]
    assert m == 5 and vals == [4]*3 + [6]*18 and pendant == [6]*9
    print('order', n+sum(leaves), 'size', len(edges)+sum(leaves), 'M', m)
    print('core-deletion', vals, 'pendant-deletion', pendant)
    for p, h, expected in [(2, False, 3), (3, False, 2), (3, True, 3)]:
        n, edges, leaves = small_triangle(p, h)
        m = value(n, edges, leaves)
        assert m == expected
        assert value(n, edges, leaves, (0, 1)) == m
        print('order11', p, h, 'M', m, 'triangle edge neutral')
