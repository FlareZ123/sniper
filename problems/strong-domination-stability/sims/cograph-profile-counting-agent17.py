#!/usr/bin/env python3
"""Whole-profile cograph reference: weighted stability and exact multiplicities.

profile_dp retains (order, entire capped threshold profile). Each value is
[all_residual_count, minimum_deletion_cost, minimum_cost_count, retained_mask].
analyze defaults to cap=original_gamma+1 for stability and all three change
polynomials by deletion cardinality. The optional richer exact-gamma spectrum
uses a separate uncapped (cap=n) pass if necessary; that extra pass is NOT
claimed to have an XP bound in the original gamma. Nonnegative rational weights
are supported exactly. No weight budgets are enumerated. This reference stores
 dense profiles and bitmask witnesses rather than the compact proof encoding.
 A null objective cost means no qualifying deletion exists.

Run --selftest, or --graph-json FILE with {"adjacency":[bitmasks],"weights":[...]}.
The independent oracle enumerates residuals and selected sets without a cotree.
"""
import argparse
from collections import Counter
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import random


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def components(adj, mask, complement=False):
    todo, result = mask, []
    while todo:
        front = todo & -todo
        todo ^= front
        comp = 0
        while front:
            bit = front & -front
            front ^= bit
            v = bit.bit_length() - 1
            comp |= bit
            nb = ((mask & ~adj[v] & ~bit) if complement else adj[v]) & todo
            todo ^= nb
            front |= nb
        result.append(comp)
    return result


def cotree(adj, mask=None):
    if mask is None:
        mask = (1 << len(adj)) - 1
    if not mask:
        return None
    if mask & (mask - 1) == 0:
        return ("leaf", mask.bit_length() - 1)
    parts = components(adj, mask)
    operation = "union"
    if len(parts) == 1:
        parts = components(adj, mask, True)
        operation = "join"
    if len(parts) == 1:
        raise ValueError("Graph is not a cograph")
    children = [cotree(adj, part) for part in parts]
    result = children[0]
    for child in children[1:]:
        result = (operation, result, child)
    return result


def validate(adj, weights):
    n = len(adj)
    full = (1 << n) - 1
    for v, row in enumerate(adj):
        if not isinstance(row, int) or row < 0 or row & ~full or row & (1 << v):
            raise ValueError("Adjacency must be loopless bitmasks on n vertices")
        for u in vertices(row):
            if not adj[u] & (1 << v):
                raise ValueError("Adjacency must be symmetric")
    if weights is None:
        weights = [1] * n
    if len(weights) != n:
        raise ValueError("One deletion weight is required per vertex")
    result = [w if isinstance(w, int) else Fraction(str(w)) for w in weights]
    if any(w < 0 for w in result):
        raise ValueError("Deletion weights must be nonnegative")
    return result


def query(profile, threshold):
    return profile[min(len(profile) - 1, max(0, threshold))]


def deficiency(profile):
    return next(t - 1 for t, value in enumerate(profile) if value)


def combine(operation, left, right, cap):
    a, p = left
    b, q = right
    if not a:
        return right
    if not b:
        return left
    if operation == "join":
        alpha, beta = deficiency(p), deficiency(q)
        if alpha > beta:
            a, b, p, q, alpha, beta = b, a, q, p, beta, alpha
    values = []
    for t in range(a + b + 1):
        if operation == "union":
            value = query(p, t - b) + query(q, t - a)
        elif alpha < beta:
            value = query(p, t)
            if t > beta:
                value = min(value, 1 + query(p, beta))
        else:
            value = 0 if t <= alpha else min(query(p, t), query(q, t), 2)
        values.append(min(cap, value))
    return a + b, tuple(values)


def original_profile(tree, cap):
    if tree is None:
        return 0, (0,)
    if tree[0] == "leaf":
        return 1, (0, 1)
    return combine(tree[0], original_profile(tree[1], cap),
                   original_profile(tree[2], cap), cap)


