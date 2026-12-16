#!/usr/bin/env python3
"""Independent graph-level audit of the pinned A1/A35 length-ten certificates.

No author verification script, SAT solver, Lean declaration, or search routine
is imported. The sole inputs are the eight literal edge-label data files.
"""
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json

HERE = Path(__file__).resolve().parent
DEFAULT_ROOT = HERE.parent if HERE.name == "sims" else HERE / "lau35_inputs"
PUBLICATION_REF = "b505e48a8bdc4d0f4fcbf7a9f86156d078a9ba7f"
ALPHABET = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
DIGIT = {character: value for value, character in enumerate(ALPHABET)}
FILES = [
    "sims/length10-agent1.txt",
    "sims/length10-witnesses-10-19.txt",
    "sims/length10-witnesses-20-34.txt",
    "sims/ten35/edges.txt",
    "sims/ten35-complete/new-43-53.txt",
    "sims/ten35-complete/new-55-59.txt",
    "sims/ten35-complete/new-60-64.txt",
    "sims/ten35-complete/new-65-69.txt",
]
PINNED_BLOBS = dict(zip(FILES, [
    "2b181a007f5dcdc6357912ad7272814a27ba1ff0",
    "fd666b8926d40a51cce5c9848e6f45f4a04cb4f9",
    "a41b28493b3e88c30412a7f591dc56566fc0d057",
    "d48a67373d72220b18c9fe14176c20596d1842ba",
    "e2073dfc75398705007d690096a14ad9fe4f23d1",
    "83f969685ae099a7b22471e5869ab63876d3e942",
    "cf7a22b7383190d263dab179e542bffd0ed714b1",
    "1679c66dcf9aea268378529f041121deb042f26d",
]))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parse_certificate(line):
    tokens = line.split()
    require(len(tokens) >= 5, "incomplete certificate")
    k, even_weight, odd_weight, hub_label = map(int, tokens[:4])
    if len(tokens) == 5:
        encoded = tokens[4]
        require(len(encoded) == 20 * k, "encoded length")
        require(all(c in DIGIT for c in encoded), "unknown encoding digit")
        edge_labels = [
            64 * DIGIT[encoded[t]] + DIGIT[encoded[t + 1]]
            for t in range(0, len(encoded), 2)
        ]
    else:
        edge_labels = [int(token) for token in tokens[4:]]
    require(len(edge_labels) == 10 * k, "number of edges")
    return k, even_weight, odd_weight, hub_label, edge_labels


def explicit_graph(k, even_weight, odd_weight, hub_label, edge_labels):
    """Create distinct vertex/edge objects and recompute every incidence sum."""
    hub = ("hub",)
    labels = {hub: hub_label}
    endpoints = {}
    for leg in range(k):
        for depth in range(1, 11):
            edge = ("edge", leg, depth)
            vertex = ("vertex", leg, depth)
            predecessor = hub if depth == 1 else ("vertex", leg, depth - 1)
            edge_label = edge_labels[10 * leg + depth - 1]
            next_edge = edge_labels[10 * leg + depth] if depth < 10 else 0
            requested_weight = odd_weight if depth % 2 else even_weight
            labels[edge] = edge_label
            labels[vertex] = requested_weight - edge_label - next_edge
            endpoints[edge] = (predecessor, vertex)

    vertex_objects = set(labels) - set(endpoints)
    require(len(vertex_objects) == 10 * k + 1, "vertex count")
    require(len(endpoints) == 10 * k, "edge count")
    require(len(labels) == 20 * k + 1, "total object count")
    require(Counter(labels.values()) == Counter(range(1, 20 * k + 2)),
            "labels are not exactly the required permutation")

    weights = {v: labels[v] for v in vertex_objects}
    for edge, (u, v) in endpoints.items():
        weights[u] += labels[edge]
        weights[v] += labels[edge]
    require(weights[hub] == even_weight, "hub incidence sum")
    for leg in range(k):
        for depth in range(1, 11):
            target = odd_weight if depth % 2 else even_weight
            require(weights[("vertex", leg, depth)] == target,
                    "wrong depth-parity incidence weight")
    require(len(set(weights.values())) == 2, "not exactly two distinct weights")
    require(all(weights[u] != weights[v] for u, v in endpoints.values()),
            "adjacent vertices have equal weights")

    roots = [hub_label] + [edge_labels[10 * leg] for leg in range(k)]
    return {
        "k": k, "H": even_weight, "O": odd_weight, "h": hub_label,
        "legs": k, "vertices": len(vertex_objects), "edges": len(endpoints),
        "labels": len(labels),
        "hub_excess_over_minimum": even_weight - (k + 1) * (k + 2) // 2,
        "hub_support_is_initial_interval": sorted(roots) == list(range(1, k + 2)),
    }


