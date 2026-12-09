#!/usr/bin/env python3
"""Exact diagnostics for cover-congestion scramble transfer. Standard library only.

This checks finite certificates and seeded families; it is not an exhaustive
proof over all graphs, nor an implementation of a general scramble FPT solver.
"""

from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations, product
import json
from math import isqrt
from pathlib import Path
import random

SEED = 220154


def adjacency(n, edges):
    out = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        out[u].append((v, i))
        out[v].append((u, i))
    return out


def connected(mask, adj):
    if not mask:
        return False
    start = (mask & -mask).bit_length() - 1
    seen = 1 << start
    queue = [start]
    for u in queue:
        for v, _ in adj[u]:
            if mask >> v & 1 and not seen >> v & 1:
                seen |= 1 << v
                queue.append(v)
    return seen == mask


def cut_capacity(mask, edges):
    return sum(((mask >> u) ^ (mask >> v)) & 1 for u, v in edges)


def family_numbers(n, edges, eggs):
    """Direct enumeration of vertex hitters and separating edge-cut shores."""
    eggs = tuple(set(eggs))
    full = (1 << n) - 1
    h = n
    for d in range(1 << n):
        if d.bit_count() < h and all(d & egg for egg in eggs):
            h = d.bit_count()
    e = None
    for shore in range(1, full):
        if not shore & 1:
            continue
        other = full ^ shore
        if (any(egg & shore == egg for egg in eggs)
                and any(egg & other == egg for egg in eggs)):
            c = cut_capacity(shore, edges)
            e = c if e is None else min(e, c)
    return h, e


def minimum_cover(n, edges):
    if not edges:
        return 0
    for size in range(n + 1):
        for c in combinations(range(n), size):
            mask = sum(1 << v for v in c)
            if all((mask >> u & 1) or (mask >> v & 1) for u, v in edges):
                return mask
    raise AssertionError("No vertex cover")


def verify_model(hn, hedges, gn, gedges, branch, paths):
    assert len(set(branch)) == hn and len(paths) == len(hedges)
    # All test hosts are simple; targets may have parallel edge occurrences.
    gedge_set = {tuple(sorted(e)) for e in gedges}
    assert len(gedge_set) == len(gedges)
    owners = {}
    used_at = defaultdict(list)
    branch_set = set(branch)
    for i, ((u, v), path) in enumerate(zip(hedges, paths)):
        assert path[0] == branch[u] and path[-1] == branch[v]
        assert len(set(path)) == len(path)
        assert not (set(path[1:-1]) & branch_set)
        for x in path[1:-1]:
            used_at[x].append(i)
        for a, b in zip(path, path[1:]):
            key = tuple(sorted((a, b)))
            assert key in gedge_set and key not in owners
            owners[key] = i
    costs = [1 if x in branch_set else 0 for x in range(gn)]
    covers = {}
    for x, ee in used_at.items():
        cover = minimum_cover(hn, [hedges[i] for i in ee])
        costs[x] = cover.bit_count()
        covers[x] = cover
    return max(costs), costs, covers


def pull_egg(egg, hadj, branch, paths):
    start = (egg & -egg).bit_length() - 1
    queue = [start]
    visited = 1 << start
    result = 1 << branch[start]
    for u in queue:
        for v, i in hadj[u]:
            if egg >> v & 1 and not visited >> v & 1:
                visited |= 1 << v
                queue.append(v)
                for x in paths[i]:
                    result |= 1 << x
    assert visited == egg
    return result