def merge(table, key, total, cost, ties, witness):
    old = table.get(key)
    if old is None:
        table[key] = [total, cost, ties, witness]
        return
    old[0] += total
    if cost < old[1]:
        old[1], old[2], old[3] = cost, ties, witness
    elif cost == old[1]:
        old[2] += ties
        old[3] = min(old[3], witness)


def profile_dp(tree, weights, cap, stats=None):
    if tree is None:
        table = {(0, (0,)): [1, 0, 1, 0]}
    elif tree[0] == "leaf":
        v = tree[1]
        table = {
            (0, (0,)): [1, weights[v], 1, 0],
            (1, (0, 1)): [1, 0, 1, 1 << v],
        }
    else:
        left = profile_dp(tree[1], weights, cap, stats)
        right = profile_dp(tree[2], weights, cap, stats)
        table = {}
        for lk, lv in left.items():
            for rk, rv in right.items():
                key = combine(tree[0], lk, rk, cap)
                merge(table, key, lv[0] * rv[0], lv[1] + rv[1],
                      lv[2] * rv[2], lv[3] | rv[3])
    if stats is not None:
        stats["dp_states"] += len(table)
    return table


def objectives(table, gamma, n):
    predicates = {
        "down": lambda value: value < gamma,
        "up": lambda value: value > gamma,
        "full": lambda value: value != gamma,
    }
    result = {}
    for name, predicate in predicates.items():
        best, ties, witness, total = None, 0, None, 0
        for (order, profile), rec in table.items():
            if not predicate(profile[-1]):
                continue
            total += rec[0]
            if best is None or rec[1] < best:
                best, ties, witness = rec[1], rec[2], rec[3]
            elif rec[1] == best:
                ties += rec[2]
                witness = min(witness, rec[3])
        result[name] = {
            "cost": best, "minimum_cost_count": ties,
            "all_qualifying_residuals": total,
            "witness_retained": witness,
            "witness_deleted": None if witness is None else ((1 << n) - 1) ^ witness,
        }
    return result


def spectrum(table, n):
    result = Counter()
    for (order, profile), rec in table.items():
        result[n - order, profile[-1]] += rec[0]
    return result


def change_polynomials(table, gamma, n):
    """Counts of all residuals by deletion cardinality and change direction."""
    result = {name: Counter() for name in ("full", "down", "up")}
    for (order, profile), rec in table.items():
        value = profile[-1]
        if value != gamma:
            result["full"][n - order] += rec[0]
        if value < gamma:
            result["down"][n - order] += rec[0]
        if value > gamma:
            result["up"][n - order] += rec[0]
    return result


def analyze(adj, weights=None, exact_polynomial=False):
    weights = validate(adj, weights)
    tree = cotree(adj)
    n = len(adj)
    gamma = original_profile(tree, n + 1)[1][-1]
    cap = gamma + 1
    table = profile_dp(tree, weights, cap)
    exact_table = table
    if exact_polynomial and cap < n:
        exact_table = profile_dp(tree, weights, n)
    return {
        "gamma": gamma, "cap": cap, "states": table,
        "objectives": objectives(table, gamma, n),
        "change_polynomials": change_polynomials(table, gamma, n),
        "capped_spectrum": spectrum(table, n),
        "exact_gamma_spectrum": spectrum(exact_table, n) if exact_polynomial else None,
    }


def brute_profile(adj, retained, stats=None):
    vs = list(vertices(retained))
    r = len(vs)
    degrees = {v: (adj[v] & retained).bit_count() for v in vs}
    targets = [sum(1 << v for v in vs if r - 1 - degrees[v] < t)
               for t in range(r + 1)]
    best = [r] * (r + 1)
    selected = retained
    while True:
        if stats is not None:
            stats["selected_sets"] += 1
        covered = selected
        for u in vertices(selected):
            for v in vertices(adj[u] & retained):
                if degrees[u] >= degrees[v]:
                    covered |= 1 << v
        size = selected.bit_count()
        for t, target in enumerate(targets):
            if not target & ~covered:
                best[t] = min(best[t], size)
        if not selected:
            break
        selected = (selected - 1) & retained
    return tuple(best)


