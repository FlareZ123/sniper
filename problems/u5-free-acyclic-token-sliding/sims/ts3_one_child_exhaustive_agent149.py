#!/usr/bin/env python3
"""Exhaustive one-child C3 substitution regression for TS_3."""
from itertools import combinations, permutations


def out_from_mask(n, mask):
    out = [0] * n
    bit = 0
    for i in range(n):
        for j in range(i + 1, n):
            if (mask >> bit) & 1:
                out[i] |= 1 << j
            else:
                out[j] |= 1 << i
            bit += 1
    return out


def arc(out, i, j):
    return (out[i] >> j) & 1


def transitive(out, vertices):
    for a, b, c in combinations(vertices, 3):
        if (arc(out, a, b) and arc(out, b, c) and arc(out, c, a)) or (
            arc(out, a, c) and arc(out, c, b) and arc(out, b, a)
        ):
            return False
    return True


def u5_out():
    arcs = {
        (i, j) for i in range(5) for j in range(5)
        if i != j and (j - i) % 5 in (1, 2)
    }
    arcs.remove((0, 1))
    arcs.add((1, 0))
    out = [0] * 5
    for i, j in arcs:
        out[i] |= 1 << j
    return out


U5 = u5_out()


def is_u5(out, vertices):
    return any(
        all(
            arc(out, vertices[p[i]], vertices[p[j]]) == arc(U5, i, j)
            for i in range(5) for j in range(5) if i != j
        )
        for p in permutations(range(5))
    )


def u5_free(out):
    return all(
        not is_u5(out, S)
        for S in combinations(range(len(out)), 5)
    )


def strong_ts3(out):
    states = [S for S in combinations(range(len(out)), 3) if transitive(out, S)]
    if not states:
        return False, 0
    index = {S: i for i, S in enumerate(states)}
    graph = [[] for _ in states]
    reverse = [[] for _ in states]
    for i, S in enumerate(states):
        for u in S:
            for v in range(len(out)):
                if v in S or not arc(out, u, v):
                    continue
                target = tuple(sorted((set(S) - {u}) | {v}))
                if target in index:
                    j = index[target]
                    graph[i].append(j)
                    reverse[j].append(i)

    def reaches_all(adj):
        seen = {0}
        queue = [0]
        for x in queue:
            for y in adj[x]:
                if y not in seen:
                    seen.add(y)
                    queue.append(y)
        return len(seen) == len(states)

    return reaches_all(graph) and reaches_all(reverse), len(states)


def parent(H):
    n = 6 + len(H)
    arcs = [(0, 1), (0, 2), (1, 2), (3, 4), (3, 5), (4, 5)]
    # Quotient A -> B -> C -> A; A and B are transitive 3-vertex children.
    for a in range(3):
        for b in range(3):
            arcs.append((a, 3 + b))
            arcs.append((6 + b, a))
        for c in range(len(H)):
            arcs.append((3 + a, 6 + c))
            arcs.append((6 + c, a))
    for i in range(len(H)):
        for j in range(i + 1, len(H)):
            arcs.append((6 + i, 6 + j) if arc(H, i, j) else (6 + j, 6 + i))
    out = [0] * n
    for u, v in arcs:
        out[u] |= 1 << v
    return out


def main():
    for n, expected in ((4, 64), (5, 904)):
        eligible = 0
        total = 1 << (n * (n - 1) // 2)
        for mask in range(total):
            H = out_from_mask(n, mask)
            if not u5_free(H):
                continue
            alpha = max(
                k for k in range(n + 1)
                if any(transitive(H, S) for S in combinations(range(n), k))
            )
            if alpha < 3:
                continue
            eligible += 1
            ok, _ = strong_ts3(parent(H))
            assert ok, (n, mask, alpha)
        assert eligible == expected, (n, eligible, expected)
        print(f"child order {n}: {eligible} U5-free children with alpha>=3; all parents TS3-strong")
    print("PASS: all 968 one-child C3 substitutions tested")


if __name__ == "__main__":
    main()
