"""Independent exact check of the weighted false-twin quotient criterion.

Default: boundary examples only. --exhaustive 6 checks the new criterion on
all 27,476 connected labeled graphs through order six; no dependencies.
"""

import argparse
from itertools import combinations, permutations


def connected(a):
    if not a:
        return False
    seen = todo = 1
    while todo:
        bit = todo & -todo
        todo -= bit
        v = bit.bit_length() - 1
        new = a[v] & ~seen
        seen |= new
        todo |= new
    return seen == (1 << len(a)) - 1


def predicates(a):
    n = len(a)
    determining = len(set(a)) == n
    distinguishing = len({x | (1 << i) for i, x in enumerate(a)}) == n
    return (
        determining and distinguishing,
        distinguishing and all(x.bit_count() != 1 for x in a),
    )


def false_quotient(a):
    index = {}
    blocks = []
    for v, neighbors in enumerate(a):
        if neighbors not in index:
            index[neighbors] = len(blocks)
            blocks.append([])
        blocks[index[neighbors]].append(v)
    q = [
        sum(1 << j for j, other in enumerate(blocks)
            if a[block[0]] >> other[0] & 1)
        for block in blocks
    ]
    return q, [len(block) for block in blocks]


def admissible(q, weights):
    return all(
        not (weights[u] == weights[v] == 1
             and (q[u] | (1 << u)) == (q[v] | (1 << v)))
        for u, v in combinations(range(len(q)), 2)
    ) and all(
        weights[(q[v] & -q[v]).bit_length() - 1] >= 2
        for v in range(len(q)) if q[v].bit_count() == 1
    )


def automorphisms(a):
    n = len(a)
    return sum(
        all((a[p[i]] >> p[j] & 1) == (a[i] >> j & 1)
            for i in range(n) for j in range(n))
        for p in permutations(range(n))
    )


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--exhaustive", type=int, default=0)
    args = parser.parse_args()
    path = [2, 5, 10, 4]
    cycle = [10, 5, 10, 5]
    gem = [x | 16 for x in path] + [15]
    assert predicates(path) == (True, False)
    assert predicates(cycle) == (False, True)
    assert predicates(gem) == (True, True)
    assert automorphisms(path) == 2
    assert automorphisms(cycle) == 8
    assert false_quotient(cycle) == ([2, 1], [2, 2])
    gem_complement = [31 ^ x ^ (1 << i) for i, x in enumerate(gem)]
    assert not connected(gem_complement)
    print("Boundary examples: PASS")
    checked = 0
    for n in range(1, args.exhaustive + 1):
        edges = list(combinations(range(n), 2))
        for mask in range(1 << len(edges)):
            a = [0] * n
            for bit, (i, j) in enumerate(edges):
                if mask >> bit & 1:
                    a[i] |= 1 << j
                    a[j] |= 1 << i
            if not connected(a):
                continue
            q, w = false_quotient(a)
            assert len(q) == len(set(q)), (a, q, w)
            assert predicates(a)[1] == admissible(q, w), (a, q, w)
            checked += 1
    if args.exhaustive:
        print(f"Weighted quotient criterion: PASS, {checked} connected labeled graphs")


if __name__ == "__main__":
    main()
