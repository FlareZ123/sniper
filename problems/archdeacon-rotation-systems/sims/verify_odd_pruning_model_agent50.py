#!/usr/bin/env python3
"""Abstract randomized check of oddAligned's degree-option pruning against brute force."""
import itertools
import random

def brute(opts, target, need, req):
    n = len(opts)
    out = set()
    for assignment in itertools.product(*(range(len(row)) for row in opts)):
        deg = [0] * n
        active = 0
        for edge, bit in target.items():
            i, j = edge
            if opts[i][assignment[i]][edge] == bit and opts[j][assignment[j]][edge] == bit:
                active += 1
                deg[i] += 1
                deg[j] += 1
        if active >= need and all(deg[i] >= req[i] for i in range(n)):
            out.add(assignment)
    return out

def pruned(opts, target, need, req):
    n = len(opts)
    fixed = [None] * n

    def possible_edges():
        possible = set()
        for edge, bit in target.items():
            i, j = edge
            oi = [fixed[i]] if fixed[i] is not None else range(len(opts[i]))
            oj = [fixed[j]] if fixed[j] is not None else range(len(opts[j]))
            if (any(opts[i][z][edge] == bit for z in oi)
                    and any(opts[j][z][edge] == bit for z in oj)):
                possible.add(edge)
        return possible

    while True:
        possible = possible_edges()
        if len(possible) < need:
            return set()
        if any(sum(i in edge for edge in possible) < req[i] for i in range(n)):
            return set()
        changed = False
        for i in range(n):
            if fixed[i] is not None:
                continue
            viable = []
            for z in range(len(opts[i])):
                degree_upper = sum(
                    i in edge and opts[i][z][edge] == bit
                    for edge, bit in target.items() if edge in possible
                )
                if degree_upper >= req[i]:
                    viable.append(z)
            if not viable:
                return set()
            if len(viable) == 1:
                fixed[i] = viable[0]
                changed = True
                break
        if not changed:
            break

    out = set()
    free = [i for i in range(n) if fixed[i] is None]
    for choices in itertools.product(*(range(len(opts[i])) for i in free)):
        assignment = list(fixed)
        for i, z in zip(free, choices):
            assignment[i] = z
        deg = [0] * n
        active = 0
        for edge, bit in target.items():
            i, j = edge
            if opts[i][assignment[i]][edge] == bit and opts[j][assignment[j]][edge] == bit:
                active += 1
                deg[i] += 1
                deg[j] += 1
        if active >= need and all(deg[i] >= req[i] for i in range(n)):
            out.add(tuple(assignment))
    return out

random.seed(35013)
checks = 0
for n in range(3, 8):
    all_edges = list(itertools.combinations(range(n), 2))
    for _ in range(2500):
        target = {e: random.randrange(2) for e in all_edges if random.random() < 0.8}
        opts = []
        for i in range(n):
            row = []
            for _z in range(random.choice((1, 2))):
                row.append({e: random.randrange(2) for e in target if i in e})
            opts.append(row)
        need = random.randrange(len(target) + 1)
        req = [random.randrange(n) for _ in range(n)]
        expected = brute(opts, target, need, req)
        actual = pruned(opts, target, need, req)
        assert actual == expected, (n, need, req, expected - actual, actual - expected)
        checks += 1
print(f"PASS: {checks} random degree-pruning instances agree with brute force.")
