"""Exact finite certificate for Borg's fixed-deficit-two case, no dependencies."""
from collections import Counter


def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for a in range(lo, n + 1):
            for tail in partitions(n - a, a):
                yield (a,) + tail


def shared(x, y):
    return sum((Counter(x) & Counter(y)).values())


def distance(x, y):
    # Pad the positive excess partitions to any common length >= max(len(x), len(y)).
    return max(len(x), len(y)) - shared(x, y)


def adjacency(parts, r):
    adj = [0] * len(parts)
    for i, a in enumerate(parts):
        for j in range(i):
            if distance(a, parts[j]) <= r:
                adj[i] |= 1 << j
                adj[j] |= 1 << i
    return adj


def clique_of_size(adj, need, mask):
    # Every clique is represented uniquely by its increasing vertex sequence.
    # Choose the least vertex, recurse on adjacent larger vertices, or omit it.
    if need == 0:
        return ()
    while mask.bit_count() >= need:
        bit = mask & -mask
        v = bit.bit_length() - 1
        mask ^= bit
        rest = clique_of_size(adj, need - 1, mask & adj[v])
        if rest is not None:
            return (v,) + rest
    return None


def main():
    expected = [1, 1, 2, 2, 3, 4, 4, 4, 5, 5, 6, 6, 7, 7]
    for m, bound in enumerate(expected):
        p = list(partitions(m))
        adj = adjacency(p, 2)
        all_vertices = (1 << len(p)) - 1
        assert clique_of_size(adj, bound + 1, all_vertices) is None
        # All lower bounds work for every k >= 3, not just for the full graph.
        short = sum(1 << i for i, a in enumerate(p) if len(a) <= 3)
        witness = clique_of_size(adj, bound, short)
        assert witness is not None
        assert all(distance(p[i], p[j]) <= 2 for i in witness for j in witness)
        print(m, len(p), bound, [p[i] for i in witness])
    print('PASS: all 14 untruncated excess graphs; all lower witnesses have <= 3 parts')


if __name__ == '__main__':
    main()