def seeded_transfer_checks():
    rng = random.Random(SEED)
    stats = {"models": 0, "families": 0, "weighted_hitter_checks": 0,
             "strict_cover_savings_models": 0, "congestion_values": []}
    seen_rho = set()
    for rho in (1, 2, 3):
        for trial in range(12):
            hn = 2 * rho + trial % 3
            hub = hn
            gn = hn + 1
            # A connected random branch graph, with a matching routed via hub.
            direct = {(v, v + 1) for v in range(hn - 1)}
            for u, v in combinations(range(hn), 2):
                if rng.randrange(4) == 0:
                    direct.add((u, v))
            matching_vertices = rng.sample(range(hn), 2 * rho)
            lifted = [tuple(matching_vertices[i:i + 2])
                      for i in range(0, 2 * rho, 2)]
            hedges = sorted(direct) + lifted
            gedges = sorted(direct) + [(v, hub) for v in matching_vertices]
            paths = [[u, v] for u, v in sorted(direct)]
            paths += [[u, hub, v] for u, v in lifted]
            branch = list(range(hn))
            actual, costs, covers = verify_model(
                hn, hedges, gn, gedges, branch, paths)
            assert actual == rho
            seen_rho.add(actual)
            hadj = adjacency(hn, hedges)
            gadj = adjacency(gn, gedges)
            eggs = [s for s in range(1, 1 << hn) if connected(s, hadj)]
            lifted_eggs = {e: pull_egg(e, hadj, branch, paths) for e in eggs}
            assert all(connected(e, gadj) for e in lifted_eggs.values())
            for _ in range(24):
                family = rng.sample(eggs, rng.randrange(1, min(18, len(eggs)) + 1))
                image = set(lifted_eggs[e] for e in family)
                h, e = family_numbers(hn, hedges, family)
                hh, ee = family_numbers(gn, gedges, image)
                assert hh >= (h + rho - 1) // rho
                assert e is not None or ee is None
                if e is not None and ee is not None:
                    assert ee >= e
                # Check the stronger weighted statement against EVERY hitter.
                for d in range(1 << gn):
                    if all(d & egg for egg in image):
                        cost = sum(costs[x] for x in range(gn) if d >> x & 1)
                        assert cost >= h
                        stats["weighted_hitter_checks"] += 1
                stats["families"] += 1
            stats["models"] += 1

    # A two-edge star through the hub has path count two but cover cost one.
    hn, gn = 3, 4
    hedges = [(0, 1), (0, 2)]
    # To route both paths edge-disjointly from branch 0, add two separate ports.
    gn = 6
    gedges = [(0, 3), (3, 5), (5, 1), (0, 4), (4, 5), (5, 2)]
    paths = [[0, 3, 5, 1], [0, 4, 5, 2]]
    actual, costs, _ = verify_model(hn, hedges, gn, gedges, [0, 1, 2], paths)
    assert actual == 1 and costs[5] == 1
    stats["strict_cover_savings_models"] = 1
    stats["congestion_values"] = sorted(seen_rho)
    return stats


TARGET_EDGES = [
    (0, 1), (0, 2), (0, 3), (0, 5), (0, 10), (1, 2), (1, 4),
    (1, 9), (1, 10), (2, 3), (2, 7), (2, 11), (3, 6), (3, 8),
    (3, 10), (4, 7), (4, 8), (4, 9), (4, 11), (5, 7), (5, 8),
    (5, 9), (5, 10), (6, 7), (6, 8), (6, 9), (6, 11), (7, 10),
    (8, 11), (9, 11)]


def grouping_host(hn, hedges, rho):
    assert hn % rho == 0
    m = hn // rho
    hubs = list(range(hn, hn + m))
    next_vertex = hn + m
    gedges, paths, quotient = [], [], []
    for u, v in hedges:
        i, j = u // rho, v // rho
        au, av = next_vertex, next_vertex + 1
        next_vertex += 2
        gedges += [(u, au), (au, hubs[i]), (v, av), (av, hubs[j])]
        if i == j:
            paths.append([u, au, hubs[i], av, v])
        else:
            b = next_vertex
            next_vertex += 1
            gedges += [(hubs[i], b), (b, hubs[j])]
            paths.append([u, au, hubs[i], b, hubs[j], av, v])
            quotient.append((i, j))
    return next_vertex, gedges, paths, quotient, hubs


