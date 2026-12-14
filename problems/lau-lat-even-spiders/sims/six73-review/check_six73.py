#!/usr/bin/env python3
"""Independent literal graph audit of A6's complete length-six witnesses.

This script imports no author code. It constructs disjoint vertex and edge
objects, derives adjacency and incidence from actual edge endpoints, and
reconstructs vertex labels by subtracting incident edge labels from the
specified parity weights. The author expander is read only for its pin.
"""
from __future__ import annotations

from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ALPHABET = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
DIGITS = {symbol: value for value, symbol in enumerate(ALPHABET)}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git_blob(raw):
    return hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()


def pinned_input(item):
    candidates = [ROOT / item['local']]
    candidates += [parent / item['path'] for parent in (ROOT, *ROOT.parents)]
    for path in candidates:
        if path.is_file():
            raw = path.read_bytes()
            require(git_blob(raw) == item['blob'], f'Frozen input hash mismatch: {path}')
            return raw
    raise FileNotFoundError(item['path'])


def audit_record(line):
    fields = line.split()
    require(len(fields) == 5, 'Record must have exactly k,H,O,h,edge-code')
    k, H, O, h = map(int, fields[:4])
    code = fields[4]
    require(3 <= k <= 38, f'Parameter outside required range: {k}')
    require(len(code) == 12*k, f'Wrong code length at k={k}')
    require(all(symbol in DIGITS for symbol in code), f'Invalid radix-64 symbol at k={k}')
    edge_values = [64*DIGITS[code[pos]] + DIGITS[code[pos+1]]
                   for pos in range(0, len(code), 2)]
    require(len(edge_values) == 6*k, f'Wrong edge count at k={k}')

    hub = ('hub',)
    vertices = [hub] + [('vertex', leg, depth)
                        for leg in range(k) for depth in range(1, 7)]
    vertex_set = set(vertices)
    endpoints = {}
    labels = {hub: h}
    incident = {vertex: [] for vertex in vertices}
    adjacent = defaultdict(set)
    for leg in range(k):
        previous = hub
        for depth in range(1, 7):
            current = ('vertex', leg, depth)
            edge = ('edge', leg, depth)
            endpoints[edge] = (previous, current)
            labels[edge] = edge_values[6*leg+depth-1]
            for vertex, other in [(previous, current), (current, previous)]:
                incident[vertex].append(edge)
                adjacent[vertex].add(other)
            previous = current

    edges = list(endpoints)
    objects = vertices + edges
    require(len(vertex_set) == 6*k+1 and len(endpoints) == 6*k, f'Wrong graph size at k={k}')
    require(len(set(objects)) == 12*k+1, f'Object collision at k={k}')
    require(all(u in vertex_set and v in vertex_set and u != v
                for u, v in endpoints.values()), f'Invalid edge endpoint at k={k}')
    require(len({frozenset(pair) for pair in endpoints.values()}) == 6*k,
            f'Parallel edges at k={k}')
    require(len(incident[hub]) == k, f'Wrong hub degree at k={k}')
    require(all(len(incident[v]) == (1 if v[2] == 6 else 2)
                for v in vertices if v != hub), f'Wrong leg degrees at k={k}')
    seen, pending = {hub}, [hub]
    while pending:
        for neighbor in adjacent[pending.pop()]:
            if neighbor not in seen:
                seen.add(neighbor)
                pending.append(neighbor)
    require(seen == vertex_set, f'Disconnected encoded graph at k={k}')

    # Reconstruct using the incidence dictionary, never a row formula.
    for vertex in vertices:
        if vertex != hub:
            desired = H if vertex[2] % 2 == 0 else O
            labels[vertex] = desired - sum(labels[edge] for edge in incident[vertex])
    all_labels = [labels[obj] for obj in objects]
    require(Counter(all_labels) == Counter(range(1, 12*k+2)),
            f'Labels are not a bijection onto 1..12k+1 at k={k}')
    require(min(all_labels) == 1 and max(all_labels) == 12*k+1,
            f'Wrong label endpoints at k={k}')

    weights = {v: labels[v] + sum(labels[e] for e in incident[v]) for v in vertices}
    counts = Counter(weights.values())
    require(H != O and set(counts) == {H, O}, f'Not exactly two weights at k={k}')
    require(weights[hub] == H, f'Wrong actual hub weight at k={k}')
    require(all(weights[v] == (H if v[2] % 2 == 0 else O)
                for v in vertices if v != hub), f'Wrong actual parity weight at k={k}')
    require(counts[H] == 3*k+1 and counts[O] == 3*k, f'Wrong color-class sizes at k={k}')
    require(all(weights[u] != weights[v] for u, v in endpoints.values()),
            f'Improper adjacent weights at k={k}')

    # Independently connect the literal graph to the manuscript's obstruction.
    # The groups partition actual graph objects by their signed coefficient.
    groups = [
        [hub],
        [('edge', leg, 1) for leg in range(k)],
        [('vertex', leg, 5) for leg in range(k)],
        [('vertex', leg, 3) for leg in range(k)],
        [('edge', leg, depth) for leg in range(k) for depth in [3, 5]]
          + [('vertex', leg, depth) for leg in range(k) for depth in [1, 2]],
        [('edge', leg, depth) for leg in range(k) for depth in [2, 4, 6]]
          + [('vertex', leg, 4) for leg in range(k)],
        [('vertex', leg, 6) for leg in range(k)],
    ]
    require(Counter(obj for group in groups for obj in group) == Counter(objects),
            f'Coefficient groups omit or duplicate actual objects at k={k}')
    coefficients = [6*k, 6*k-1, 1, 0, -1, -2, -3]
    weighted_identity = sum(coefficient*sum(labels[obj] for obj in group)
                            for coefficient, group in zip(coefficients, groups))
    require(weighted_identity == 0, f'Graph coefficient identity fails at k={k}')
    prefix_records, running = [], []
    for group in groups[:-1]:
        running.extend(group)
        size = len(running)
        total = sum(labels[obj] for obj in running)
        lower = size*(size+1)//2
        require(total >= lower, f'Distinct-label prefix bound fails at k={k}')
        prefix_records.append({'objects': size, 'sum': total, 'minimum_sum': lower})
    require([p['objects'] for p in prefix_records] ==
            [1, k+1, 2*k+1, 3*k+1, 7*k+1, 11*k+1], f'Wrong prefix sizes at k={k}')
    factors = [1, 6*k-2, 1, 1, 1, 1]
    T = (12*k+1)*(12*k+2)//2
    require(sum(a*p['sum'] for a, p in zip(factors, prefix_records)) == 3*T,
            f'Summation-by-parts identity fails at k={k}')
    doubled_prefix_slack = sum(a*2*(p['sum']-p['minimum_sum'])
                                for a, p in zip(factors, prefix_records))
    require(doubled_prefix_slack == -k*(6*k*k-233*k-33),
            f'Cutoff polynomial identity fails at k={k}')

    encoding = [{'object': list(obj), 'label': labels[obj]} for obj in objects]
    digest = hashlib.sha256(json.dumps(encoding, separators=(',', ':')).encode()).hexdigest()
    return {
        'k': k, 'H': H, 'O': O, 'hub_label': h,
        'vertices': len(vertices), 'edges': len(edges), 'objects': len(objects),
        'actual_hub_weight': weights[hub],
        'attained_weights': [{'weight': weight, 'vertices': counts[weight]}
                             for weight in sorted(counts)],
        'degree_counts': [{'degree': degree, 'vertices': count}
                          for degree, count in sorted(Counter(map(len, incident.values())).items())],
        'connected': True, 'simple': True, 'label_bijection': True,
        'all_edges_proper': True, 'exact_weight_count': 2,
        'literal_object_labels_sha256': digest,
        'signed_graph_identity': weighted_identity,
        'prefixes': prefix_records,
        'doubled_prefix_slack': doubled_prefix_slack,
        'hub_minimum_sum_slack': H-(k+1)*(k+2)//2,
    }


