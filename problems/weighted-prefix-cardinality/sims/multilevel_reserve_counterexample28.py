#!/usr/bin/env python3
"""Exact prefix-tree enumeration disproving a multi-reserve dominant-stock lift."""
from itertools import product


def rank(word):
    return word.count("a")


def weight(word):
    return 1 << rank(word)


def expand(free_nodes):
    return {word + letter for word in free_nodes for letter in "ab"}


def choose_exact(nodes, target):
    ordered = sorted(nodes)
    out = []
    for mask in range(1 << len(ordered)):
        removed = [ordered[i] for i in range(len(ordered)) if (mask >> i) & 1]
        if sum(weight(word) for word in removed) == target:
            out.append(frozenset(set(ordered) - set(removed)))
    return out


def histogram(free_nodes):
    if not free_nodes:
        return ()
    top = max(map(rank, free_nodes))
    return tuple(sum(rank(word) == r for word in free_nodes) for r in range(top + 1))


def low_mass(stock, cutoff):
    return sum((1 << r) * (stock[r] if r < len(stock) else 0)
               for r in range(cutoff + 1))


def refines(x, y):
    top = max(len(x), len(y))
    return all(low_mass(x, s) >= low_mass(y, s) for s in range(top))


def prefix_free(words):
    return all(not (x != y and y.startswith(x)) for x in words for y in words)


def enumerate_profile(demands):
    histories = {frozenset({""})}
    report = []
    for target in demands:
        next_histories = set()
        for free in histories:
            next_histories.update(choose_exact(expand(free), target))
        histories = next_histories
        report.append((len(histories), sorted(set(histogram(x) for x in histories))))
    return histories, report


def main():
    demands = (0, 0, 4, 16)
    histories, report = enumerate_profile(demands)
    assert report[:3] == [
        (1, [(1, 1)]),
        (1, [(1, 2, 1)]),
        (6, [(1, 1, 3, 1), (1, 3, 2, 1)]),
    ]
    assert report[3][0] == 682 and len(report[3][1]) == 11

    code_y = {"abb", "bab", "aaaa"}
    code_z = {"aab", "abab", "abba", "baab", "baba"}
    assert prefix_free(code_y) and prefix_free(code_z)
    for code in (code_y, code_z):
        assert [sum(weight(w) for w in code if len(w) == j)
                for j in range(1, 5)] == [0, 0, 4, 16]

    free_y = frozenset({"aaab", "aaba", "aabb", "abaa", "abab",
                        "baaa", "baab", "bbaa", "bbab", "bbba", "bbbb"})
    free_z = frozenset({"aaaa", "aaab", "abaa", "abbb", "baaa",
                        "babb", "bbaa", "bbab", "bbba", "bbbb"})
    y, z = (1, 2, 4, 4), (1, 4, 1, 3, 1)
    assert histogram(free_y) == y and histogram(free_z) == z
    assert free_y in histories and free_z in histories

    feasible = [stock for stock in report[3][1] if sum(stock[3:]) >= 4]
    assert len(feasible) == 6
    required = tuple(max(low_mass(y, s), low_mass(z, s)) for s in range(5))
    assert required == (1, 9, 21, 53, 53)
    for stock in feasible:
        assert any(low_mass(stock, s) < required[s] for s in range(5))
    frontier = [stock for stock in feasible if not any(
        other != stock and refines(other, stock) for other in feasible
    )]
    assert frontier == [y, z]
    assert not any(refines(stock, y) and refines(stock, z) for stock in feasible)

    print("profile W=(0,0,4,16): PASS")
    for depth, (nwords, hists) in enumerate(report, start=1):
        print(f"depth={depth} distinct_free_sets={nwords} histograms={len(hists)}")
    print("threshold a=3, keep m=4: 6 feasible final histograms")
    print(f"Y={y}, cumulative={[low_mass(y,s) for s in range(5)]}")
    print(f"Z={z}, cumulative={[low_mass(z,s) for s in range(5)]}")
    print(f"Pareto frontier={frontier}")
    print(f"common-dominator lower envelope={required}: none")
    print(f"prefix-free dictionaries Y={sorted(code_y)}, Z={sorted(code_z)}")


if __name__ == "__main__":
    main()