def check_explicit_upper(k):
    """Diagnostic for the reviewed universal a=10 mixed-block specialization."""
    hub = ("hub",)
    labels = {hub: 20 * k + 1}
    endpoints = {}
    for i in range(1, k + 1):
        edges = [5*k+1-i, 10*k+1-i, 6*k+1-i, k+1-i, 7*k+1-i,
                 2*k+1-i, 8*k+1-i, 3*k+1-i, 9*k+1-i, 12*k+2*i]
        vertices = [10*k+2*i, 10*k+2*i-1, 18*k+2*i, 18*k+2*i-1,
                    16*k+2*i, 16*k+2*i-1, 14*k+2*i, 14*k+2*i-1,
                    4*k+1-i, 14*k+1-2*i]
        for depth in range(1, 11):
            edge, vertex = ("edge", i, depth), ("vertex", i, depth)
            labels[edge], labels[vertex] = edges[depth-1], vertices[depth-1]
            endpoints[edge] = (hub if depth == 1 else ("vertex", i, depth-1), vertex)
    require(Counter(labels.values()) == Counter(range(1, 20*k+2)), "upper permutation")
    weights = {v: labels[v] for v in set(labels)-set(endpoints)}
    for edge, (u, v) in endpoints.items():
        weights[u] += labels[edge]
        weights[v] += labels[edge]
    expected = {(9*k*k+41*k+2)//2, 25*k+2, 26*k+1}
    require(set(weights.values()) == expected and len(expected) == 3, "upper weights")
    require(all(weights[u] != weights[v] for u, v in endpoints.values()), "upper properness")
    return {"k": k, "weights": sorted(expected)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, nargs="?", default=DEFAULT_ROOT,
                        help="directory containing the dossier's sims subdirectory")
    root = parser.parse_args().root
    all_cases, file_results = [], []
    for relative in FILES:
        raw = (root / relative).read_bytes()
        sha = hashlib.sha1(f"blob {len(raw)}\0".encode() + raw).hexdigest()
        require(sha == PINNED_BLOBS[relative], "input blob differs from pin: " + relative)
        cases = []
        for line_number, line in enumerate(raw.decode().splitlines(), 1):
            if line.strip():
                try:
                    checked = explicit_graph(*parse_certificate(line))
                except Exception as exc:
                    raise ValueError(f"{relative}:{line_number}: {exc}") from exc
                checked["file"], checked["line"] = relative, line_number
                cases.append(checked)
        file_results.append({"path": relative, "blob": sha, "cases": len(cases),
                             "ks": [c["k"] for c in cases],
                             "legs": sum(c["legs"] for c in cases),
                             "labels": sum(c["labels"] for c in cases)})
        all_cases.extend(cases)
    require(sorted(c["k"] for c in all_cases) == list(range(3, 70)),
            "certificate parameters have a missing or repeated case")
    result = {
        "status": "PASS", "ref": PUBLICATION_REF,
        "cases": len(all_cases), "legs": sum(c["legs"] for c in all_cases),
        "graph_object_labels": sum(c["labels"] for c in all_cases),
        "files": file_results, "case_results": sorted(all_cases, key=lambda x: x["k"]),
        "universal_upper_formula_diagnostics": [check_explicit_upper(k) for k in (3, 69, 70)],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
