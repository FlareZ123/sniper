#!/usr/bin/env python3
"""Finite exhaustive check for the (Av(123,213), 2)-machine obstruction."""
from collections import deque
from itertools import combinations, permutations
from math import factorial

TARGET = (4, 2, 6, 1, 3, 5)
N = len(TARGET)
S = 2


def pattern(values):
    ordered = sorted(values)
    return tuple(ordered.index(x) + 1 for x in values)


def contains_pattern(values, forbidden):
    k = len(forbidden)
    return any(pattern(tuple(values[i] for i in indices)) == forbidden
               for indices in combinations(range(len(values)), k))


def allowed_container(container):
    return (not contains_pattern(container, (1, 2, 3))
            and not contains_pattern(container, (2, 1, 3)))


def popable(container, output, s=S):
    remaining = list(container)
    for x in output:
        if x not in remaining[:s]:
            return False
        remaining.remove(x)
    return not remaining


def witnesses(output):
    vals = tuple(sorted(output))
    return [tau for tau in permutations(vals)
            if allowed_container(pattern(tau)) and popable(tau, output)]


def all_machine_outputs(n):
    """BFS over (next input, container, output) states."""
    start = (1, (), ())
    queue = deque([start])
    seen = {start}
    outputs = set()
    while queue:
        i, container, output = queue.popleft()
        if i == n + 1 and not container:
            outputs.add(output)
            continue
        nxt = []
        if i <= n:
            for pos in range(len(container) + 1):
                new_container = container[:pos] + (i,) + container[pos:]
                if allowed_container(pattern(new_container)):
                    nxt.append((i + 1, new_container, output))
            nxt.append((i + 1, container, output + (i,)))  # bypass
        for pos in range(min(S, len(container))):
            nxt.append((i, container[:pos] + container[pos + 1:],
                        output + (container[pos],)))
        for state in nxt:
            if state not in seen:
                seen.add(state)
                queue.append(state)
    return outputs, len(seen)


def locally_compatible(pi):
    for i, x in enumerate(pi):
        if all(y < x for y in pi[:i]):
            tail = tuple(y for y in pi[i + 1:] if y < x)
            if not witnesses(tail):
                return False
    return True


def main():
    out, state_count = all_machine_outputs(N)
    assert len(out) == 628
    assert TARGET not in out
    locally_allowed = {
        p for p in permutations(range(1, N + 1)) if locally_compatible(p)
    }
    false_positives = sorted(locally_allowed - out)
    assert len(locally_allowed) == 632
    assert len(false_positives) == 4
    assert TARGET in false_positives

    local = []
    for i, x in enumerate(TARGET):
        if all(y < x for y in TARGET[:i]):
            tail = tuple(y for y in TARGET[i + 1:] if y < x)
            local.append((x, tail, witnesses(tail)))
    assert [(x, tail) for x, tail, _ in local] == [
        (4, (2, 1, 3)), (6, (1, 3, 5))]
    assert [w for _, _, w in local] == [
        [(2, 3, 1), (3, 2, 1)],
        [(1, 5, 3), (5, 1, 3)],
    ]

    residuals = [tuple(x for x in tau if x != 2) for tau in local[0][2]]
    assert residuals == [(3, 1), (3, 1)]
    assert all(tau.index(1) < tau.index(3) for tau in local[1][2])

    print(f"n={N}: generated={len(out)}/{factorial(N)}; states={state_count}")
    print(f"independent local-tail test accepts {len(locally_allowed)} permutations")
    print(f"false positives: {false_positives}")
    print(f"target {''.join(map(str, TARGET))}: not generated")
    for x, tail, ws in local:
        print(f"LTR maximum {x}: tail={tail}; local witnesses={ws}")
    print(f"after output 2, old residual order is {residuals[0]}; "
          "the second local condition requires 1 before 3")
    print("PASS")


if __name__ == "__main__":
    main()
