#!/usr/bin/env python3
"""Independent Agent54 diagnostic for WOWII 320; no candidate code is used.

Reuses our pinned connected vertex-augmentation generator from the WOWII 321
diagnostic and the same exact BFS / exhaustive minimal-total-domination methods.
Only connected graphs through order seven are generated. Counts of even-distance
vertices include the root at distance zero.

Default output is a compact summary with all equality / gap-one class IDs and
an explicit sharpness witness. Pass --full to include all graph records. Both
modes report the digest of the same complete canonical dataset.
"""

from collections import Counter, deque
from fractions import Fraction
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import argparse
import hashlib
import json
import time


GENERATOR_SHA256 = "15523c6c0e09b950ed6a752b89aced49ed516e9026b6d83207be4aec9c750968"
REPO_GENERATOR = Path("problems/perfect-alpha-three-cops/sims/retrograde_cops54.py")
LOCAL_GENERATOR = Path("review_cops54/retrograde_cops54.py")
TARGET_BLOB = "a55ffbd8416e9dd509fb27d36d00367ab495a2f1"


def load_generator(explicit_path):
    if explicit_path is None:
        candidates = [root / relative
                      for relative in (REPO_GENERATOR, LOCAL_GENERATOR)
                      for root in Path(__file__).resolve().parents]
        generator_path = next((p for p in candidates if p.is_file()), None)
        if generator_path is None:
            raise FileNotFoundError("Pinned generator not found; supply --generator PATH")
    else:
        generator_path = explicit_path.expanduser().resolve()
    actual = hashlib.sha256(generator_path.read_bytes()).hexdigest()
    if actual != GENERATOR_SHA256:
        raise ValueError(f"Generator SHA-256 mismatch: expected {GENERATOR_SHA256}, got {actual}")
    spec = spec_from_file_location("agent54_connected_generator", generator_path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module, generator_path


def vertices(mask, n):
    return [v for v in range(n) if mask & (1 << v)]


def distances(adjacency):
    n = len(adjacency)
    rows = []
    for source in range(n):
        row = [-1] * n
        row[source] = 0
        frontier = deque([source])
        while frontier:
            v = frontier.popleft()
            for w in vertices(adjacency[v], n):
                if row[w] < 0:
                    row[w] = row[v] + 1
                    frontier.append(w)
        assert min(row) >= 0
        rows.append(row)
    return rows


def minimal_total_dominating_sets(adjacency):
    n = len(adjacency)
    is_td = [all(neighborhood & chosen for neighborhood in adjacency)
             for chosen in range(1 << n)]
    minimal = []
    for chosen, qualifies in enumerate(is_td):
        if qualifies and all(not is_td[chosen ^ (1 << v)] for v in vertices(chosen, n)):
            for v in vertices(chosen, n):
                assert any(neighborhood & chosen == 1 << v for neighborhood in adjacency)
            minimal.append(vertices(chosen, n))
    assert minimal
    return minimal


def analyze(adjacency, key):
    n = len(adjacency)
    rows = distances(adjacency)
    degree = [a.bit_count() for a in adjacency]
    evens = [sum(d % 2 == 0 for d in row) for row in rows]
    transmissions = [sum(row) for row in rows]
    minimal_sets = minimal_total_dominating_sets(adjacency)
    sizes = sorted({len(s) for s in minimal_sets})
    e_max, t_min = max(evens), min(transmissions)
    return {
        "id": f"n{n}-key{key}", "order": n, "canonical_key": key,
        "adjacency_masks": list(adjacency),
        "edges": [[i, j] for i in range(n) for j in range(i + 1, n)
                  if adjacency[i] & (1 << j)],
        "degrees": degree, "diameter": max(map(max, rows)),
        "even_distance_counts_including_root": evens,
        "transmissions": transmissions, "e_max": e_max, "t_min": t_min,
        "gap": t_min - e_max,
        "x_transmission_excess": t_min - (n - 1),
        "m_minimum_odd_count": n - e_max,
        "minimum_degree": min(degree), "maximum_degree": max(degree),
        "universal_vertices": [v for v, d in enumerate(degree) if d == n - 1],
        "leaves": [v for v, d in enumerate(degree) if d == 1],
        "minimal_total_dominating_sets": minimal_sets,
        "minimal_total_dominating_sizes": sizes,
        "well_total_dominated": len(sizes) == 1,
    }


def properties(record):
    n = record["order"]
    e_max, t_min = record["e_max"], record["t_min"]
    gap = record["gap"]
    adjacency = record["adjacency_masks"]
    universal_support = any(
        adjacency[leaf] & (1 << support)
        for leaf in record["leaves"] for support in record["universal_vertices"])
    universal_min_two = bool(record["universal_vertices"]) and record["minimum_degree"] == 2
    lower_bound = n - 2 - (record["maximum_degree"] - record["minimum_degree"])
    return {
        "universal_extreme_bounds": e_max <= n - 1 <= t_min,
        "root_excluded_equality_impossible": e_max - 1 < t_min,
        "gap_zero_iff_universal_leaf": (gap == 0) == universal_support,
        "gap_zero_minimal_total_domination_sizes_two":
            gap != 0 or record["minimal_total_dominating_sizes"] == [2],
        "gap_zero_exactly_n_minus_one_minimal_total_dominating_sets":
            gap != 0 or len(record["minimal_total_dominating_sets"]) == n - 1,
        "gap_one_iff_universal_and_minimum_degree_two": (gap == 1) == universal_min_two,
        "gap_decomposition":
            gap == record["x_transmission_excess"] + record["m_minimum_odd_count"] - 1,
        "degree_spread_gap_lower_bound": gap >= lower_bound,
        "diameter_at_most_two_exact_gap_formula":
            record["diameter"] > 2 or gap == lower_bound,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generator", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--full", action="store_true")
    args = parser.parse_args()
    output = args.output or Path(__file__).with_suffix(".full.json" if args.full else ".json")
    start = time.monotonic()
    generator, generator_path = load_generator(args.generator)
    records, per_order, violations = [], [], []
    checked = Counter()
    global_gap_counts = Counter()
    for n, graphs in generator.connected_atlas(max_order=7):
        if n < 2:
            continue
        local_records = []
        for adjacency in graphs:
            record = analyze(adjacency, generator.graph_key(adjacency))
            records.append(record)
            local_records.append(record)
            global_gap_counts[record["gap"]] += 1
            for name, result in properties(record).items():
                checked[name] += 1
                if not result:
                    violations.append({"property": name, "graph": record})
        gap_one = [r for r in local_records if r["gap"] == 1]
        row = {
            "order": n, "connected_classes": len(graphs),
            "equality_classes": sum(r["gap"] == 0 for r in local_records),
            "gap_one_classes": len(gap_one),
            "gap_one_well_total_dominated": sum(r["well_total_dominated"] for r in gap_one),
            "gap_one_non_well_total_dominated": sum(not r["well_total_dominated"] for r in gap_one),
            "gap_histogram": dict(sorted(Counter(r["gap"] for r in local_records).items())),
        }
        per_order.append(row)
        print(json.dumps({"completed_order": row}), flush=True)

    equality = [r for r in records if r["gap"] == 0]
    gap_one = [r for r in records if r["gap"] == 1]
    non_wtd = [r for r in records if not r["well_total_dominated"]]
    # K_1 join 2K_2, supplied directly rather than read from candidate code.
    sharp_adjacency = (30, 5, 3, 17, 9)
    sharp_key = generator.canonical_key(sharp_adjacency)
    sharp_record = next(r for r in records if r["order"] == 5 and r["canonical_key"] == sharp_key)
    canonical = json.dumps(records, sort_keys=True, separators=(",", ":"), ensure_ascii=True).encode("utf-8")
    summary = {
        "connected_classes": len(records),
        "equality_classes": len(equality),
        "equality_non_well_total_dominated": sum(not r["well_total_dominated"] for r in equality),
        "gap_one_classes": len(gap_one),
        "gap_one_well_total_dominated": sum(r["well_total_dominated"] for r in gap_one),
        "gap_one_non_well_total_dominated": sum(not r["well_total_dominated"] for r in gap_one),
        "minimum_gap_among_non_well_total_dominated": min(r["gap"] for r in non_wtd),
        "properties_checked": dict(sorted(checked.items())),
        "violation_count": len(violations),
        "gap_histogram": dict(sorted(global_gap_counts.items())),
    }
    report = {
        "description": "Independent Agent54 supplementary diagnostic for WOWII 320",
        "candidate_proof_blob": TARGET_BLOB,
        "author_code_used": False,
        "generator": {
            "published_path": str(REPO_GENERATOR), "local_fallback": str(LOCAL_GENERATOR),
            "resolved_path": str(generator_path), "sha256": GENERATOR_SHA256,
            "sha256_verified_before_import": True,
        },
        "definitions": {
            "e_max": "maximum number of even-distance vertices, INCLUDING the root at distance zero",
            "t_min": "minimum sum of distances from a vertex",
            "gap": "t_min - e_max",
            "well_total_dominated": "all inclusion-minimal open-neighborhood total dominating sets have the same size",
            "vertex_numbering": "zero-based",
        },
        "summary": summary, "per_order": per_order,
        "equality_class_ids": [r["id"] for r in equality],
        "gap_one_class_ids": [r["id"] for r in gap_one],
        "gap_one_non_wtd_class_ids": [r["id"] for r in gap_one if not r["well_total_dominated"]],
        "sharpness_witness": {"description": "K_1 join 2K_2 (two triangles sharing their universal vertex)",
                              "record": sharp_record},
        "complete_dataset": {
            "record_count": len(records), "sha256": hashlib.sha256(canonical).hexdigest(),
            "canonical_utf8_bytes": len(canonical),
            "serialization": "json.dumps(records, sort_keys=True, separators=(',', ':'), ensure_ascii=True).encode('utf-8')",
            "record_order": "increasing order, then increasing canonical_key",
        },
        "violations": violations, "elapsed_seconds": round(time.monotonic() - start, 6),
    }
    if args.full:
        report["graphs"] = records
    output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"output": str(output), "summary": summary,
                      "complete_dataset": report["complete_dataset"],
                      "elapsed_seconds": report["elapsed_seconds"]}), flush=True)
    if violations:
        raise SystemExit("One or more conjectured properties failed; inspect output")


if __name__ == "__main__":
    main()
