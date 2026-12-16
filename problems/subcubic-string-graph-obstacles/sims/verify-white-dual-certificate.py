#!/usr/bin/env python3
"""Verify a finite dual certificate for White's full remote-pair obstruction."""
import json
import sys
from pathlib import Path


def edge_from_label(label, m, s):
    kind, raw = label.split("_")
    i = int(raw)
    if kind == "A":
        return (("e", i), ("o", i))
    if kind == "B":
        return (("o", i), ("e", (i + 1) % m))
    if kind == "C":
        return (("e", i), ("o", (i + s) % m))
    raise ValueError(f"unknown edge label: {label}")


def verify(path):
    data = json.loads(Path(path).read_text())
    m, s = data["m"], data["s"]
    vertices = [("e", i) for i in range(m)] + [("o", i) for i in range(m)]
    edges = {}
    for kind in ("A", "B", "C"):
        for i in range(m):
            label = f"{kind}_{i}"
            edges[label] = edge_from_label(label, m, s)

    graph_edges = {frozenset(edge) for edge in edges.values()}
    positions = {
        **{("e", i): 2 * i for i in range(m)},
        **{("o", i): 2 * i + 1 for i in range(m)},
    }

    def remote(edge1, edge2):
        if len(set(edge1 + edge2)) != 4:
            return False
        return not any(
            frozenset((u, v)) in graph_edges
            for u in edge1
            for v in edge2
        )

    def crosses(edge1, edge2):
        a, b = sorted(positions[v] for v in edge1)
        c, d = sorted(positions[v] for v in edge2)
        return a < c < b < d or c < a < d < b

    selected = set()
    for pair in data["selectedPairs"]:
        if len(pair) != 2 or pair[0] == pair[1]:
            raise ValueError("malformed selected pair")
        key = tuple(sorted(pair))
        if key in selected:
            raise ValueError(f"duplicate selected pair: {key}")
        selected.add(key)
        e1, e2 = edges[key[0]], edges[key[1]]
        if not remote(e1, e2):
            raise ValueError(f"selected pair is not remote: {key}")

    if len(selected) != data["supportSize"]:
        raise ValueError("support-size metadata mismatch")

    # Each partner graph has even degree at every vertex.
    for edge_label, edge in edges.items():
        for vertex in vertices:
            if vertex in edge:
                continue
            degree = 0
            for partner_label, partner in edges.items():
                if vertex not in partner:
                    continue
                key = tuple(sorted((edge_label, partner_label)))
                degree ^= int(key in selected)
            if degree:
                raise ValueError(
                    f"odd partner degree for edge {edge_label}, vertex {vertex}"
                )

    crossing_parity = 0
    for a, b in selected:
        crossing_parity ^= int(crosses(edges[a], edges[b]))
    if crossing_parity != 1 or data["crossingParity"] != 1:
        raise ValueError("crossing parity is not odd")

    return len(selected), crossing_parity


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("usage: verify-white-dual-certificate.py CERT.json [...]")
    for filename in sys.argv[1:]:
        support, crossing = verify(filename)
        print(f"PASS {filename}: support={support}, crossing parity={crossing}")
