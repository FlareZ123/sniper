#!/usr/bin/env python3
"""Independent exact indicated-domination certificate for PG(2, 2).

Python 3.10+, standard library only.  No rank or rank-saving calculation.
Run without arguments for a deterministic JSON report.  --certificate FILE
writes three concatenated byte arrays: V[16384], D[16384], S[16384*14].
D[U] is an upper-strategy indication; S[14*U+i] is a lower-strategy reply.
Unused policy entries equal 255.  All state and vertex indices are zero-based.
The verifier checks both strategy inequalities at every nonempty subset.

Agent53 research companion, 2026-12-04; not a separate reviewer identity.
"""

import argparse
from collections import Counter
import hashlib
import itertools
import json
from pathlib import Path


N = 14
STATES = 1 << N
FULL = STATES - 1


def elements(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def fano_graph():
    """Points and line normals are the seven nonzero vectors in F_2^3."""
    adjacent = [set() for _ in range(N)]
    for p, normal in itertools.product(range(1, 8), repeat=2):
        if (p & normal).bit_count() % 2 == 0:
            adjacent[p - 1].add(6 + normal)
            adjacent[6 + normal].add(p - 1)
    # Check the incidence-plane axioms directly before solving the game.
    assert all(len(a) == 3 for a in adjacent)
    for side in (range(7), range(7, 14)):
        for x, y in itertools.combinations(side, 2):
            assert len(adjacent[x] & adjacent[y]) == 1
    assert all(i in adjacent[j] for i in range(N) for j in adjacent[i])
    closed = [tuple(sorted(a | {i})) for i, a in enumerate(adjacent)]
    masks = [sum(1 << j for j in ns) for ns in closed]
    return closed, masks


def solve(closed, masks):
    """Bottom-up minimax on all subsets; proper submasks have smaller index."""
    values = bytearray(STATES)
    dominator = bytearray([255]) * STATES
    staller = bytearray([255]) * (STATES * N)
    reply_count = 0
    for state in range(1, STATES):
        best = N + 1
        for indication in elements(state):
            worst = -1
            reply = None
            for selection in closed[indication]:
                residual = state & ~masks[selection]
                assert 0 <= residual < state
                score = 1 + values[residual]
                reply_count += 1
                if score > worst:
                    worst, reply = score, selection
            staller[N * state + indication] = reply
            if worst < best:
                best = worst
                dominator[state] = indication
        values[state] = best
    return values, dominator, staller, reply_count


def verify(closed, masks, values, dominator, staller):
    """Check witness inequalities, without recomputing a min or max.

    D witnesses: every reply has 1+V(residual) <= V(state).
    S witnesses: for each indication, one reply has 1+V(residual) >= V(state).
    Induction over strict submasks proves these are matching strategies.
    """
    assert values[0] == 0 and dominator[0] == 255
    upper_checks = lower_checks = 0
    for state in range(1, STATES):
        chosen = dominator[state]
        assert state & (1 << chosen)
        for reply in closed[chosen]:
            residual = state & ~masks[reply]
            assert residual < state
            assert 1 + values[residual] <= values[state]
            upper_checks += 1
        for indicated in elements(state):
            reply = staller[N * state + indicated]
            assert reply in closed[indicated]
            residual = state & ~masks[reply]
            assert residual < state
            assert 1 + values[residual] >= values[state]
            lower_checks += 1
    return upper_checks, lower_checks


def label(vertex):
    return ("P" + str(vertex + 1)) if vertex < 7 else ("L" + str(vertex - 6))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--certificate", type=Path)
    args = parser.parse_args()
    closed, masks = fano_graph()
    values, d_policy, s_policy, reply_count = solve(closed, masks)
    upper_checks, lower_checks = verify(closed, masks, values, d_policy, s_policy)
    certificate = bytes(values + d_policy + s_policy)
    if args.certificate:
        args.certificate.write_bytes(certificate)

    state = FULL
    trace = []
    while state:
        indication = d_policy[state]
        reply = s_policy[N * state + indication]
        residual = state & ~masks[reply]
        trace.append({
            "state": state, "value": values[state],
            "indication": label(indication), "selection": label(reply),
            "newly_dominated": [label(v) for v in elements(state ^ residual)],
            "residual": residual,
        })
        state = residual

    histogram = Counter(values)
    by_size = []
    for size in range(N + 1):
        c = Counter(values[u] for u in range(STATES) if u.bit_count() == size)
        by_size.append({"size": size, "values": dict(sorted(c.items()))})
    report = {
        "graph": "PG(2,2) incidence graph; dot-product coordinates over F_2",
        "vertices": N, "states": STATES, "full_state_value": values[FULL],
        "reply_transitions_evaluated": reply_count,
        "upper_strategy_inequalities_checked": upper_checks,
        "lower_strategy_inequalities_checked": lower_checks,
        "value_table_sha256": hashlib.sha256(values).hexdigest(),
        "certificate_bytes": len(certificate),
        "certificate_sha256": hashlib.sha256(certificate).hexdigest(),
        "value_histogram": dict(sorted(histogram.items())),
        "values_by_state_size": by_size,
        "full_opening_action_values": {
            label(i): 1 + values[FULL & ~masks[s_policy[N * FULL + i]]]
            for i in range(N)
        },
        "closed_neighborhoods": {
            label(i): [label(j) for j in closed[i]] for i in range(N)
        },
        "deterministic_optimal_play": trace,
        "verified": True,
    }
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
