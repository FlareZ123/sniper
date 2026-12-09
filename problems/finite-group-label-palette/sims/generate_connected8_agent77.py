#!/usr/bin/env python3
"""Generate every connected unlabeled simple graph of order eight as graph6.

Every connected order-eight graph has a non-cut vertex, so it is an extension
of a connected order-seven graph. NetworkX's graph atlas contains all such
order-seven isomorphism classes. WL hashes only bucket candidates; exact
VF2 isomorphism checks remove duplicates inside each bucket.
"""
from collections import defaultdict
from pathlib import Path
import argparse
import hashlib
import warnings
import networkx as nx


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", default="connected8.g6")
    args = parser.parse_args()
    warnings.filterwarnings("ignore", category=UserWarning)

    atlas = nx.graph_atlas_g()
    seeds = [g.copy() for g in atlas if len(g) == 7 and nx.is_connected(g)]
    assert len(seeds) == 853, len(seeds)

    buckets = defaultdict(list)
    for g in seeds:
        for mask in range(1, 1 << 7):
            h = nx.Graph(g)
            h.add_node(7)
            h.add_edges_from((7, v) for v in range(7) if (mask >> v) & 1)
            key = nx.weisfeiler_lehman_graph_hash(h, iterations=3)
            bucket = buckets[key]
            if any(nx.is_isomorphic(h, old) for old in bucket):
                continue
            bucket.append(h)

    graphs = [g for bucket in buckets.values() for g in bucket]
    assert len(graphs) == 11117, len(graphs)
    lines = [nx.to_graph6_bytes(g, header=False).decode("ascii").strip() for g in graphs]
    assert len(set(lines)) == len(lines)
    payload = ("\n".join(lines) + "\n").encode("ascii")
    Path(args.output).write_bytes(payload)
    print(f"connected_order7_classes={len(seeds)}")
    print(f"connected_order8_classes={len(lines)}")
    print(f"graph6_sha256={hashlib.sha256(payload).hexdigest()}")
    print(f"output_bytes={len(payload)}")


if __name__ == "__main__":
    main()
