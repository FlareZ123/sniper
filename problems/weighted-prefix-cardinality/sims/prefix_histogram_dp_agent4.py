#!/usr/bin/env python3
"""Exact histogram-state DP for binary prefix-free weighted profiles."""
import random


def trim(hist):
    hist = list(hist)
    while hist and hist[-1] == 0:
        hist.pop()
    return tuple(hist)


def expand_histogram(free):
    """Each rank-r free node has one b-child at r and one a-child at r+1."""
    out = [0] * (len(free) + 1)
    for r, count in enumerate(free):
        out[r] += count
        out[r + 1] += count
    return tuple(out)


def remove_mass(expanded, target):
    """All residual histograms after deleting exact weighted mass target."""
    out = set()
    chosen = [0] * len(expanded)

    def rec(rank, remaining):
        if rank == len(expanded):
            if remaining == 0:
                out.add(trim(expanded[r] - chosen[r]
                             for r in range(len(expanded))))
            return
        weight = 1 << rank
        limit = min(expanded[rank], remaining // weight)
        for count in range(limit + 1):
            chosen[rank] = count
            rec(rank + 1, remaining - count * weight)
        chosen[rank] = 0

    rec(0, target)
    return out


def histogram_dp(profile):
    """Enumerate all reachable free-stock histograms, not individual nodes."""
    states = {(1,)}
    sizes = []
    for demand in profile:
        next_states = set()
        for free in states:
            next_states.update(remove_mass(expand_histogram(free), demand))
        states = next_states
        sizes.append(len(states))
    return states, sizes


def rank(word):
    return word.count("a")


def weight(word):
    return 1 << rank(word)


def expand_nodes(free):
    return {word + letter for word in free for letter in "ab"}


def remove_nodes(nodes, target):
    ordered = sorted(nodes)
    out = set()
    for mask in range(1 << len(ordered)):
        removed = [ordered[i] for i in range(len(ordered))
                   if (mask >> i) & 1]
        if sum(weight(word) for word in removed) == target:
            out.add(frozenset(set(ordered) - set(removed)))
    return out


def node_histogram(free):
    if not free:
        return ()
    return tuple(sum(rank(word) == r for word in free)
                 for r in range(max(map(rank, free)) + 1))


def node_enumeration(profile):
    """Independent, deliberately expensive free-node-set oracle for small cases."""
    states = {frozenset({""})}
    for demand in profile:
        next_states = set()
        for free in states:
            next_states.update(remove_nodes(expand_nodes(free), demand))
        states = next_states
    return states, {node_histogram(free) for free in states}


def low_mass(stock, cutoff):
    return sum((1 << r) * (stock[r] if r < len(stock) else 0)
               for r in range(cutoff + 1))


def refines(x, y):
    return all(low_mass(x, s) >= low_mass(y, s)
               for s in range(max(len(x), len(y))))


def quota_frontier(states, threshold, keep):
    feasible = [s for s in states if sum(s[threshold:]) >= keep]
    frontier = [x for x in feasible if not any(
        y != x and refines(y, x) for y in feasible
    )]
    return sorted(feasible), sorted(frontier)


def random_crosscheck(samples=100, seed=190021):
    rng = random.Random(seed)
    for i in range(samples):
        profile = []
        free = {""}
        for _ in range(4):
            children = expand_nodes(free)
            chosen = [word for word in children if rng.randrange(2)]
            profile.append(sum(weight(word) for word in chosen))
            free = children - set(chosen)
        _, exact_histograms = node_enumeration(profile)
        dp_histograms, _ = histogram_dp(profile)
        if dp_histograms != exact_histograms:
            return False, i, profile, sorted(dp_histograms), sorted(exact_histograms)
    return True, samples


if __name__ == "__main__":
    profile = (0, 0, 4, 16)
    dp, sizes = histogram_dp(profile)
    nodes, exact = node_enumeration(profile)
    assert dp == exact
    feasible, frontier = quota_frontier(dp, 3, 4)
    assert sizes == [1, 1, 2, 11]
    assert len(nodes) == 682 and len(dp) == 11
    assert len(feasible) == 6
    assert frontier == [(1, 2, 4, 4), (1, 4, 1, 3, 1)]
    depth3, _ = histogram_dp(profile[:3])
    dominated = (1, 1, 3, 1)
    dominant = (1, 3, 2, 1)
    assert depth3 == {dominated, dominant}
    assert refines(dominant, dominated)
    from_dominated = remove_mass(expand_histogram(dominated), 16)
    from_dominant = remove_mass(expand_histogram(dominant), 16)
    assert (1, 2, 4, 4) in from_dominated
    assert (1, 2, 4, 4) not in from_dominant
    assert (1, 4, 1, 3, 1) in from_dominant
    print("profile=", profile)
    print("histogram-state counts=", sizes)
    print("distinct free-node sets=", len(nodes))
    print("final histograms=", len(dp))
    print("quota-feasible=", len(feasible), "frontier=", frontier)
    print("intermediate refinement-dominant state=", dominant)
    print("quota witness lost by premature pruning=", dominated, "-> (1, 2, 4, 4)")
    print("random histogram-vs-node crosscheck=", random_crosscheck())
