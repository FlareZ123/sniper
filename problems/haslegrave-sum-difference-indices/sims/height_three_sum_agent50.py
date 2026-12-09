#!/usr/bin/env python3
"""Construct an optimal sum labeling for uniform final branching at height three.

Usage:
  python height_three_sum_agent50.py --rows 5,5,3 --leaves 5 --output tree.json
  python height_three_sum_agent50.py --output height_three_sum_check.json

Without --rows, run a small named collection of structurally different examples.
Only Python's standard library is used. The lower-bound theorem is proved in
../im-results/height-three-sum-indices-agent50.md; this program constructs and checks actual upper labels.
"""
from collections import deque
from pathlib import Path
import argparse
import json


class Dinic:
    def __init__(self, n):
        self.graph = [[] for _ in range(n)]

    def add(self, u, v, capacity):
        forward = [v, capacity, len(self.graph[v])]
        reverse = [u, 0, len(self.graph[u])]
        self.graph[u].append(forward)
        self.graph[v].append(reverse)
        return forward

    def flow(self, source, sink):
        total = 0
        n = len(self.graph)
        while True:
            level = [-1] * n
            level[source] = 0
            queue = deque([source])
            while queue:
                u = queue.popleft()
                for v, capacity, reverse in self.graph[u]:
                    if capacity and level[v] < 0:
                        level[v] = level[u] + 1
                        queue.append(v)
            if level[sink] < 0:
                return total
            cursor = [0] * n

            def send(u, available):
                if u == sink:
                    return available
                while cursor[u] < len(self.graph[u]):
                    edge = self.graph[u][cursor[u]]
                    v, capacity, reverse = edge
                    if capacity and level[v] == level[u] + 1:
                        sent = send(v, min(available, capacity))
                        if sent:
                            edge[1] -= sent
                            self.graph[v][reverse][1] += sent
                            return sent
                    cursor[u] += 1
                return 0

            while True:
                sent = send(source, sum(e[1] for e in self.graph[source]))
                if not sent:
                    break
                total += sent


def exact_sum_index(rows, d):
    if not rows or any(not isinstance(m, int) or m < 0 for m in rows):
        raise ValueError('Rows must be a nonempty list of nonnegative integers.')
    if not isinstance(d, int) or d < 1:
        raise ValueError('The common final branching must be a positive integer.')
    M = sum(rows)
    if M == 0:
        raise ValueError('At least one second-layer vertex is required (sum(rows)>0).')
    degree = max(len(rows), max(rows) + 1, d + 1)
    s = degree
    while M > s * (2 * s - 2 * d - 1):
        s += 1
    return s


