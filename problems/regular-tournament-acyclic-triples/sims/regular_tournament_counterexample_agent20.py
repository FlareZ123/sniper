#!/usr/bin/env python3
"""Exact certificate for a regular-tournament R_3 counterexample and blow-up theorem.

The order-nine example is a cyclic 3-block blow-up. This script checks its
regularity, enumerates every transitive triple and legal directed slide,
verifies the six 9-state SCCs and their condensation, and exhausts all
regular tournaments of orders 5 and 7 to establish minimality of the example.
It also tests cyclic-C3 blow-ups of all order-five regular quotients and 100
deterministic order-seven quotients. Standard library only; exact finite data.
"""
from itertools import combinations

A, B, C = range(3)
BLOCKS = (A, B, C)
N = 9


def block(v):
    return v // 3


def within(v):
    return v % 3


def beats(u, v):
    bu, bv = block(u), block(v)
    if bu == bv:
        return (within(v) - within(u)) % 3 == 1
    return (bv - bu) % 3 == 1


def blowup_tournament():
    return [{v for v in range(N) if v != u and beats(u, v)}
            for u in range(N)]


def blowup_of_quotient(qout):
    """Replace each quotient vertex by a directed 3-cycle."""
    k = len(qout)
    n = 3 * k

    def qbeats(u, v):
        bu, iu = divmod(u, 3)
        bv, iv = divmod(v, 3)
        if bu == bv:
            return (iv - iu) % 3 == 1
        return bv in qout[bu]

    return [{v for v in range(n) if v != u and qbeats(u, v)}
            for u in range(n)]


def transitive(S, out):
    return any(all(v in out[u] for v in S if v != u) for u in S)


def states_and_moves(out):
    states = [S for S in combinations(range(len(out)), 3) if transitive(S, out)]
    state_set = set(states)
    adj = {S: [] for S in states}
    radj = {S: [] for S in states}
    for S in states:
        occ = set(S)
        for u in S:
            for v in out[u] - occ:
                T = tuple(sorted((occ - {u}) | {v}))
                if T in state_set:
                    adj[S].append(T)
                    radj[T].append(S)
    return states, adj, radj


def kind(S):
    counts = [sum(block(v) == d for v in S) for d in BLOCKS]
    double = next(d for d in BLOCKS if counts[d] == 2)
    single = next(d for d in BLOCKS if counts[d] == 1)
    assert sorted(counts) == [0, 1, 2]
    return double, single


def reachable(root, graph):
    seen, todo = {root}, [root]
    while todo:
        x = todo.pop()
        for y in graph[x]:
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen


def check_blowup_counterexample():
    out = blowup_tournament()
    assert all(len(out[v]) == 4 for v in range(N))
    states, adj, radj = states_and_moves(out)
    assert len(states) == 54
    assert sum(map(len, adj.values())) == 297

    classes = {(d, s): [T for T in states if kind(T) == (d, s)]
               for d in BLOCKS for s in BLOCKS if d != s}
    assert all(len(members) == 9 for members in classes.values())

    # Each class is internally strongly connected: the pair in the double
    # block cycles through its three 2-subsets; the singleton cycles too.
    for key, members in classes.items():
        member_set = set(members)
        inside = {S: [T for T in adj[S] if T in member_set] for S in members}
        reverse = {S: [] for S in members}
        for S in members:
            for T in inside[S]:
                reverse[T].append(S)
        assert len(reachable(members[0], inside)) == 9, key
        assert len(reachable(members[0], reverse)) == 9, key

    sources = {(A, B), (B, C), (C, A)}
    sinks = {(B, A), (C, B), (A, C)}
    cross = set()
    for S in states:
        for T in adj[S]:
            if kind(S) != kind(T):
                cross.add((kind(S), kind(T)))
                assert kind(S) in sources and kind(T) in sinks
    expected = {
        ((A, B), (B, A)), ((A, B), (A, C)),
        ((B, C), (C, B)), ((B, C), (B, A)),
        ((C, A), (A, C)), ((C, A), (C, B)),
    }
    assert cross == expected
    assert all(not any(kind(T) != sink for S in classes[sink] for T in adj[S])
               for sink in sinks)
    assert len(reachable(classes[(A, B)][0], adj)) < len(states)
    print("PASS order-9 blow-up: regular degree 4, 54 transitive triples")
    print("PASS six SCCs of size 9; exactly six source-to-sink class transitions")
    print("PASS explicit sink SCCs prove R_3(T) is not strongly connected")


def all_regular_tournaments(n):
    pairs = list(combinations(range(n), 2))
    m = (n - 1) // 2
    for mask in range(1 << len(pairs)):
        out = [set() for _ in range(n)]
        for bit, (u, v) in enumerate(pairs):
            if (mask >> bit) & 1:
                out[u].add(v)
            else:
                out[v].add(u)
        if all(len(out[v]) == m for v in range(n)):
            yield out


def check_small_orders():
    for n, expected in ((5, 24), (7, 2640)):
        count = states_count = 0
        for out in all_regular_tournaments(n):
            states, adj, radj = states_and_moves(out)
            assert states
            assert len(reachable(states[0], adj)) == len(states)
            assert len(reachable(states[0], radj)) == len(states)
            count += 1
            states_count += len(states)
        assert count == expected, (n, count, expected)
        print(f"PASS exhaustive order {n}: {count} regular tournaments, "
              f"{states_count} transitive triples, all strongly connected")


def check_cyclic_three_block_blowups():
    # The structural theorem proves all regular quotients of order >=5.
    # Exhaust every quotient of order 5 and a deterministic 100 of order 7.
    for k, limit, expected in ((5, 24, 24), (7, 100, 100)):
        count = 0
        for qout in all_regular_tournaments(k):
            out = blowup_of_quotient(qout)
            expected_degree = 1 + 3 * ((k - 1) // 2)
            assert all(len(out[v]) == expected_degree for v in range(3 * k))
            states, adj, radj = states_and_moves(out)
            assert states
            assert len(reachable(states[0], adj)) == len(states), (k, count, "out")
            assert len(reachable(states[0], radj)) == len(states), (k, count, "in")
            count += 1
            if count == limit:
                break
        assert count == expected, (k, count, expected)
        print(f"PASS C3 blow-ups: {count} regular quotients of order {k}, "
              f"all R_3 strongly connected")


def regular_circulant_tournament(n, mask):
    """The 2^((n-1)/2) circulant regular tournaments on Z_n."""
    m = (n - 1) // 2
    offsets = {d if (mask >> (d - 1)) & 1 else n - d
               for d in range(1, m + 1)}
    return [{(u + d) % n for d in offsets} for u in range(n)]


def check_circulant_family():
    # Exhaust every labeled circulant regular tournament at orders 9,11,13,15.
    for n in (9, 11, 13, 15):
        count = 0
        for mask in range(1 << ((n - 1) // 2)):
            out = regular_circulant_tournament(n, mask)
            assert all(len(out[v]) == (n - 1) // 2 for v in range(n))
            states, adj, radj = states_and_moves(out)
            assert states
            assert len(reachable(states[0], adj)) == len(states), (n, mask, "out")
            assert len(reachable(states[0], radj)) == len(states), (n, mask, "in")
            count += 1
        print(f"PASS circulant regular tournaments: order {n}, {count} orientations")


def main():
    check_blowup_counterexample()
    check_small_orders()
    check_cyclic_three_block_blowups()


if __name__ == "__main__":
    main()
