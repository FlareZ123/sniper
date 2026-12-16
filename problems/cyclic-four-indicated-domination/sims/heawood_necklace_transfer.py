#!/usr/bin/env python3
"""Exact small-cell upper-bound certificate for edge-punctured Heawood necklaces.

All costs are twice the number of moves. The credited table subtracts one unit
if an output activation occurs. No full-necklace state space is enumerated.
"""
from itertools import combinations
import hashlib
import json


def graph():
    n = 14
    edges = [(v, 4+j) for j, uv in enumerate(combinations(range(4), 2)) for v in uv]
    for p, pair in enumerate([(0, 5), (1, 4), (2, 3)]):
        edges += [(10+p, 4+j) for j in pair]
    edges += [(13, 11), (13, 12)]  # The omitted Heawood edge is 10--13.
    return n, edges, 10, 13


def main():
    n, edges, incoming, outgoing = graph()
    neighbors = [1 << v for v in range(n)]
    for u, v in edges:
        neighbors[u] |= 1 << v
        neighbors[v] |= 1 << u
    responses = [[x for x in range(n) if neighbors[u] >> x & 1] for u in range(n)]
    full = (1 << n)-1
    internal = [0]*(full+1)
    boundary = [0]*(full+1)
    credited = [0]*(full+1)
    for undominated in range(1, full+1):
        best_internal = best_boundary = best_credited = 2*n+2
        for u in range(n):
            if not (undominated >> u & 1):
                continue
            worst_i = worst_b = worst_c = -2*n
            for x in responses[u]:
                rest = undominated & ~neighbors[x]
                worst_i = max(worst_i, internal[rest])
                worst_b = max(worst_b, boundary[rest])
                # Selecting the outgoing port activates its outside neighbor.
                value = boundary[rest]-1 if x == outgoing else credited[rest]
                worst_c = max(worst_c, value)
            if u in (incoming, outgoing):
                rest = undominated ^ (1 << u)
                # An outside response dominates only the indicated port locally.
                worst_b = max(worst_b, boundary[rest])
                value = boundary[rest]-1 if u == outgoing else credited[rest]
                worst_c = max(worst_c, value)
            best_internal = min(best_internal, 2+worst_i)
            best_boundary = min(best_boundary, 2+worst_b)
            best_credited = min(best_credited, 2+worst_c)
        internal[undominated] = best_internal
        boundary[undominated] = best_boundary
        credited[undominated] = best_credited
    assert internal[full] == 14 and boundary[full] == 16
    rows = []
    for incoming_status in range(3):
        for outgoing_status in range(3):
            killed = 0
            for p, status in [(incoming, incoming_status), (outgoing, outgoing_status)]:
                killed |= 0 if status == 0 else (1 << p if status == 1 else neighbors[p])
            mask = full & ~killed
            input_credit = int(incoming_status != 0)
            assert credited[mask]+input_credit <= 15
            rows.append({'incoming_status': incoming_status, 'outgoing_status': outgoing_status,
                         'boundary_value_scaled2': boundary[mask],
                         'credited_value_scaled2': credited[mask],
                         'credited_plus_input_scaled2': credited[mask]+input_credit})
    # The first optimal indication is a reproducible detail, not a premise.
    first_actions = []
    for u in range(n):
        worst = max(boundary[full & ~neighbors[x]]-1 if x == outgoing
                    else credited[full & ~neighbors[x]] for x in responses[u])
        if u in (incoming, outgoing):
            worst = max(worst, boundary[full ^ (1 << u)]-1 if u == outgoing
                        else credited[full ^ (1 << u)])
        if 2+worst == credited[full]:
            first_actions.append(u)
    payload = json.dumps({'internal': internal, 'boundary': boundary, 'credited': credited}, separators=(',', ':'))
    out = {'graph': {'vertices': n, 'edges': edges, 'incoming': incoming, 'outgoing': outgoing},
           'states_per_table': full+1, 'integer_cost_scale': 2,
           'initial_internal_value': internal[full]//2,
           'initial_boundary_value': boundary[full]//2,
           'boundary_state_statuses': {'0': 'untouched', '1': 'port dominated', '2': 'port selected; closed neighborhood dominated'},
           'nine_initial_states': rows, 'optimal_fresh_credited_first_indications': first_actions,
           'all_three_tables_sha256': hashlib.sha256(payload.encode()).hexdigest(),
           'proved_necklace_upper_bound': 'ceil(15*r/2) for r>=2',
           'proved_asymptotic_ratio_upper_bound': '15/28 < 7/13',
           'status': 'author-level exact transfer obstruction; not a solution of Question 5.1'}
    print(json.dumps(out, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
