#!/usr/bin/env python3
"""Independent graph-incidence audit of the frozen A1/A35 length-ten packet.

No author verifier is imported. Input source paths, revision and Git blob IDs
are recorded in data/manifest.json. Run from any working directory.
"""
from __future__ import annotations

import collections
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ALPHABET = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
DIGIT = {character: digit for digit, character in enumerate(ALPHABET)}


def git_blob(data: bytes) -> str:
    return hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()


def pinned_bytes(item: dict) -> bytes:
    """Use frozen local copies, or the exact canonical file in a checkout."""
    candidates = [ROOT / item['local']]
    candidates += [parent / item['source'] for parent in (ROOT, *ROOT.parents)]
    for path in candidates:
        if path.is_file():
            raw = path.read_bytes()
            if git_blob(raw) != item['blob']:
                raise ValueError(f'Git blob mismatch: {path}')
            return raw
    raise FileNotFoundError(f"Pinned source unavailable: {item['source']}")


def decode_record(line: str):
    fields = line.split()
    k, hub_target, odd_target, hub_label = map(int, fields[:4])
    if len(fields) == 5:
        code = fields[4]
        if len(code) != 20 * k or any(c not in DIGIT for c in code):
            raise ValueError(f'Bad radix-64 data at k={k}')
        edges = [64 * DIGIT[a] + DIGIT[b] for a, b in zip(code[::2], code[1::2])]
    else:
        edges = [int(x) for x in fields[4:]]
    if len(edges) != 10 * k:
        raise ValueError(f'Wrong edge count at k={k}')
    return k, hub_target, odd_target, hub_label, edges


def check_record(line: str) -> dict:
    k, target_even, target_odd, h, encoded_edges = decode_record(line)
    hub = ('hub',)
    vertices = {hub: h}
    edges = {}
    incidence = collections.defaultdict(list)
    for leg in range(k):
        for depth in range(1, 11):
            current = (leg, depth)
            previous = hub if depth == 1 else (leg, depth - 1)
            label = encoded_edges[10 * leg + depth - 1]
            following = encoded_edges[10 * leg + depth] if depth != 10 else 0
            requested_weight = target_odd if depth % 2 else target_even
            vertices[current] = requested_weight - label - following
            edge = (previous, current)
            edges[edge] = label
            incidence[previous].append(edge)
            incidence[current].append(edge)

    nobjects = 20 * k + 1
    counts = collections.Counter(vertices.values()) + collections.Counter(edges.values())
    assert len(vertices) == 10 * k + 1 and len(edges) == 10 * k
    assert counts == collections.Counter(range(1, nobjects + 1)), ('Not a total bijection', k)
    assert len(incidence[hub]) == k
    assert all(len(incidence[v]) == (1 if v[1] == 10 else 2) for v in vertices if v != hub)

    weights = {v: label + sum(edges[e] for e in incidence[v]) for v, label in vertices.items()}
    assert set(weights.values()) == {target_even, target_odd} and target_even != target_odd
    assert all(weights[u] != weights[v] for u, v in edges), ('Improper labeling', k)
    assert weights[hub] == target_even
    assert all(weights[v] == (target_even if v[1] % 2 == 0 else target_odd) for v in vertices if v != hub)

    # Independently collect the two label supports in the impossibility proof.
    hub_support = [vertices[hub]] + [edges[e] for e in incidence[hub]]
    even_support = []
    for v in vertices:
        if v != hub and v[1] % 2 == 0:
            even_support += [vertices[v]] + [edges[e] for e in incidence[v]]
    assert len(hub_support) == k + 1 and len(set(hub_support)) == k + 1
    assert len(even_support) == 14 * k and len(set(even_support)) == 14 * k
    assert sum(hub_support) == target_even and sum(even_support) == 5 * k * target_even
    assert 2 * target_even >= (k + 1) * (k + 2)
    assert 10 * target_even <= 14 * (26 * k + 3)
    return dict(k=k, H=target_even, O=target_odd, h=h,
                vertices=len(vertices), edges=len(edges), labels=nobjects,
                hub_slack=2 * target_even - (k + 1) * (k + 2),
                even_slack=14 * (26 * k + 3) - 10 * target_even)


def main():
    manifest = json.loads((ROOT / 'data/manifest.json').read_text())
    records = []
    pins = []
    for item in manifest:
        raw = pinned_bytes(item)
        pins.append(dict(path=item['source'], blob=item['blob'], bytes=len(raw)))
        records.extend(check_record(line) for line in raw.decode().splitlines() if line.strip())
    records.sort(key=lambda row: row['k'])
    assert [row['k'] for row in records] == list(range(3, 70))
    assert sum(row['k'] for row in records) == 2412
    assert sum(row['labels'] for row in records) == 48307
    report = dict(verdict='PASS', source_commit=manifest[0]['commit'],
                  cases=len(records), legs=sum(row['k'] for row in records),
                  labels=sum(row['labels'] for row in records),
                  all_graph_objects_bijective=True, all_edges_proper=True,
                  exact_weight_count=2, input_pins=pins, records=records)
    (ROOT / 'independent-report.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({key: value for key, value in report.items() if key not in {'records', 'input_pins'}}, indent=2))
    print('Endpoint:', records[-1])


if __name__ == '__main__':
    main()