def brute_tables(adj, weights, cap, stats):
    n = len(adj)
    full = (1 << n) - 1
    total_weight = sum(weights)
    table, polynomial = {}, Counter()
    direct = {name: [None, 0, None, 0] for name in ('down', 'up', 'full')}
    gamma = cap - 1
    for retained in range(1 << n):
        stats["induced_residuals"] += 1
        exact = brute_profile(adj, retained, stats)
        key = retained.bit_count(), tuple(min(cap, value) for value in exact)
        cost = total_weight - sum(weights[v] for v in vertices(retained))
        merge(table, key, 1, cost, 1, retained)
        polynomial[n - retained.bit_count(), exact[-1]] += 1
        for name, qualifies in (
                ("down", exact[-1] < gamma),
                ("up", exact[-1] > gamma),
                ("full", exact[-1] != gamma)):
            if not qualifies:
                continue
            record = direct[name]
            record[3] += 1
            if record[0] is None or cost < record[0]:
                record[0], record[1], record[2] = cost, 1, retained
            elif cost == record[0]:
                record[1] += 1
                record[2] = min(record[2], retained)
    direct = {
        name: {
            "cost": rec[0], "minimum_cost_count": rec[1],
            "all_qualifying_residuals": rec[3],
            "witness_retained": rec[2],
            "witness_deleted": None if rec[2] is None else full ^ rec[2],
        } for name, rec in direct.items()
    }
    return table, polynomial, direct, exact[-1]


def labeled_graph(n, edge_mask):
    adj = [0] * n
    k = 0
    for u in range(n):
        for v in range(u + 1, n):
            if edge_mask & (1 << k):
                adj[u] |= 1 << v
                adj[v] |= 1 << u
            k += 1
    return adj


def random_cograph(n, rng):
    adj = [0] * n
    def rec(vs):
        if len(vs) <= 1:
            return
        rng.shuffle(vs)
        cut = rng.randrange(1, len(vs))
        left, right = vs[:cut], vs[cut:]
        rec(left)
        rec(right)
        if rng.randrange(2):
            for u in left:
                for v in right:
                    adj[u] |= 1 << v
                    adj[v] |= 1 << u
    rec(list(range(n)))
    return adj


