#!/usr/bin/env python3
"""Exact pathwidth census for Markström's order-24 and order-26 graph6 lists.

No third-party packages are required. Pathwidth is computed as vertex
separation: the maximum, over prefixes of an ordering, of the number of
processed vertices with a neighbor outside the prefix. For each threshold k,
BFS explores every subset reachable while all prefix boundaries are <= k.
"""
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def read_graph6(path):
    return [line.strip() for line in path.read_text().splitlines()
            if line.strip() and not line.lstrip().startswith("#")]


def decode_graph6(s):
    n = ord(s[0]) - 63
    expected = 1 + (n * (n - 1) // 2 + 5) // 6
    if n < 1 or len(s) != expected:
        raise ValueError(f"invalid graph6 record: {s!r}")
    adj = [0] * n
    for j in range(1, n):
        for i in range(j):
            k = j * (j - 1) // 2 + i
            bit = ((ord(s[1 + k // 6]) - 63) >> (5 - k % 6)) & 1
            if bit:
                adj[i] |= 1 << j
                adj[j] |= 1 << i
    return adj


def is_connected(adj):
    full = (1 << len(adj)) - 1
    reached = 1
    while True:
        expanded = reached
        for v, neighbors in enumerate(adj):
            if (reached >> v) & 1:
                expanded |= neighbors
        if expanded == reached:
            return reached == full
        reached = expanded


def has_cycle(adj, length):
    """Exact simple-cycle test; start is the least-labelled cycle vertex."""
    n = len(adj)
    for start in range(n):
        root = 1 << start
        greater = ((1 << n) - 1) ^ ((1 << (start + 1)) - 1)

        def dfs(v, used, left):
            if left == 0:
                return bool(adj[v] & root)
            choices = adj[v] & greater & ~used
            while choices:
                bit = choices & -choices
                choices ^= bit
                if dfs(bit.bit_length() - 1, used | bit, left - 1):
                    return True
            return False

        if dfs(start, root, length - 1):
            return True
    return False


def extend_boundary(mask, boundary_size, vertex_bit, adj, full):
    """Update |boundary(S)| when one vertex is added to S."""
    new_mask = mask | vertex_bit
    v = vertex_bit.bit_length() - 1
    new_size = boundary_size + bool(adj[v] & (full ^ new_mask))
    old_neighbors = adj[v] & mask
    while old_neighbors:
        bit = old_neighbors & -old_neighbors
        old_neighbors ^= bit
        u = bit.bit_length() - 1
        # u was a boundary vertex because v was outside; it ceases to be one
        # exactly when all its neighbors now lie in the enlarged prefix.
        if adj[u] & (full ^ new_mask) == 0:
            new_size -= 1
    return new_mask, new_size


def threshold_search(adj, k, want_order=False):
    """Return reachability, explored-state count, and an ordering if found."""
    n = len(adj)
    full = (1 << n) - 1
    seen = {0}
    queue = [(0, 0)]
    parent = {} if want_order else None
    head = 0

    while head < len(queue):
        mask, bsize = queue[head]
        head += 1
        if mask == full:
            break
        available = full ^ mask
        while available:
            bit = available & -available
            available ^= bit
            nxt, nb = extend_boundary(mask, bsize, bit, adj, full)
            if nb > k or nxt in seen:
                continue
            seen.add(nxt)
            if want_order:
                parent[nxt] = mask
            queue.append((nxt, nb))
            if nxt == full:
                break

    if full not in seen:
        return False, len(seen), None

    if not want_order:
        return True, len(seen), None
    order = []
    cur = full
    while cur:
        prev = parent[cur]
        order.append((cur ^ prev).bit_length() - 1)
        cur = prev
    order.reverse()
    return True, len(seen), order


def boundary_profile(adj, order):
    full = (1 << len(adj)) - 1
    mask = 0
    profile = []
    for v in order:
        mask |= 1 << v
        count = sum(1 for u, neighbors in enumerate(adj)
                    if ((mask >> u) & 1) and (neighbors & (full ^ mask)))
        profile.append(count)
    return profile


def exact_pathwidth(adj):
    # The census is expected to start at width five. The width-four search is
    # retained explicitly as the lower-bound check for the research question.
    ok4, states4, _ = threshold_search(adj, 4)
    if ok4:
        raise AssertionError("unexpected pathwidth-at-most-four example")
    ok5, states5, order5 = threshold_search(adj, 5, want_order=True)
    if ok5:
        return 5, states4, states5, order5
    ok6, states6, order6 = threshold_search(adj, 6, want_order=True)
    if not ok6:
        raise AssertionError("pathwidth exceeded the checked range")
    return 6, states4, states5, order6


def verify_graph(adj):
    n = len(adj)
    if any(x.bit_count() != 3 for x in adj):
        raise AssertionError("graph is not cubic")
    if not is_connected(adj):
        raise AssertionError("graph is disconnected")
    if has_cycle(adj, 4) or has_cycle(adj, 8):
        raise AssertionError("input unexpectedly contains C4 or C8")
    if not has_cycle(adj, 16):
        raise AssertionError("input unexpectedly lacks C16")


def main():
    inputs = [
        ("n=24", ROOT / "resources" / "markstrom_order24.g6", [5, 5, 6, 6]),
        ("n=26", ROOT / "resources" / "markstrom_order26.g6",
         [5, 5, 6, 6, 5, 5, 6, 5, 6, 5, 5, 6, 6, 6, 6, 6, 6, 5, 6, 6, 6, 6, 6]),
    ]
    distribution = Counter()
    total = 0
    for label, path, expected in inputs:
        records = read_graph6(path)
        if len(records) != len(expected):
            raise AssertionError(f"{label}: expected {len(expected)} records, got {len(records)}")
        for i, record in enumerate(records, 1):
            adj = decode_graph6(record)
            verify_graph(adj)
            pw, states4, states5, order = exact_pathwidth(adj)
            profile = boundary_profile(adj, order)
            if pw != expected[i - 1] or max(profile) != pw:
                raise AssertionError(f"{label} graph {i}: incorrect pathwidth witness")
            distribution[(label, pw)] += 1
            total += 1
            print(f"{label} graph {i:02d}: pw={pw}; "
                  f"states(width 4)={states4}; states(width 5)={states5}; "
                  f"ordering={order}; boundary={profile}")
    print(f"Verified {total} connected cubic graphs; exact pathwidth distribution:")
    for key in sorted(distribution):
        print(f"  {key[0]}, width {key[1]}: {distribution[key]}")
    print("Every input avoids C4 and C8 and contains C16.")


if __name__ == "__main__":
    main()
