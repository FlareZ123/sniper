#!/usr/bin/env python3
"""Differential test for the exact conductor-cover branch-and-bound engine.

For small random instances, compare every inclusion-minimal feasible support
against an independent exhaustive subset enumeration. Projection clauses
include both unconditional lower bounds and conditional mixed-block escapes.
"""
import random
import subprocess
import sys

RNG = random.Random(20261215)


def feasible(mask, weights, clauses, projections, threshold):
    total = sum(weights[i] for i in range(len(weights)) if mask >> i & 1)
    if total >= threshold:
        return False
    for clause in clauses:
        if not any((option & mask) == option for option in clause):
            return False
    for lower, mixed, projected_weights, images in projections:
        image = 0
        for i in range(len(weights)):
            if mask >> i & 1:
                image |= images[i]
        if mixed and image & mixed:
            continue
        projected_cost = sum(
            projected_weights[j]
            for j in range(len(projected_weights))
            if image >> j & 1
        )
        if projected_cost < lower:
            return False
    return True


def run_case(executable, case):
    n = RNG.randint(1, 9)
    threshold = RNG.randint(4, 17)
    weights = [RNG.randint(1, min(7, threshold - 1)) for _ in range(n)]

    clauses = []
    for _ in range(RNG.randint(0, 5)):
        options = set()
        for _ in range(RNG.randint(1, 5)):
            bits = RNG.sample(range(n), RNG.randint(1, min(2, n)))
            option = sum(1 << i for i in bits)
            if sum(weights[i] for i in bits) < threshold:
                options.add(option)
        clauses.append(sorted(options))

    projections = []
    for _ in range(RNG.randint(0, 2)):
        m = RNG.randint(1, min(4, n))
        labels = list(range(m)) + [RNG.randrange(m) for _ in range(n - m)]
        RNG.shuffle(labels)
        images = [1 << j for j in labels]
        minimum_weights = [
            min(weights[i] for i in range(n) if images[i] == 1 << j)
            for j in range(m)
        ]
        projected_weights = [
            RNG.randint(1, minimum_weights[j]) for j in range(m)
        ]
        lower = RNG.randint(1, sum(projected_weights))
        mixed = RNG.randrange(1 << m)
        projections.append((lower, mixed, projected_weights, images))

    input_lines = [
        f"{n} {threshold} {len(clauses)} {len(projections)}",
        " ".join(map(str, weights)),
    ]
    for clause in clauses:
        input_lines.append(" ".join(map(str, [len(clause)] + clause)))
    for lower, mixed, projected_weights, images in projections:
        input_lines.append(
            " ".join(
                map(
                    str,
                    [lower, mixed, len(projected_weights)]
                    + projected_weights
                    + images,
                )
            )
        )

    output = subprocess.check_output(
        [executable], input=("\n".join(input_lines) + "\n").encode()
    ).decode().splitlines()
    nodes, count = map(int, output[0].split())
    actual = {int(line.split()[1]) for line in output[1:]}
    assert len(actual) == count, (case, "duplicate engine masks", output)

    feasible_masks = [
        mask
        for mask in range(1 << n)
        if feasible(mask, weights, clauses, projections, threshold)
    ]
    expected = {
        mask
        for mask in feasible_masks
        if not any(
            smaller != mask and (smaller & mask) == smaller
            for smaller in feasible_masks
        )
    }
    assert actual == expected, (
        case,
        n,
        threshold,
        weights,
        clauses,
        projections,
        actual,
        expected,
        output,
    )
    return nodes, count


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: test_cover_engine54.py PATH_TO_ENGINE")
    stats = [run_case(sys.argv[1], case) for case in range(500)]
    print("PASS", len(stats), "random exact differential cases")
    print("C++ DFS nodes:", sum(nodes for nodes, _ in stats))
    print("minimal masks checked:", sum(count for _, count in stats))


if __name__ == "__main__":
    main()