def selftest():
    stats = Counter()
    labeled_counts, sample_counts = [], {}
    index = 0
    def check(adj):
        nonlocal index
        n = len(adj)
        weights = [0] * n if index % 5 == 0 else [
            (3 * v + index + n) % 4 for v in range(n)]
        index += 1
        stats["all_zero_weight_cases"] += int(not any(weights))
        tree = cotree(adj)
        gamma = original_profile(tree, n + 1)[1][-1]
        cap = gamma + 1
        table = profile_dp(tree, weights, cap, stats)
        oracle, poly, direct, actual_gamma = brute_tables(adj, weights, cap, stats)
        assert table == oracle, ("profile/cost/count/witness mismatch", adj, weights)
        assert sum(rec[0] for rec in table.values()) == 1 << n
        assert objectives(table, gamma, n) == direct
        assert gamma == actual_gamma
        exact_table = table if cap >= n else profile_dp(tree, weights, n, stats)
        assert spectrum(exact_table, n) == poly, ("exact spectrum mismatch", adj)
        expected_changes = {name: Counter() for name in ("full", "down", "up")}
        for (deleted, actual), count in poly.items():
            if actual != gamma:
                expected_changes["full"][deleted] += count
            if actual < gamma:
                expected_changes["down"][deleted] += count
            if actual > gamma:
                expected_changes["up"][deleted] += count
        assert change_polynomials(table, gamma, n) == expected_changes
        stats["change_polynomials_compared"] += 3
        stats["graphs"] += 1
        stats["root_profile_states_compared"] += len(table)
        stats["objective_summaries_compared"] += 3
        stats["polynomial_coefficients_compared"] += len(poly)
    for n in range(6):
        count = 0
        for edge_mask in range(1 << (n * (n - 1) // 2)):
            adj = labeled_graph(n, edge_mask)
            try:
                cotree(adj)
            except ValueError:
                continue
            check(adj)
            count += 1
        labeled_counts.append(count)
    assert labeled_counts == [1, 1, 2, 8, 52, 472]
    rng = random.Random(170717)
    for n in (6, 7, 8):
        for _ in range(6):
            check(random_cograph(n, rng))
        sample_counts[str(n)] = 6
    # Exercise rational costs, not just integer and zero-weight cases.
    adj = labeled_graph(4, 0b001101)
    try:
        tree = cotree(adj)
    except ValueError:
        adj = [2, 1, 8, 4]
        tree = cotree(adj)
    weights = validate(adj, ["0", "1/3", "2/3", "1/3"])
    gamma = original_profile(tree, 5)[1][-1]
    table = profile_dp(tree, weights, gamma + 1)
    oracle, _, direct, actual_gamma = brute_tables(adj, weights, gamma + 1, Counter())
    assert table == oracle
    assert objectives(table, gamma, len(adj)) == direct
    assert gamma == actual_gamma
    default_result = analyze(adj, weights)
    assert default_result["exact_gamma_spectrum"] is None
    assert default_result["change_polynomials"] == change_polynomials(table, gamma, len(adj))
    report = {
        "status": "PASS",
        "source_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "source_path": "problems/strong-domination-stability/sims/cograph-profile-counting-agent17.py",
        "execution": "Exact source executed in one Python process",
        "labeled_cographs_by_order_0_to_5": labeled_counts,
        "sampled_cographs_by_order": sample_counts,
        "seed": 170717,
        "rational_weight_case": "PASS",
        "counts": dict(stats),
        "checks": [
            "Every attainable capped root profile and its total residual multiplicity",
            "Minimum cost, minimum-cost multiplicity, and canonical actual retained witness",
            "Full/downward/upward cost and witness-count summaries",
            "Full/down/up change polynomials from cap=original_gamma+1",
            "Optional exact-gamma spectrum from a separate cap=n pass where needed",
            "Empty-child complete deletion cost and all-zero deletion weights",
        ],
        "scope": "Small exact reference checks; no general performance certificate",
        "default_scope": "XP capped profiles suffice for weighted stability, multiplicities, and all three change polynomials",
        "exact_gamma_spectrum_scope": "The optional richer cap=n pass is not claimed XP in original gamma",
    }
    destination = Path(__file__).with_name(Path(__file__).stem + "-checks.json")
    destination.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, sort_keys=True))
    return report


def json_cost(value):
    if isinstance(value, Fraction):
        return str(value)
    raise TypeError(type(value).__name__)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--selftest", action="store_true")
    parser.add_argument("--graph-json")
    parser.add_argument("--exact-gamma-spectrum", action="store_true",
                        help="Enable the optional uncapped spectrum pass beyond the original-gamma XP guarantee")
    args = parser.parse_args()
    if args.graph_json:
        model = json.loads(Path(args.graph_json).read_text(encoding="utf-8"))
        result = analyze(model["adjacency"], model.get("weights"),
                         exact_polynomial=args.exact_gamma_spectrum)
        result["states"] = [
            {"order": key[0], "profile": key[1], "all_residual_count": rec[0],
             "minimum_cost": rec[1], "minimum_cost_count": rec[2],
             "witness_retained": rec[3]}
            for key, rec in sorted(result["states"].items())
        ]
        result["change_polynomials"] = {
            name: [poly.get(k, 0) for k in range(len(model["adjacency"]) + 1)]
            for name, poly in result["change_polynomials"].items()
        }
        for name in ("capped_spectrum", "exact_gamma_spectrum"):
            if result[name] is not None:
                result[name] = [{"deleted": s, "gamma": g, "count": count}
                                for (s, g), count in sorted(result[name].items())]
        print(json.dumps(result, default=json_cost, indent=2))
    else:
        selftest()


if __name__ == "__main__":
    main()
