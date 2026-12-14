#!/usr/bin/env python3
"""Exact count-compressed DP for reserved-path prefix replacements.

A state is the vector c_b of uncovered depth-k prefixes with b b's.
All prefixes of the same b-rank have isomorphic descendant subtrees, so
the next-state vector depends only on these counts, not on the actual words.
The DP therefore optimizes over all reserved-path prefix codes exactly.
"""
from collections import defaultdict


def weight_profile(words, K):
    return tuple(
        sum(1 << (len(w) - w.count("b")) for w in words if len(w) == k)
        for k in range(1, K+1)
    )


def chain_frontier(K, r):
    words = []
    for j in range(1, r):
        for i in range(1, K-j+2):
            words.append("a"*(i-1) + "b"*j + ("a" if i+j <= K else ""))
    return words


def choose_counts(c, k, target):
    """Yield all x_b with 0<=x_b<=c_b and sum x_b*2^(k-b)=target."""
    x = [0]*(k+1)

    def rec(b, remaining):
        if b > k:
            if remaining == 0:
                yield tuple(x)
            return
        denomination = 1 << (k-b)
        for count in range(min(c[b], remaining//denomination)+1):
            x[b] = count
            yield from rec(b+1, remaining-count*denomination)
        x[b] = 0

    yield from rec(1, target)


def next_frontier_counts(c, x, k):
    """Expand unselected depth-k prefixes to their two children."""
    residual = [c[b]-x[b] for b in range(k+1)]
    nxt = [residual[0]]
    for b in range(1, k+1):
        nxt.append(residual[b] + residual[b-1])
    nxt.append(residual[k])
    return tuple(nxt)


def recover_free_counts(c_next, K):
    """Invert the final expansion to recover unselected depth-K leaves."""
    residual = [1]  # the unique all-a prefix is always reserved
    for b in range(1, K+1):
        residual.append(c_next[b]-residual[b-1])
    assert c_next[K+1] == residual[K]
    return tuple(residual[1:])


def reconstruct(history):
    """Choose lexicographically first nodes of each rank; counts suffice."""
    frontier = [""]
    code = []
    for k, x in enumerate(history, 1):
        nodes = sorted([u+"a" for u in frontier] + [u+"b" for u in frontier])
        chosen = []
        for b in range(1, k+1):
            group = [w for w in nodes if w.count("b") == b]
            chosen.extend(group[:x[b]])
        chosen_set = set(chosen)
        code.extend(chosen)
        frontier = [w for w in nodes if w not in chosen_set]
    return code, frontier


def optimize(K, W):
    """Return min |P|+F(d,h), a witness, and its free depth-K leaves."""
    # At depth one there are exactly the prefixes a and b; a is reserved.
    states = {(1, 1): (0, ())}
    for k in range(1, K+1):
        next_states = {}
        for c, (size, history) in states.items():
            for x in choose_counts(c, k, W[k-1]):
                c_next = next_frontier_counts(c, x, k)
                new_size = size + sum(x)
                old = next_states.get(c_next)
                if old is None or new_size < old[0]:
                    next_states[c_next] = (new_size, history+(x,))
        states = next_states

    best = None
    best_record = None
    for c_next, (size, history) in states.items():
        free_counts = recover_free_counts(c_next, K)
        ranks = [b for b, count in enumerate(free_counts, 1) if count]
        if not ranks:
            continue  # no residual leaves: the long-marker extension is impossible
        d = min(ranks)
        h = free_counts[d-1]
        F = max(1 << d, (1 << (d+1))-h)
        objective = size + F
        if best is None or objective < best:
            best = objective
            best_record = (size, d, h, F, history, free_counts)

    if best_record is None:
        return None, None, None
    size, d, h, F, history, free_counts = best_record
    code, frontier = reconstruct(history)
    free = tuple(w for w in frontier if w != "a"*K)
    assert len(code) == size
    assert weight_profile(code, K) == W
    assert all(w and "b" in w for w in code)
    assert all(x == y or (not x.startswith(y) and not y.startswith(x))
               for i, x in enumerate(code) for y in code[i+1:])
    if free:
        ranks = [w.count("b") for w in free]
        assert (min(ranks), ranks.count(min(ranks))) == (d, h)
    return best, tuple(code), free


def main():
    for K, r, expected in ((4, 2, 8), (5, 3, 14)):
        source = chain_frontier(K, r)
        W = weight_profile(source, K)
        best, code, free = optimize(K, W)
        assert best == expected, (K, r, best, code, free)
        print(f"K={K}, r={r}, profile={W}: optimum={best}, |Q|={len(code)}, "
              f"free-rank counts={(min(w.count('b') for w in free), sum(w.count('b') == min(x.count('b') for x in free) for w in free))}")
        print("  Q =", ", ".join(code))
        print("  free =", ", ".join(free))


if __name__ == "__main__":
    main()
