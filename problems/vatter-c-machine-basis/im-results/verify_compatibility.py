#!/usr/bin/env python3
"""Compare compatible-witness characterization with exact machine BFS."""
from collections import deque
from itertools import combinations, permutations


def pattern(values):
    ordered = sorted(values)
    return tuple(ordered.index(x) + 1 for x in values)


def contains(values, forbidden):
    return any(pattern(tuple(values[i] for i in ix)) == forbidden
               for ix in combinations(range(len(values)), len(forbidden)))


def make_class(basis):
    return lambda p: all(not contains(p, b) for b in basis)


def machine_outputs(n, s, in_class):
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
                if in_class(pattern(cc)):
                    state = (i + 1, cc, output)
                    if state not in seen:
                        seen.add(state)
                        queue.append(state)
            state = (i + 1, container, output + (i,))
            if state not in seen:
                seen.add(state)
                queue.append(state)
        for j in range(min(s, len(container))):
            state = (i, container[:j] + container[j + 1:],
                     output + (container[j],))
            if state not in seen:
                seen.add(state)
                queue.append(state)
    return outputs


def pop_prefix(container, block, s):
    remaining = list(container)
    for x in block:
        if x not in remaining[:s]:
            return None
        remaining.remove(x)
    return tuple(remaining)


def compatible_witnesses(pi, s, in_class):
    maxima = [(i, x) for i, x in enumerate(pi)
              if all(y < x for y in pi[:i])]
    candidates = []
    for j, (pos, maximum) in enumerate(maxima):
        end = maxima[j + 1][0] if j + 1 < len(maxima) else len(pi)
        block = tuple(pi[pos + 1:end])
        tail = tuple(y for y in pi[pos + 1:] if y < maximum)
        if j + 1 < len(maxima):
            assert block == tuple(y for y in tail if pi.index(y) < end)
        else:
            assert block == tail
        local = []
        for tau in permutations(tail):
            if not in_class(pattern(tau)):
                continue
            residual = pop_prefix(tau, block, s)
            if residual is not None:
                local.append((tau, residual))
        candidates.append(local)

    if any(not choices for choices in candidates):
        return False

    states = [residual for _, residual in candidates[0]]
    for j in range(1, len(candidates)):
        previous_pos, previous_maximum = maxima[j - 1]
        previous_tail = tuple(y for y in pi[previous_pos + 1:]
                              if y < previous_maximum)
        previous_block = tuple(pi[previous_pos + 1:maxima[j][0]])
        old_entries = set(previous_tail) - set(previous_block)
        next_states = []
        for tau, residual in candidates[j]:
            for old_order in states:
                restriction = tuple(x for x in tau if x in old_entries)
                if restriction == old_order:
                    next_states.append(residual)
        states = next_states
        if not states:
            return False
    return bool(states)


def main():
    cases = [
        ("Av(123,213)", [(1, 2, 3), (2, 1, 3)], 2, 6),
        ("Av(12)", [(1, 2)], 2, 7),
        ("Av(123)", [(1, 2, 3)], 2, 6),
        ("Av(132)", [(1, 3, 2)], 2, 6),
        ("Av(12,21)", [(1, 2), (2, 1)], 2, 6),
        ("Av(123,213), s=1", [(1, 2, 3), (2, 1, 3)], 1, 6),
        ("Av(12), s=3", [(1, 2)], 3, 6),
        ("Av(123), s=3", [(1, 2, 3)], 3, 5),
        ("Av(132), s=1", [(1, 3, 2)], 1, 6),
        ("Av(12,21), s=3", [(1, 2), (2, 1)], 3, 5),
    ]
    for name, basis, s, maximum_n in cases:
        in_class = make_class(basis)
        print(name)
        for n in range(1, maximum_n + 1):
            actual = machine_outputs(n, s, in_class)
            characterized = {
                p for p in permutations(range(1, n + 1))
                if compatible_witnesses(p, s, in_class)
            }
            assert actual == characterized, (name, n, len(actual),
                                              len(characterized),
                                              next(iter(actual - characterized), None),
                                              next(iter(characterized - actual), None))
            print(f"  n={n}: {len(actual)} generated; exact match")
    print("PASS")


if __name__ == "__main__":
    main()
