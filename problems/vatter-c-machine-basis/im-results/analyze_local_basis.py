#!/usr/bin/env python3
"""Decompose the (Av(123,213), 2)-machine basis into local and compatibility obstructions.

All searches are exhaustive only through the stated finite lengths.
"""
from collections import deque
from itertools import combinations, permutations

S = 2
BASIS_C = ((1, 2, 3), (2, 1, 3))


def pattern(values):
    ordered = sorted(values)
    return tuple(ordered.index(x) + 1 for x in values)


def contains(values, forbidden):
    return any(pattern(tuple(values[i] for i in ix)) == forbidden
               for ix in combinations(range(len(values)), len(forbidden)))


def in_c(container):
    return all(not contains(container, b) for b in BASIS_C)


def popable(container, output):
    remaining = list(container)
    for x in output:
        if x not in remaining[:S]:
            return False
        remaining.remove(x)
    return not remaining


def pop_closure(n):
    result = set()
    for container in permutations(range(1, n + 1)):
        if in_c(pattern(container)):
            for output in permutations(container):
                if popable(container, output):
                    result.add(output)
    return result


def machine_outputs(n):
    queue = deque([(1, (), ())])
    seen = {(1, (), ())}
    outputs = set()
    while queue:
        i, container, output = queue.popleft()
        if i == n + 1 and not container:
            outputs.add(output)
            continue
        if i <= n:
            for j in range(len(container) + 1):
                cc = container[:j] + (i,) + container[j:]
                if in_c(pattern(cc)):
                    state = (i + 1, cc, output)
                    if state not in seen:
                        seen.add(state)
                        queue.append(state)
            state = (i + 1, container, output + (i,))
            if state not in seen:
                seen.add(state)
                queue.append(state)
        for j in range(min(S, len(container))):
            state = (i, container[:j] + container[j + 1:],
                     output + (container[j],))
            if state not in seen:
                seen.add(state)
                queue.append(state)
    return outputs


def one_point_deletions(p):
    for i in range(len(p)):
        yield pattern(p[:i] + p[i + 1:])


def inverse(p):
    q = [0] * len(p)
    for i, x in enumerate(p, 1):
        q[x - 1] = i
    return tuple(q)


def main():
    closures = {n: pop_closure(n) for n in range(1, 6)}
    local_basis = []
    for k in range(1, 6):
        for p in permutations(range(1, k + 1)):
            if p not in closures[k] and all(
                    q in closures[k - 1] for q in one_point_deletions(p)):
                local_basis.append(p)
    expected_local_basis = [
        (1, 2, 3, 4), (1, 2, 4, 3),
        (2, 1, 3, 4), (2, 1, 4, 3),
    ]
    assert local_basis == expected_local_basis

    local_forbidden = {
        (len(b) + 1,) + b for b in local_basis
    }
    generated_counts = []
    local_counts = []
    for n in range(1, 7):
        generated = machine_outputs(n)
        local = {
            p for p in permutations(range(1, n + 1))
            if not any(contains(p, q) for q in local_forbidden)
        }
        generated_counts.append(len(generated))
        local_counts.append(len(local))
        assert generated <= local

    assert generated_counts == [1, 2, 6, 24, 116, 628]
    assert local_counts == [1, 2, 6, 24, 116, 632]
    compatibility_only = sorted(
        p for p in permutations(range(1, 7))
        if p in set(permutations(range(1, 7)))  # keep the comprehension explicit
        and p not in machine_outputs(6)
        and all(q in machine_outputs(5) for q in one_point_deletions(p))
        and not any(contains(p, q) for q in local_forbidden)
    )
    expected_extra = [
        (4, 1, 6, 2, 3, 5), (4, 1, 6, 2, 5, 3),
        (4, 2, 6, 1, 3, 5), (4, 2, 6, 1, 5, 3),
    ]
    assert compatibility_only == expected_extra

    source_stack_basis = [
        (2, 4, 5, 1, 6, 3), (2, 4, 6, 1, 5, 3),
        (4, 2, 5, 1, 6, 3), (4, 2, 6, 1, 5, 3),
    ]
    assert sorted(inverse(p) for p in source_stack_basis) == expected_extra

    print("P_2(C) basis through length 5:", local_basis)
    print("generated counts by n=1..6:", generated_counts)
    print("local-tail counts by n=1..6:", local_counts)
    print("additional length-6 compatibility obstructions:", compatibility_only)
    print("these are inverses of the four length-6 patterns in Theorem 5.9")
    print("PASS")


if __name__ == "__main__":
    main()
