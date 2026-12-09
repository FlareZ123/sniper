#!/usr/bin/env python3
"""Independent Agent54 diagnostic for WOWII 321; no candidate code is used.

The graph generator is our published connected vertex-augmentation generator at
problems/perfect-alpha-three-cops/sims/retrograde_cops54.py, with a local fallback
at review_cops54/retrograde_cops54.py. Its exact bytes are pinned by SHA-256 below.
Every connected graph of order at least two
has a non-cut vertex, so augmenting all connected representatives at the previous
order exhausts the next order.  Its exact degree-respecting canonicalization
removes only isomorphic duplicates.

This file independently implements breadth-first distances and exhaustive total
domination.  Total domination uses open neighborhoods, including for vertices
inside the chosen set.  A total dominating set is inclusion-minimal exactly when
deleting any one chosen vertex destroys total domination, by monotonicity.

All ratios are fractions, never floating-point comparisons.  This computation
is supplementary finite evidence; it does not prove a theorem at all orders.
Default output includes summaries, per-order results and all records with ratio
at least 8/25. Pass --full to include every graph. Both modes give the SHA-256 of
the same complete, canonically serialized record list.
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


def find_generator(explicit_path=None):
    if explicit_path is not None:
        candidate = explicit_path.expanduser().resolve()
        if not candidate.is_file():
            raise FileNotFoundError(f"Generator is not a file: {candidate}")
        return candidate
    ancestors = tuple(Path(__file__).resolve().parents)
    for relative in (REPO_GENERATOR, LOCAL_GENERATOR):
        for root in ancestors:
            candidate = root / relative
            if candidate.is_file():
                return candidate
    raise FileNotFoundError(
        f"Could not find {REPO_GENERATOR} or {LOCAL_GENERATOR} below an ancestor "
        "of this script; specify --generator PATH."
    )


def load_own_generator(generator_path):
    actual_sha256 = hashlib.sha256(generator_path.read_bytes()).hexdigest()
    if actual_sha256 != GENERATOR_SHA256:
        raise ValueError(
            f"Generator SHA-256 mismatch: expected {GENERATOR_SHA256}, "
            f"received {actual_sha256} for {generator_path}"
        )
    spec = spec_from_file_location("agent54_connected_generator", generator_path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def set_vertices(mask, n):
    return [v for v in range(n) if mask & (1 << v)]


def all_distances(adjacency):
    n = len(adjacency)
    rows = []
    for source in range(n):
        distances = [-1] * n
        distances[source] = 0
        frontier = deque([source])
        while frontier:
            vertex = frontier.popleft()
            for neighbor in set_vertices(adjacency[vertex], n):
                if distances[neighbor] == -1:
                    distances[neighbor] = distances[vertex] + 1
                    frontier.append(neighbor)
        assert min(distances) >= 0, "Generator returned a disconnected graph"
        rows.append(distances)
    return rows


def minimal_total_dominating_sets(adjacency):
    n = len(adjacency)
    td = [all(neighbors & subset for neighbors in adjacency)
          for subset in range(1 << n)]
    minimal = []
    for subset, is_td in enumerate(td):
        if is_td and all(not td[subset ^ (1 << vertex)]
                         for vertex in set_vertices(subset, n)):
            # A separately stated characterization supplies useful witnesses:
            # every selected vertex has an open private neighbor.
            for vertex in set_vertices(subset, n):
                assert any(neighbors & subset == 1 << vertex
                           for neighbors in adjacency)
            minimal.append(subset)
    assert minimal, "Connected graph of order at least two must be total dominated"
    return minimal


def fraction_json(value):
    return {"numerator": value.numerator, "denominator": value.denominator,
            "exact": str(value)}


def analyze(adjacency, generator):
    n = len(adjacency)
    distances = all_distances(adjacency)
    eccentricities = [max(row) for row in distances]
    transmissions = [sum(row) for row in distances]
    E, M = sum(eccentricities), max(transmissions)
    minimal = minimal_total_dominating_sets(adjacency)
    sizes = sorted({subset.bit_count() for subset in minimal})
    key = generator.graph_key(adjacency)
    ratio = Fraction(E, n * M)
    record = {
        "id": f"n{n}-key{key}", "order": n, "canonical_key": key,
        "adjacency_masks": list(adjacency),
        "edges": [[i, j] for i in range(n) for j in range(i + 1, n)
                  if adjacency[i] & (1 << j)],
        "distances": distances, "eccentricities": eccentricities,
        "transmissions": transmissions, "E": E, "M": M,
        "ratio_E_over_nM": fraction_json(ratio),
        "minimal_total_dominating_sets": [set_vertices(s, n) for s in minimal],
        "minimal_total_dominating_sizes": sizes,
        "well_total_dominated": len(sizes) == 1,
    }
    return record, ratio


def witness(record):
    adjacency = record["adjacency_masks"]
    sets = []
    for chosen in record["minimal_total_dominating_sets"]:
        mask = sum(1 << v for v in chosen)
        private_neighbors = {
            str(v): [w for w, neighbors in enumerate(adjacency)
                     if neighbors & mask == 1 << v]
            for v in chosen
        }
        sets.append({"vertices": chosen, "size": len(chosen),
                     "open_private_neighbors": private_neighbors})
    return {key: record[key] for key in (
        "id", "order", "edges", "eccentricities", "transmissions",
        "E", "M", "ratio_E_over_nM", "minimal_total_dominating_sizes"
    )} | {"minimal_total_dominating_sets_with_witnesses": sets}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generator", type=Path,
                        help="Path to the pinned Agent54 graph generator")
    parser.add_argument("--full", action="store_true",
                        help="Include every graph record in the JSON report")
    parser.add_argument("--output", type=Path,
                        help="JSON destination (default: beside this script)")
    args = parser.parse_args()
    output_path = args.output or Path(__file__).with_suffix(
        ".full.json" if args.full else ".json")
    start = time.monotonic()
    generator_path = find_generator(args.generator)
    generator = load_own_generator(generator_path)
    records, per_order = [], []
    global_max = None
    global_max_records = []
    counts = Counter()
    for label in ("ratio_at_least_one_third", "ratio_above_eight_twenty_fifths",
                  "ratio_equal_eight_twenty_fifths", "ratio_at_least_eight_twenty_fifths"):
        counts[label] = counts[label + "_non_wtd"] = 0
    for n, graphs in generator.connected_atlas(max_order=7):
        if n < 2:
            continue
        row = {"order": n, "connected_isomorphism_classes": len(graphs),
               "well_total_dominated": 0, "non_well_total_dominated": 0}
        order_max, order_max_ids = None, []
        for adjacency in graphs:
            record, ratio = analyze(adjacency, generator)
            records.append(record)
            if record["well_total_dominated"]:
                row["well_total_dominated"] += 1
            else:
                row["non_well_total_dominated"] += 1
                if order_max is None or ratio > order_max:
                    order_max, order_max_ids = ratio, [record["id"]]
                elif ratio == order_max:
                    order_max_ids.append(record["id"])
                if global_max is None or ratio > global_max:
                    global_max, global_max_records = ratio, [record]
                elif ratio == global_max:
                    global_max_records.append(record)
            for label, satisfied in (
                ("ratio_at_least_one_third", ratio >= Fraction(1, 3)),
                ("ratio_above_eight_twenty_fifths", ratio > Fraction(8, 25)),
                ("ratio_equal_eight_twenty_fifths", ratio == Fraction(8, 25)),
                ("ratio_at_least_eight_twenty_fifths", ratio >= Fraction(8, 25)),
            ):
                if satisfied:
                    counts[label] += 1
                    if not record["well_total_dominated"]:
                        counts[label + "_non_wtd"] += 1
        row["non_wtd_maximum_ratio"] = fraction_json(order_max) if order_max else None
        row["non_wtd_maximum_classes"] = order_max_ids
        per_order.append(row)
        print(json.dumps({"completed_order": row}), flush=True)

    all_threshold_equalities = [record for record in records
        if Fraction(record["E"], record["order"] * record["M"]) == Fraction(8, 25)]
    threshold_records = [record for record in records
        if Fraction(record["E"], record["order"] * record["M"]) >= Fraction(8, 25)]
    canonical_records = json.dumps(records, sort_keys=True, separators=(",", ":"),
                                   ensure_ascii=True).encode("utf-8")
    dataset_digest = hashlib.sha256(canonical_records).hexdigest()
    summary = {
        "connected_isomorphism_classes": len(records),
        "well_total_dominated": sum(row["well_total_dominated"] for row in per_order),
        "non_well_total_dominated": sum(row["non_well_total_dominated"] for row in per_order),
        "non_wtd_maximum_ratio": fraction_json(global_max),
        "non_wtd_maximum_class_count": len(global_max_records),
        "non_wtd_maximum_classes": [witness(record) for record in global_max_records],
        "all_classes_at_ratio_eight_twenty_fifths":
            [witness(record) for record in all_threshold_equalities],
        "threshold_counts": dict(sorted(counts.items())),
    }
    report = {
        "description": "Independent Agent54 supplementary diagnostic for WOWII 321",
        "candidate_proof_blob": "c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2",
        "author_code_used": False,
        "generator": {
            "published_path": str(REPO_GENERATOR),
            "local_fallback": str(LOCAL_GENERATOR),
            "resolved_path": str(generator_path),
            "function": "connected_atlas", "sha256": GENERATOR_SHA256,
            "sha256_verified_before_import": True,
        },
        "complete_dataset": {
            "record_count": len(records), "sha256": dataset_digest,
            "canonical_utf8_bytes": len(canonical_records),
            "serialization": "json.dumps(records, sort_keys=True, separators=(',', ':'), ensure_ascii=True).encode('utf-8')",
            "record_order": "increasing order, then increasing canonical_key",
        },
        "definitions": {
            "E": "sum of the eccentricities of all vertices",
            "M": "maximum of the vertex transmissions (sums of distances)",
            "well_total_dominated": "all inclusion-minimal open-neighborhood total dominating sets have the same size",
            "vertex_numbering": "zero-based",
        },
        "summary": summary, "per_order": per_order,
        "threshold_qualifying_graphs": threshold_records,
        "elapsed_seconds": round(time.monotonic() - start, 6),
    }
    if args.full:
        report["graphs"] = records
    output_path.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"output": str(output_path), "summary": summary,
                      "complete_dataset": report["complete_dataset"],
                      "elapsed_seconds": report["elapsed_seconds"]}), flush=True)


if __name__ == "__main__":
    main()
