#!/usr/bin/env python3
"""Independent audit of Agent 74's peripheral-bipartite finite exclusion.

This replays the pinned generator, checks tree counts against NetworkX's
nonisomorphic-tree generator, and validates every final missing-five-path
witness and C6-freeness using NetworkX's independent path/cycle routines.
Run from this directory with NetworkX 3.6.1 installed.
"""
from collections import Counter
import importlib.util
from pathlib import Path
import networkx as nx

HERE = Path(__file__).resolve().parent
GENERATOR = HERE / "peripheral_incidence74.py"
spec = importlib.util.spec_from_file_location("peripheral_incidence74", GENERATOR)
if spec is None or spec.loader is None:
    raise RuntimeError(f"cannot load {GENERATOR}")
a74 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(a74)

expected_trees = [1, 1, 1, 2, 3, 6, 11, 23, 47]
for n, expected in enumerate(expected_trees, start=1):
    independent = list(nx.generators.nonisomorphic_trees(n))
    constructive = a74.all_trees(n)
    assert len(independent) == expected
    assert len(constructive) == expected
print("unlabelled tree counts:", expected_trees)

zero = a74.library(0)
positive = a74.library(1)
assert len(zero) == 43
assert len(positive) == 268
survivors, records = a74.assemble(zero, positive)
assert not survivors
assert len(records) == 1783

bad_witnesses = []
bad_cycles = []
for index, (component, reason, pair) in enumerate(records):
    assert reason == "missing5" and pair is not None
    augmented = a74.as_aug(component, full=True)
    u, v = pair
    if augmented.has_edge(u, v):
        bad_witnesses.append((index, "reported pair is an edge", pair))
    elif any(len(path) == 6 for path in nx.all_simple_paths(
        augmented, u, v, cutoff=5
    )):
        bad_witnesses.append((index, "a five-edge path exists", pair))

    # A directed copy of an undirected graph contains both orientations of
    # every simple cycle. We only need existence of a length-six cycle.
    if any(len(cycle) == 6 for cycle in nx.simple_cycles(augmented.to_directed())):
        bad_cycles.append(index)

print({
    "zero_cost_types": len(zero),
    "positive_cost_types": len(positive),
    "final_graphs": len(records),
    "bad_missing_path_witnesses": len(bad_witnesses),
    "graphs_with_C6": len(bad_cycles),
})
if bad_witnesses or bad_cycles:
    raise SystemExit(1)
print("INDEPENDENT NETWORKX AUDIT PASS")