def global_minimum_cut(n, edges):
    """Integer Stoer-Wagner contraction, returning a checked minimum shore."""
    weights = [[0] * n for _ in range(n)]
    for u, v in edges:
        assert u != v
        weights[u][v] += 1
        weights[v][u] += 1
    active = list(range(n))
    groups = [{v} for v in range(n)]
    best = None
    best_shore = None
    while len(active) > 1:
        used = set()
        connection = [0] * n
        previous = None
        for step in range(len(active)):
            vertex = max((v for v in active if v not in used),
                         key=lambda v: (connection[v], -v))
            if step == len(active) - 1:
                value = connection[vertex]
                if best is None or value < best:
                    best = value
                    best_shore = set(groups[vertex])
                assert previous is not None
                for v in active:
                    if v not in (previous, vertex):
                        weights[previous][v] += weights[vertex][v]
                        weights[v][previous] = weights[previous][v]
                groups[previous].update(groups[vertex])
                active.remove(vertex)
                break
            used.add(vertex)
            previous = vertex
            for v in active:
                if v not in used:
                    connection[v] += weights[vertex][v]
    assert best == sum((u in best_shore) != (v in best_shore)
                       for u, v in edges)
    return best, sorted(best_shore)


def finite_field_certificate():
    """Full exact incidence/model checks for q=3,d=5,rho=2."""
    q, d, rho, L = 3, 5, 2, 4
    vectors = [v for v in product(range(q), repeat=d) if any(v)]
    n = len(vectors)
    D, m = q ** (d - 1), n // rho
    lam = isqrt(D)
    assert n == 242 and m == 121 and lam * lam == D == 81
    rows = []
    for u in vectors:
        rows.append(sum(1 << j for j, v in enumerate(vectors)
                        if sum(a * b for a, b in zip(u, v)) % q == 1))
    assert all(row.bit_count() == D for row in rows)
    # Row intersections verify every entry of A^2 without floating point.
    matrix_entries_checked = 0
    for i, u in enumerate(vectors):
        multiples = {tuple(c * a % q for a in u) for c in range(1, q)}
        for j in range(i, n):
            expected = (D if i == j else 0 if vectors[j] in multiples
                        else q ** (d - 2))
            assert (rows[i] & rows[j]).bit_count() == expected
            matrix_entries_checked += 1
    loops = sum(row >> i & 1 for i, row in enumerate(rows))
    hedges = [(i, j) for i in range(n) for j in range(i + 1, n)
              if rows[i] >> j & 1]
    hadj = adjacency(n, hedges)
    degrees = [len(a) for a in hadj]
    assert min(degrees) >= D - 1 and max(degrees) <= D < m
    assert connected((1 << n) - 1, hadj)
    assert 2 * len(hedges) + loops == n * D
    # Analytic cut and component-independence bounds, evaluated exactly.
    restricted_cut = Fraction((D - lam) * L * (n - L), n)
    quotient_cut = Fraction((D - lam) * rho * (n - rho), n)
    component_bound = Fraction(n * (lam + L - 1), D + lam)
    assert restricted_cut >= n and quotient_cut >= m
    alpha_bound = component_bound.numerator // component_bound.denominator
    assert alpha_bound == 32

    gn, gedges, paths, quotient, hubs = grouping_host(n, hedges, rho)
    qmin, qshore = global_minimum_cut(m, quotient)
    assert qmin >= m
    # Use explicit covers and disjoint-edge lower certificates, avoiding an
    # exponential minimum-cover routine on the 242-vertex target.
    group_for_hub = {x: set(range(i * rho, (i + 1) * rho))
                     for i, x in enumerate(hubs)}
    edge_set = {tuple(sorted(e)) for e in gedges}
    assert len(edge_set) == len(gedges)
    owners = {}
    used_at = defaultdict(list)
    branch_set = set(range(n))
    for i, ((u, v), path) in enumerate(zip(hedges, paths)):
        assert path[0] == u and path[-1] == v
        assert len(set(path)) == len(path)
        assert not (set(path[1:-1]) & branch_set)
        for x in path[1:-1]:
            used_at[x].append(i)
            if x in group_for_hub:
                assert u in group_for_hub[x] or v in group_for_hub[x]
        for a, b in zip(path, path[1:]):
            key = tuple(sorted((a, b)))
            assert key in edge_set and key not in owners
            owners[key] = i
    assert len(owners) == len(gedges)
    matching_witnesses = []
    for x, group in group_for_hub.items():
        assert set(used_at[x]) == {i for i, (u, v) in enumerate(hedges)
                                   if u in group or v in group}
        used_outside = set()
        matching = []
        for u in sorted(group):
            candidates = sorted(v for v, _ in hadj[u]
                                if v not in group and v not in used_outside)
            assert candidates
            v = candidates[0]
            used_outside.add(v)
            matching.append((u, v))
        assert len(set(a for edge in matching for a in edge)) == 2 * rho
        matching_witnesses.append(matching)
    side_a = branch_set | set(hubs)
    assert all((u in side_a) != (v in side_a) for u, v in gedges)
    gadj = adjacency(gn, gedges)
    assert connected((1 << gn) - 1, gadj)
    assert all(len(gadj[v]) == 2 and len(used_at[v]) == 1
               for v in range(gn) if v not in side_a)
    return {
        "q": q, "dimension": d, "rho": rho, "uniform_egg_size": L,
        "vertex_order": "lexicographic nonzero vectors in {0,1,2}^5",
        "target_vertices": n, "target_edges": len(hedges),
        "loopy_degree": D, "optional_loops": loops,
        "target_degree_range": [min(degrees), max(degrees)],
        "matrix_upper_triangle_entries_checked": matrix_entries_checked,
        "nonprincipal_spectral_bound": lam,
        "restricted_cut_lower_bound": str(restricted_cut),
        "component_independence_upper_bound": alpha_bound,
        "target_scramble_lower_bound": n - alpha_bound,
        "quotient_spectral_cut_lower_bound": str(quotient_cut),
        "quotient_minimum_cut": qmin, "quotient_minimum_cut_shore": qshore,
        "host_vertices": gn, "host_edges": len(gedges),
        "host_bipartite": True, "host_two_degenerate": True,
        "host_scramble_number": m,
        "model_cover_congestion": rho,
        "model_paths_checked": len(paths),
        "model_edges_checked": len(owners),
        "hub_cover_matching_witnesses": matching_witnesses,
        "status": "exact incidence and strong-model certificate PASS"}


