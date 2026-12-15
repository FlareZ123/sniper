#!/usr/bin/env python3
"""Exact FPT solver for the component-maximal cotree-endpoint CSP.

Input domains are the vertices that may be omitted from each free tree
component. Each forbidden tuple contains at most one vertex per component.
"""
from itertools import product


def assignment_bound(domains):
    """Return product |K_i| and the sum of |K_i|-1 cotree edges."""
    if any(len(d) < 2 for d in domains):
        raise ValueError("free tree components must have at least one edge")
    return _product(map(len, domains)), sum(len(d) - 1 for d in domains)


def _product(xs):
    out = 1
    for x in xs:
        out *= x
    return out


def solve_omissions(domains, forbidden, all_solutions=False):
    """Solve clauses: a forbidden tuple is avoided unless every listed
    component omits exactly its listed vertex.

    `forbidden` is an iterable of dictionaries {component_index: vertex}.
    Returns one omission tuple, or all tuples when requested.
    """
    domains = tuple(tuple(d) for d in domains)
    clauses = tuple(tuple(sorted(clause.items())) for clause in forbidden)
    k = len(domains)
    for clause in clauses:
        assert len({i for i, _ in clause}) == len(clause)
        assert all(0 <= i < k and v in domains[i] for i, v in clause)
    degree = [sum(any(i == j for j, _ in c) for c in clauses) for i in range(k)]
    order = sorted(range(k), key=lambda i: (-degree[i], len(domains[i]), i))
    assignment = [None] * k
    solutions = []

    def visit(depth):
        for clause in clauses:
            if all(assignment[i] == v for i, v in clause):
                return
        if depth == k:
            solutions.append(tuple(assignment))
            return
        i = order[depth]
        for v in domains[i]:
            assignment[i] = v
            visit(depth + 1)
            assignment[i] = None
            if solutions and not all_solutions:
                return

    visit(0)
    if all_solutions:
        return solutions
    return solutions[0] if solutions else None


DOMAINS = (
    (1, 2, 7, 9), (3, 6), (8, 26), (11, 13), (15, 16), (17, 20, 21),
)
FORBIDDEN = (
    {0: 2, 1: 3, 2: 8, 3: 11, 4: 15, 5: 17},
    {0: 2, 1: 3, 2: 8, 3: 11, 4: 15, 5: 20},
    {0: 2, 1: 3, 2: 8, 3: 11, 4: 15, 5: 21},
    {1: 3, 5: 20}, {1: 3, 5: 21}, {1: 6, 5: 17},
    {1: 6, 5: 20}, {1: 6, 5: 21},
    {0: 2, 1: 3, 2: 8, 3: 13, 5: 17},
    {0: 2, 1: 3, 2: 26, 3: 11, 4: 15, 5: 17},
    {2: 26}, {3: 13},
    {0: 2, 1: 3, 2: 8, 3: 13, 5: 20},
    {0: 2, 1: 3, 2: 26, 3: 11, 4: 15, 5: 20},
    {0: 2, 1: 3, 2: 8, 3: 13, 5: 21},
    {0: 2, 1: 3, 2: 26, 3: 11, 4: 15, 5: 21},
)


def self_test():
    count, c = assignment_bound(DOMAINS)
    assert count == 192 and c == 9 and count <= 2**c
    sols = solve_omissions(DOMAINS, FORBIDDEN, all_solutions=True)
    assert len(sols) == 7
    assert all(s[1] == 3 and s[5] == 17 for s in sols)
    assert solve_omissions(DOMAINS, FORBIDDEN) == sols[0]

    def compositions(total):
        if total == 0:
            yield ()
        else:
            for x in range(1, total + 1):
                for rest in compositions(total - x):
                    yield (x,) + rest
    for budget in range(1, 19):
        for es in compositions(budget):
            assert _product(e + 1 for e in es) <= 2**budget, es

    import random
    rng = random.Random(7406375)
    for _ in range(1000):
        domains = tuple(tuple(range(2 + rng.randrange(3)))
                        for _ in range(1 + rng.randrange(5)))
        clauses = []
        for _ in range(rng.randrange(9)):
            ids = rng.sample(range(len(domains)),
                             rng.randrange(1, len(domains) + 1))
            clauses.append({i: rng.choice(domains[i]) for i in ids})
        brute = [a for a in product(*domains)
                 if not any(all(a[i] == v for i, v in c.items())
                            for c in clauses)]
        got = solve_omissions(domains, clauses, all_solutions=True)
        assert set(got) == set(brute)
    print("PASS: A61 coupled-core 192 assignments -> 7 exact solutions")
    print("PASS: product bound for all component-edge compositions through c=18")
    print("PASS: 1000 deterministic random CSP comparisons")


if __name__ == "__main__":
    self_test()
