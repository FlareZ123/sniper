#!/usr/bin/env python3
"""Exhaustive compatibility-theorem check over all 64 subsets of S_3 bases."""
from collections import deque
from itertools import combinations, permutations

S3 = list(permutations((1, 2, 3)))


def pattern(p):
    return tuple(sorted(p).index(x) + 1 for x in p)


def contains(p, q):
    return any(pattern(tuple(p[i] for i in ix)) == q
               for ix in combinations(range(len(p)), len(q)))


def pop_prefix(tau, block, s):
    container = list(tau)
    for x in block:
        if x not in container[:s]:
            return None
        container.remove(x)
    return tuple(container)


def machine(n, s, in_class):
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


def compatible(pi, s, in_class):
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
            if in_class(pattern(tau)):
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
                if tuple(x for x in tau if x in old_entries) == old_order:
                    next_states.append(residual)
        states = next_states
        if not states:
            return False
    return bool(states)


def main():
    permutations_5 = list(permutations(range(1, 6)))
    checks = 0
    for mask in range(1 << 6):
        basis = [S3[i] for i in range(6) if mask >> i & 1]
        in_class = lambda p, basis=basis: all(
            not contains(p, b) for b in basis
        )
        for s in (1, 2, 3, 4, 5):
            actual = machine(5, s, in_class)
            characterized = {
                p for p in permutations_5 if compatible(p, s, in_class)
            }
            assert actual == characterized, (
                basis, s, len(actual), len(characterized),
                next(iter(actual - characterized), None),
                next(iter(characterized - actual), None)
            )
            checks += 1
    print(f"PASS: {checks} class/width cases; all S_5 permutations checked")


if __name__ == "__main__":
    main()