def explicit_certificate():
    n, rho, m = 12, 2, 6
    adj = adjacency(n, TARGET_EDGES)
    assert all(len(a) == 5 for a in adj)
    independent = []
    for s in range(1 << n):
        if all(not (s >> u & 1 and s >> v & 1) for u, v in TARGET_EDGES):
            independent.append(s)
    alpha = max(s.bit_count() for s in independent)
    assert alpha == 4
    witness = min(s for s in independent if s.bit_count() == alpha)
    edge_eggs = [(1 << u) | (1 << v) for u, v in TARGET_EDGES]
    h, e = family_numbers(n, TARGET_EDGES, edge_eggs)
    assert (h, e) == (8, 8)
    # Upper certificate: size-eight vertex cover and degree-five singleton cuts.
    cover = ((1 << n) - 1) ^ witness
    assert cover.bit_count() == 8
    assert all(cover & egg for egg in edge_eggs)
    gn, gedges, paths, quotient, hubs = grouping_host(n, TARGET_EDGES, rho)
    assert gn == 105 and len(gedges) == 174
    actual, costs, covers = verify_model(
        n, TARGET_EDGES, gn, gedges, list(range(n)), paths)
    assert actual == 2 and all(costs[x] == 2 for x in hubs)
    qcuts = [(cut_capacity(s, quotient), s)
             for s in range(1, (1 << m) - 1) if s & 1]
    qmin, qshore = min(qcuts)
    assert qmin == 8 and 5 < m <= qmin
    assert global_minimum_cut(m, quotient)[0] == qmin
    side_a = set(range(n)) | set(hubs)
    assert all((u in side_a) != (v in side_a) for u, v in gedges)
    gadj = adjacency(gn, gedges)
    assert connected((1 << gn) - 1, gadj)
    assert all(len(gadj[v]) == 2 for v in range(gn) if v not in side_a)
    return {
        "target_vertices": n, "target_edges": TARGET_EDGES,
        "target_degrees": [len(x) for x in adj],
        "independent_set": [v for v in range(n) if witness >> v & 1],
        "target_hitter_subsets_checked": 1 << n,
        "target_nontrivial_cut_pairs_checked": (1 << (n - 1)) - 1,
        "target_independence_number": alpha,
        "edge_scramble_hitting": h, "edge_scramble_egg_cut": e,
        "target_scramble_number": 8,
        "groups": [[2 * i, 2 * i + 1] for i in range(m)],
        "quotient_edges": quotient, "quotient_minimum_cut": qmin,
        "quotient_minimum_cut_shore": qshore,
        "quotient_cut_pairs_checked": len(qcuts),
        "host_vertices": gn, "host_edges": gedges,
        "host_scramble_number": m, "host_bipartite": True,
        "host_two_degenerate": True, "branch_vertices": list(range(n)),
        "model_paths": paths, "model_cover_congestion": actual,
        "hub_minimum_covers": {str(x): [v for v in range(n)
                                          if covers[x] >> v & 1]
                               for x in hubs},
        "status": "exact finite certificate PASS"}