def construct(rows, d):
    rows = list(rows)
    b = len(rows)
    M = sum(rows)
    s = exact_sum_index(rows, d)
    q = 2 * s - 2 * d - 1
    source = b + s
    sink = source + 1
    network = Dinic(sink + 1)
    references = {}
    for i, count in enumerate(rows):
        network.add(source, i, count)
        for j in range(s):
            if j != i:
                references[i, j] = network.add(i, b + j, 1)
    for j in range(s):
        network.add(b + j, sink, q)
    attained = network.flow(source, sink)
    assert attained == M
    columns = [[] for _ in range(s)]
    row_columns = [[] for _ in range(b)]
    for (i, j), edge in sorted(references.items()):
        if edge[1] == 0:
            columns[j].append(i)
            row_columns[i].append(j)
    assert all(len(js) == m and len(set(js)) == m and i not in js
               for i, (js, m) in enumerate(zip(row_columns, rows)))
    assert all(len(indices) <= q for indices in columns)

    B = 5
    palette = [B ** i for i in range(s)]
    x = B ** s
    labels = [x]
    names = ['root']
    edges = []
    levels = [0]

    def add(name, value, level, parent):
        v = len(labels)
        labels.append(value)
        names.append(name)
        levels.append(level)
        edges.append([parent, v])
        return v

    children = [add(f'child_{i}', palette[i] - x, 1, 0) for i in range(b)]
    seconds = {}
    for i, js in enumerate(row_columns):
        for j in js:
            seconds[i, j] = add(f'second_{i}_{j}', x + palette[j] - palette[i],
                                2, children[i])
    leaf_choices = {}
    for j, indices in enumerate(columns):
        u = len(indices)
        if not u:
            continue
        active = set(indices)
        available = {i: [k for k in range(s)
                         if k != j and (k == i or k not in active)]
                     for i in indices}
        # A regular tournament of odd order; for even u delete one dummy vertex.
        tournament_order = u if u % 2 else u + 1
        half = (tournament_order - 1) // 2
        for tail_index, tail in enumerate(indices):
            for head_index, head in enumerate(indices):
                if 1 <= (head_index - tail_index) % tournament_order <= half:
                    available[head].append(tail)
        assert all(len(available[i]) >= d for i in indices)
        for i in indices:
            choices = available[i][:d]
            leaf_choices[i, j] = choices
            assert len(set(choices)) == d and j not in choices
            for k in choices:
                add(f'leaf_{i}_{j}_{k}', palette[i] + palette[k] - palette[j] - x,
                    3, seconds[i, j])

    expected_order = 1 + b + M + d * M
    assert len(labels) == expected_order
    assert len(edges) == expected_order - 1
    assert len(set(labels)) == expected_order
    # Every new vertex has exactly one earlier parent, a direct tree certificate.
    assert [v for u, v in edges] == list(range(1, expected_order))
    assert all(0 <= u < v < expected_order for u, v in edges)
    sums = sorted({labels[u] + labels[v] for u, v in edges})
    assert len(sums) == s and sums == palette
    degrees = [0] * expected_order
    for u, v in edges:
        degrees[u] += 1
        degrees[v] += 1
    Delta = max(b, max(rows) + 1, d + 1)
    assert max(degrees) == Delta
    assert [levels.count(i) for i in range(4)] == [1, b, M, M * d]
    assert all(degrees[seconds[i, j]] == d + 1 for i, j in seconds)
    assert all(degrees[children[i]] == rows[i] + 1 for i in range(b))
    if s > Delta:
        assert M > (s - 1) * (2 * (s - 1) - 2 * d - 1)
        lower_reason = 'previous integer fails total column-capacity bound'
    else:
        lower_reason = 'maximum degree'
    return {
        'status': 'PASS', 'rows': rows, 'common_final_branching': d,
        'vertices': expected_order, 'maximum_degree': Delta,
        'exact_sum_index': s, 'column_capacity': q,
        'lower_bound_reason': lower_reason, 'row_columns': row_columns,
        'column_occupancies': list(map(len, columns)),
        'sum_palette': sums, 'labels': labels, 'edges': edges,
        'names': names, 'levels': levels,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rows', help='Comma-separated row lengths, e.g.5,5,3.')
    parser.add_argument('--leaves', type=int, help='Common number of final leaves.')
    parser.add_argument('--output', type=Path, default=Path('height_three_sum_check.json'))
    args = parser.parse_args()
    if args.rows is not None:
        if args.leaves is None:
            parser.error('--rows requires --leaves')
        rows = [int(x) for x in args.rows.split(',')]
        result = construct(rows, args.leaves)
        summary = {k: v for k, v in result.items()
                   if k not in ('labels', 'edges', 'names', 'levels')}
    else:
        examples = [
            ('path_four', [1], 1), ('path_seven', [1, 1], 1),
            ('perfect_binary_height_three', [2] * 2, 2),
            ('perfect_ternary_height_three', [3] * 3, 3),
            ('perfect_quaternary_height_three', [4] * 4, 4),
            ('perfect_five_ary_height_three', [5] * 5, 5),
            ('perfect_six_ary_height_three', [6] * 6, 6),
            ('perfect_eight_ary_height_three', [8] * 8, 8),
            ('unequal_with_empty_row', [1, 2, 4, 0], 3),
            ('six_sum_rejection_filter', [5, 5, 3], 5),
            ('unequal_wide_branch', [7, 1, 1, 0, 3], 6),
            ('root_degree_controls', [1] * 10, 2),
            ('single_row_controls', [9], 9),
            ('several_empty_rows', [0, 0, 0, 2], 1),
            ('six_root_four_middle', [4] * 6, 3),
        ]
        certificates = []
        summaries = []
        for name, rows, d in examples:
            cert = construct(rows, d)
            cert['example'] = name
            certificates.append(cert)
            summaries.append({k: cert[k] for k in (
                'example', 'rows', 'common_final_branching', 'vertices',
                'maximum_degree', 'exact_sum_index', 'lower_bound_reason')})
        result = {'status': 'PASS', 'examples_checked': len(certificates),
                  'total_vertices_checked': sum(c['vertices'] for c in certificates),
                  'summary': summaries, 'certificates': certificates}
        summary = {k: v for k, v in result.items() if k != 'certificates'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