def main():
    manifest = json.loads((ROOT/'data/manifest.json').read_text())
    pins, data = [], None
    for item in manifest:
        raw = pinned_input(item)
        pins.append({'path': item['path'], 'role': item['role'], 'commit': item['commit'],
                     'git_blob': item['blob'], 'sha256': hashlib.sha256(raw).hexdigest(),
                     'bytes': len(raw)})
        if item['role'] == 'witness_data':
            require(data is None, 'Duplicate witness data input')
            data = raw
    require(data is not None, 'Missing witness data')
    records = [audit_record(line) for line in data.decode().splitlines() if line.strip()]
    require([r['k'] for r in records] == list(range(3, 39)),
            'Expected exactly one certificate in increasing order for every k=3..38')
    report = {
        'verdict': 'PASS', 'review_identity': 'Agent73',
        'source_commit': manifest[0]['commit'],
        'method': 'Independent explicit graph objects and edge-endpoint incidence; no author code imported or executed',
        'scope': 'All 36 literal finite witnesses and their graph/prefix identities; no universal Lean theorem or literature-priority verdict is claimed by this script',
        'cases': len(records), 'legs': sum(r['k'] for r in records),
        'vertices': sum(r['vertices'] for r in records),
        'edges': sum(r['edges'] for r in records),
        'objects': sum(r['objects'] for r in records),
        'all_label_bijections': True, 'all_graphs_connected_and_simple': True,
        'all_edges_proper': True, 'exact_weight_count_each': 2,
        'all_signed_incidence_and_prefix_identities': True,
        'input_pins': pins, 'records': records,
    }
    require((report['legs'], report['vertices'], report['edges'], report['objects']) ==
            (738, 4464, 4428, 8892), 'Unexpected aggregate totals')
    (ROOT/'independent-report.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({key: value for key, value in report.items()
                      if key not in {'records', 'input_pins'}}, indent=2))
    print('Endpoint:', json.dumps(records[-1], sort_keys=True))


if __name__ == '__main__':
    main()
