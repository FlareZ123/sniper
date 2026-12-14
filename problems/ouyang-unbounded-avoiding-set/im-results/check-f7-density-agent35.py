#!/usr/bin/env python3
"""Exact standard-library certificate for D3(F7^r)=54*7^(r-2), r>=2.

Rechecks A28's 4096 local inequalities, builds the bounded-cost row graph,
and independently uses dynamic programming (not the discovery DFS) to
exclude every length-seven closed walk with total slack at most 18.
Also checks the literal 54-occupancy witness. No numerical optimizer.
"""
import json
from collections import Counter
from pathlib import Path
from time import perf_counter

HERE = Path(__file__).resolve().parent
WIDTH = 7
MASKS = 1 << WIDTH
STATES = MASKS * MASKS
BUDGET = 18


def require(condition, message):
    if not condition:
        raise ValueError(message)


def patch_reward(z):
    bit = lambda i: (z >> i) & 1
    center = bit(5)
    empty = not (center or bit(9) or bit(6))
    private = center and (
        not (bit(9) or bit(6))
        or not (bit(1) or bit(2))
        or not (bit(4) or bit(8))
    )
    return center + empty + private


def column_pack(z, offset):
    return sum(((z >> (offset + 4*i)) & 7) << (3*i) for i in range(3))


def check_local_inequalities():
    tables = json.loads((HERE / "f7-potentials-agent28.json").read_text())
    row, col = tables["row"], tables["col"]
    require(len(row) == 256 and len(col) == 512, "wrong potential lengths")
    require(all(type(x) is int for x in row + col), "nonintegral potential")
    slack = []
    for z in range(4096):
        value = (162 - 144*patch_reward(z)
                 + row[z & 255] - row[(z >> 4) & 255]
                 + col[column_pack(z, 0)] - col[column_pack(z, 1)])
        require(value >= 0, f"negative local slack at patch {z}")
        slack.append(value)
    return slack


def build_row_graph(slack):
    # Row bits are columns 0..6. Each window wraps cyclically at column 6.
    windows = [[((row >> j) | (row << (WIDTH-j))) & 15
                for j in range(WIDTH)] for row in range(MASKS)]
    adj = [[] for _ in range(STATES)]
    histogram = Counter()
    triples_checked = 0
    for a in range(MASKS):
        for b in range(MASKS):
            state = a*MASKS+b
            base = [windows[a][j] + (windows[b][j] << 4)
                    for j in range(WIDTH)]
            for c in range(MASKS):
                # The sum is exactly seven nonnegative local patch slacks.
                cost = sum(slack[base[j] + (windows[c][j] << 8)]
                           for j in range(WIDTH))
                triples_checked += 1
                if cost <= BUDGET:
                    adj[state].append((b*MASKS+c, cost))
                    histogram[cost] += 1
    require(triples_checked == 1 << 21, "incomplete row-triple coverage")
    return adj, histogram, triples_checked


def exclude_closed_walks(adj):
    # For each start, retain the least cost of reaching a state in exactly
    # k transitions. Future options depend only on that state, so discarding
    # a more expensive path to the same state is exact. Nonnegative costs
    # justify discarding any prefix already above the total budget.
    starts = 0
    states_processed = 0
    edges_processed = 0
    for origin in range(STATES):
        starts += 1
        current = {origin: 0}
        for length in range(1, WIDTH+1):
            following = {}
            for state, cost in current.items():
                states_processed += 1
                for target, edge_cost in adj[state]:
                    edges_processed += 1
                    candidate = cost + edge_cost
                    if candidate <= BUDGET:
                        previous = following.get(target)
                        if previous is None or candidate < previous:
                            following[target] = candidate
            current = following
            if not current:
                break
        require(origin not in current,
                f"a length-seven low-slack closed walk exists at {origin}")
    require(starts == STATES, "incomplete initial-state coverage")
    return {"starts": starts, "states_processed": states_processed,
            "edges_processed": edges_processed,
            "low_slack_closed_walks": 0}


def check_witness():
    data = json.loads((HERE / "f7-witness54-agent35.json").read_text())
    require(data["moduli"] == [7, 7], "wrong witness group")
    targets = data["targets"]
    left, right = data["A"], data["D"]
    require(targets == [0, 1, 7], "wrong target normalization")
    require(len(left) == len(set(left)) == 26, "wrong left size")
    require(len(right) == len(set(right)) == 28, "wrong right size")
    require(all(0 <= x < 49 for x in left+right), "out-of-range witness")
    edges = []
    for a in left:
        for d in right:
            target = ((a % 7 - d % 7) % 7
                      + 7*((a // 7 - d // 7) % 7))
            if target in targets:
                edges.append((a, d, target))
    require(sorted(edges) == sorted(map(tuple, data["edges"])),
            "literal edge list differs from full cross-pair check")
    left_degrees = Counter(a for a, d, target in edges)
    right_degrees = Counter(d for a, d, target in edges)
    require(max(left_degrees.values()) <= 1, "repeated left endpoint")
    require(max(right_degrees.values()) <= 1, "repeated right endpoint")
    require(len(left)+len(right) == data["occupancy"] == 54,
            "wrong occupancy")
    return {"occupancy": 54, "left_size": len(left), "right_size": len(right),
            "cross_pairs_checked": len(left)*len(right), "edges": len(edges),
            "target_counts": dict(sorted(Counter(t for a, d, t in edges).items()))}


def main():
    start = perf_counter()
    slack = check_local_inequalities()
    adj, histogram, triples = build_row_graph(slack)
    exclusion = exclude_closed_walks(adj)
    witness = check_witness()
    print(json.dumps({
        "status": "PASS", "local_patches_checked": len(slack),
        "row_triples_checked": triples, "row_states": STATES,
        "retained_edges": sum(len(v) for v in adj),
        "nonempty_states": sum(bool(v) for v in adj),
        "edge_cost_histogram": dict(sorted(histogram.items())),
        "slack_budget": BUDGET, "walk_length": WIDTH,
        "exclusion": exclusion, "witness": witness,
        "elapsed_seconds": perf_counter()-start,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