def exact_probability_checks():
    """Conservative rational evaluations: e^(-z)<=2^(-floor(z))."""
    out = []
    m = 10000
    for rho in (2, 3, 4, 8):
        n = rho * m
        L = (16 * rho + 2) // 3
        # A larger integral t than the manuscript's ceil(4 log(n)/p).
        t = L * (n - 1).bit_length()
        q = Fraction(m, 1 << ((3 * m) // 200))
        a = Fraction(n, 1 << ((3 * m) // 64))
        assert m >= max(6, 4 * L) and q < 1 and a < 1
        assert 2 * t + L <= n
        failure = (n * (Fraction(1, 1 << (m // 28))
                        + Fraction(1, 1 << (m // 16)))
                   + q / (1 - q) + a ** L / (1 - a)
                   + Fraction(1, n ** (2 * t)))
        assert failure < Fraction(1, 1000000)
        out.append({"rho": rho, "m": m, "n": n, "L": L,
                    "conservative_t": t,
                    "uniform_scramble_lower": n - 2 * t - L + 3,
                    "host_scramble_number": m,
                    "simultaneous_failure_bound_below": "1/1000000"})
    return out


def main():
    report = {"seed": SEED, "transfer": seeded_transfer_checks(),
              "explicit_example": explicit_certificate(),
              "finite_field_example": finite_field_certificate(),
              "rational_probability_bound_checks": exact_probability_checks(),
              "status": "PASS"}
    output = Path(__file__).with_name("strong_immersion_agent22.json")
    output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"seed": SEED, "transfer": report["transfer"],
                      "explicit_example": {k: report["explicit_example"][k]
                                           for k in ("target_vertices",
                                                     "target_scramble_number",
                                                     "host_vertices",
                                                     "host_scramble_number",
                                                     "model_cover_congestion",
                                                     "quotient_minimum_cut")},
                      "probability_cases": len(report["rational_probability_bound_checks"]),
                      "finite_field_example": {k: report["finite_field_example"][k]
                                               for k in ("target_vertices",
                                                         "target_scramble_lower_bound",
                                                         "quotient_minimum_cut",
                                                         "host_vertices",
                                                         "host_edges",
                                                         "host_scramble_number",
                                                         "model_cover_congestion")},
                      "output": str(output), "status": report["status"]}, indent=2))


if __name__ == "__main__":
    main()
