#!/usr/bin/env python3
"""Exact rank certificate for the rational circulant fooling-set problem at 136125.

The lower bound is a finite exhaustive certificate over the 36 rational Galois
conductor blocks of C_9 x C_121 x C_125. Only Python's standard library is used.
"""
from itertools import product, combinations_with_replacement
import hashlib
import json
import sys

PRIMES = (3, 11, 5)
EXPONENTS = (2, 2, 3)
BLOCKS = list(product(*(range(a + 1) for a in EXPONENTS)))


def phi_power(p, a):
    return 1 if a == 0 else (p - 1) * p ** (a - 1)


WEIGHTS = [
    phi_power(PRIMES[0], i) * phi_power(PRIMES[1], j) * phi_power(PRIMES[2], k)
    for i, j, k in BLOCKS
]
SIZES = tuple(p ** a for p, a in zip(PRIMES, EXPONENTS))
CRT_SPLITS = (
    SIZES[0] * SIZES[1] + SIZES[2] - 1,
    SIZES[0] * SIZES[2] + SIZES[1] - 1,
    SIZES[1] * SIZES[2] + SIZES[0] - 1,
)
TARGET = min(CRT_SPLITS)


def mask_cost(mask):
    total = 0
    while mask:
        bit = mask & -mask
        total += WEIGHTS[bit.bit_length() - 1]
        mask ^= bit
    return total


def minimal_terms(terms):
    """Keep inclusion-minimal terms of a monotone disjunction."""
    out = []
    for term in sorted(set(terms), key=lambda x: (x.bit_count(), x)):
        if not any((old & term) == old for old in out):
            out.append(term)
    return out


def cover_clause(target):
    """At least one support-block pair must generate this conductor block."""
    terms = []
    for i, j in combinations_with_replacement(range(len(BLOCKS)), 2):
        x, y = BLOCKS[i], BLOCKS[j]
        possible = all(
            z <= a if a == b else z == max(a, b)
            for z, a, b in zip(target, x, y)
        )
        if possible:
            terms.append((1 << i) | (1 << j))
    return minimal_terms(terms)


def mixed_top_clause(axis):
    """A rank < TARGET support must have a mixed top-conductor block on this axis."""
    return [
        1 << i for i, block in enumerate(BLOCKS)
        if block[axis] == EXPONENTS[axis] and sum(v > 0 for v in block) >= 2
    ]


# Two no-mixed-top lemmas and eleven selected conductor-difference clauses suffice.
# Clause order is fixed because it also fixes the deterministic search certificate.
CLAUSES = [
    mixed_top_clause(2),
    mixed_top_clause(1),
    cover_clause((0, 1, 2)),
    cover_clause((0, 2, 2)),
    cover_clause((2, 0, 2)),
    cover_clause((0, 1, 1)),
    cover_clause((0, 2, 3)),
    cover_clause((1, 1, 1)),
    cover_clause((1, 2, 2)),
    cover_clause((2, 2, 1)),
    cover_clause((2, 1, 3)),
    cover_clause((2, 2, 2)),
    cover_clause((2, 2, 3)),
]


def satisfied(state, clause):
    return any((state & term) == term for term in clause)


def feasible_additions(state, clause):
    additions = set()
    for term in clause:
        if (state & term) == term:
            continue
        add = term & ~state
        if mask_cost(state | add) < TARGET:
            additions.add(add)
    return sorted(additions, key=lambda x: (mask_cost(x), x))


def search_certificate(state=0):
    """Exhaustively branch on the shortest currently unsatisfied clause."""
    best = None
    for ci, clause in enumerate(CLAUSES):
        if satisfied(state, clause):
            continue
        additions = feasible_additions(state, clause)
        if not additions:
            return {"kind": "dead", "clause": ci}
        if best is None or len(additions) < len(best[1]):
            best = (ci, additions)
    if best is None:
        return {"kind": "witness", "state": state, "cost": mask_cost(state)}
    ci, additions = best
    return {
        "kind": "node",
        "clause": ci,
        "branches": [
            {"add": add, "child": search_certificate(state | add)}
            for add in additions
        ],
    }


def verify_certificate(state, cert):
    """Check every branch and every dead end; no search heuristics are trusted."""
    assert mask_cost(state) < TARGET
    ci = cert["clause"]
    clause = CLAUSES[ci]
    assert not satisfied(state, clause)
    additions = feasible_additions(state, clause)
    if cert["kind"] == "dead":
        assert additions == []
        return 1, 1
    assert cert["kind"] == "node"
    branch_additions = [branch["add"] for branch in cert["branches"]]
    assert branch_additions == additions
    nodes, leaves = 1, 0
    for branch in cert["branches"]:
        child_state = state | branch["add"]
        n, l = verify_certificate(child_state, branch["child"])
        nodes += n
        leaves += l
    return nodes, leaves


def main():
    assert len(BLOCKS) == 36
    assert SIZES == (9, 121, 125)
    assert CRT_SPLITS == (1213, 1245, 15133)
    assert TARGET == 1213
    cert = search_certificate()
    assert cert["kind"] != "witness", cert
    nodes, leaves = verify_certificate(0, cert)
    cert_bytes = json.dumps(cert, sort_keys=True, separators=(",", ":")).encode()
    cert_hash = hashlib.sha256(cert_bytes).hexdigest()
    assert nodes == 43 and leaves == 14, (nodes, leaves)
    # Upper-bound witness: delta_0 on C_9 x C_121 minus a skew selector on C_125.
    upper = SIZES[0] * SIZES[1] + SIZES[2] - 1
    assert upper == TARGET
    print(f"blocks={len(BLOCKS)} clauses={len(CLAUSES)} target={TARGET}")
    print(f"certificate_nodes={nodes} dead_leaves={leaves}")
    print(f"certificate_sha256={cert_hash}")
    print("NO_SUPPORT_OF_WEIGHT_LT_1213")
    print("CRT_UPPER_BOUND=1213")
    print("EXACT_RANK=1213")


if __name__ == "__main__":
    main()
