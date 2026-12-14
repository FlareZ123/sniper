#!/usr/bin/env python3
"""Exact constructive checks for the alternating-trail rank proof.

This is finite corroboration of the analytic arbitrary-order theorem. It does
not replace the proof or claim exhaustive coverage of ranks or graph orders.
All flow conservation, dissipation and bound comparisons use Fraction.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
import json
import random


def partial_maps(n):
    for k in range(n + 1):
        for domain in combinations(range(n), k):
            for values in permutations(range(n), k):
                out = [-1] * n
                for i, j in zip(domain, values):
                    out[i] = j
                yield tuple(out)


def valid(a, b):
    n = len(a)
    if n != len(b):
        return False
    for mapping in (a, b):
        vals = [j for j in mapping if j >= 0]
        if len(vals) != len(set(vals)) or any(j >= n for j in vals):
            return False
    if sum(j >= 0 for j in a + b) == 2 * n:
        return False
    for reverse in (False, True):
        seen, stack = {0}, [0]
        while stack:
            i = stack.pop()
            nxt = ([j for j in range(n) if a[j] == i or b[j] == i]
                   if reverse else [a[i], b[i]])
            for j in nxt:
                if j >= 0 and j not in seen:
                    seen.add(j)
                    stack.append(j)
        if len(seen) != n:
            return False
    return all(a[i] >= 0 or b[i] >= 0 for i in range(n))


class Network:
    def __init__(self, a, b):
        assert valid(a, b)
        self.n = n = len(a)
        self.ground = n
        self.rank = sum(j >= 0 for j in a + b) - n + 1
        self.M = n - self.rank + 1
        self.edges = []
        self.ports = [[[], []] for _ in range(n)]
        self.pair = {}
        for label, mapping in enumerate((a, b)):
            for i, j in enumerate(mapping):
                if j >= 0:
                    self.add(i, j, label)
            incoming = set(mapping) - {-1}
            for i, j in enumerate(mapping):
                if j < 0:
                    self.add(i, n, label)
                if i not in incoming:
                    self.add(n, i, label)
        assert len(self.edges) == 2 * n + self.M
        for pair in self.ports:
            assert all(len(x) == 2 for x in pair)
            for x, y in zip(pair[0], pair[1]):
                self.pair[x] = y
                self.pair[y] = x
        self.stats = Counter()

    def add(self, u, v, label):
        k = len(self.edges)
        self.edges.append((u, v, label))
        if u != self.ground:
            self.ports[u][label].append(2 * k)
        if v != self.ground:
            self.ports[v][label].append(2 * k + 1)

    def endpoint(self, port):
        return self.edges[port // 2][port % 2]

    def flip(self, v):
        a, c = self.ports[v][0]
        b, d = self.pair[a], self.pair[c]
        self.pair[a], self.pair[d] = d, a
        self.pair[c], self.pair[b] = b, c

    def decomposition(self):
        seen, trails, cycles = set(), [], []
        starts = [2 * k + side for k, edge in enumerate(self.edges)
                  for side in (0, 1) if edge[side] == self.ground]
        starts += [2 * k for k in range(len(self.edges))]
        for start in starts:
            if start // 2 in seen:
                continue
            vertex = self.endpoint(start)
            vertices, steps, port = [vertex], [], start
            while True:
                k = port // 2
                assert k not in seen
                seen.add(k)
                steps.append((k, 1 if port % 2 == 0 else -1))
                arrival = port ^ 1
                vertices.append(self.endpoint(arrival))
                if vertices[-1] == self.ground:
                    assert vertices[0] == self.ground
                    trails.append((vertices, steps))
                    break
                port = self.pair[arrival]
                if port == start:
                    assert vertices[-1] == vertices[0]
                    cycles.append((vertices, steps))
                    break
            for i in range(1, len(steps)):
                assert self.edges[steps[i - 1][0]][2] != self.edges[steps[i][0]][2]
        assert len(seen) == len(self.edges)
        assert len(trails) == self.M
        return trails, cycles

    def prepare(self):
        while True:
            trails, cycles = self.decomposition()
            if not cycles:
                break
            parts = trails + cycles
            ids = {k: i for i, (_, steps) in enumerate(parts) for k, _ in steps}
            for v, labels in enumerate(self.ports):
                i, j = ids[labels[0][0] // 2], ids[labels[0][1] // 2]
                if i != j and (i >= len(trails) or j >= len(trails)):
                    self.flip(v)
                    self.stats['closed_component_merges'] += 1
                    break
            else:
                raise AssertionError('closed component could not merge')
        while True:
            trails, cycles = self.decomposition()
            assert not cycles
            short = [t for t in trails if len(t[1]) == 2]
            if not short:
                break
            self.flip(short[0][0][1])
            self.stats['two_edge_trail_repairs'] += 1
            new_trails, new_cycles = self.decomposition()
            assert not new_cycles
            assert sum(len(t[1]) == 2 for t in new_trails) < len(short)
        assert all(len(t[1]) >= 3 for t in trails)
        return trails

    @staticmethod
    def reverse(vertices, steps):
        return list(reversed(vertices)), [(k, -s) for k, s in reversed(steps)]

    def arcs(self, trails, root):
        visits = [(ti, vi) for ti, (vertices, _) in enumerate(trails)
                  for vi, v in enumerate(vertices[1:-1], 1) if v == root]
        assert len(visits) == 2
        (ti, i), (tj, j) = visits
        vertices, steps = trails[ti]
        if ti == tj:
            self.stats['root_on_one_trail'] += 1
            left = self.reverse(vertices[:i + 1], steps[:i])
            right = (vertices[j:], steps[j:])
        else:
            self.stats['root_on_two_trails'] += 1
            left = self.reverse(vertices[:i + 1], steps[:i])
            right = (vertices[i:], steps[i:])
        assert sum(len(t[1]) for t in (left, right)) <= 2 * self.rank
        for vertices, steps in (left, right):
            assert vertices[0] == root and vertices[-1] == self.ground
            assert root not in vertices[1:] and self.ground not in vertices[:-1]
            for (k, _), (l, _) in zip(steps, steps[1:]):
                assert self.edges[k][2] != self.edges[l][2]
        return [left, right]

    def flow_energy(self, flow, p, root):
        q = 1 - p
        divergence = [F(0)] * (self.n + 1)
        energy = F(0)
        for (u, v, label), current in zip(self.edges, flow):
            if u == v:
                continue
            divergence[u] += current
            divergence[v] -= current
            energy += 2 * current * current / (p if label == 0 else q)
        assert divergence[root] == 1 and divergence[self.ground] == -1
        assert all(x == 0 for i, x in enumerate(divergence)
                   if i not in (root, self.ground))
        return energy

    def check_root(self, trails, root, p):
        q = 1 - p
        if any((u == root and v == self.ground) or
               (v == root and u == self.ground) for u, v, _ in self.edges):
            self.stats['defective_root'] += 1
            assert q >= 2 * p * q / (self.rank + p - q)
            return
        arcs = self.arcs(trails, root)
        flow = [F(0)] * len(self.edges)
        selected = set()
        for _, steps in arcs:
            for k, sign in steps:
                assert k not in selected
                selected.add(k)
                flow[k] = F(sign, 2)
        cost = self.flow_energy(flow, p, root)
        general = (self.rank + p - q) / (2 * p * q)
        assert cost <= general
        if self.rank % 2 or p > F(2, 3):
            self.stats['general_bound'] += 1
            return
        target = self.rank / (2 * p * q)
        if cost <= target:
            self.stats['even_bound_without_repair'] += 1
            return
        counts = Counter(self.edges[k][2] for k in selected)
        assert counts[0] == self.rank - 1 and counts[1] == self.rank + 1
        for vertices, steps in arcs:
            seen = {}
            for j, v in enumerate(vertices):
                if v in seen:
                    for k, _ in steps[seen[v]:j]:
                        flow[k] = 0
                    self.stats['even_closed_subtrail_repair'] += 1
                    assert self.flow_energy(flow, p, root) <= target
                    return
                seen[v] = j
        assert self.M > 1
        candidates = [(k, u if v == self.ground else v)
                      for k, (u, v, _) in enumerate(self.edges)
                      if k not in selected and self.ground in (u, v)
                      and any((u if v == self.ground else v) in vs for vs, _ in arcs)]
        assert candidates
        edge, v = candidates[0]
        u0, v0, label = self.edges[edge]
        sign = 1 if u0 == v else -1
        for vertices, steps in arcs:
            if v in vertices[1:-2]:
                j = vertices.index(v)
                for k, _ in steps[j:]:
                    flow[k] = 0
                flow[edge] = F(sign, 2)
                self.stats['even_internal_ground_shortcut'] += 1
                assert self.flow_energy(flow, p, root) <= target
                return
        for vertices, steps in arcs:
            if vertices[-2] == v:
                old, oldsign = steps[-1]
                assert self.edges[old][2] == 1
                if label == 0:
                    flow[old] = 0
                    flow[edge] = F(sign, 2)
                    self.stats['even_endpoint_label_swap'] += 1
                else:
                    flow[old] = F(oldsign, 4)
                    flow[edge] = F(sign, 4)
                    self.stats['even_parallel_ground_split'] += 1
                assert self.flow_energy(flow, p, root) <= target
                return
        raise AssertionError('unused cemetery edge has no selected vertex')


def path_graph(r):
    a, b = [-1] * r, [-1] * r
    a[0] = 0
    for i in range(r - 1):
        out = b if i % 2 == 0 else a
        out[i], out[i + 1] = i + 1, i
    return tuple(a), tuple(b)


def main():
    graphs = set()
    for n in (1, 2, 3):
        maps = list(partial_maps(n))
        graphs.update((a, b) for a, b in product(maps, repeat=2) if valid(a, b))
    for r in range(1, 25):
        graphs.add(path_graph(r))
    graphs.add(((0, 2, 1, 3), (1, 3, -1, 0)))
    rng = random.Random(32020261214)
    for _ in range(10000):
        n = rng.randrange(4, 13)
        maps = []
        for _label in (0, 1):
            m = list(range(n))
            rng.shuffle(m)
            for i in range(n):
                if rng.randrange(8) == 0:
                    m[i] = -1
            maps.append(tuple(m))
        a, b = maps
        if valid(a, b):
            graphs.add((a, b))
    total = Counter()
    biases = (F(1, 2), F(3, 5), F(2, 3), F(9, 10))
    roots = 0
    for a, b in sorted(graphs):
        net = Network(a, b)
        trails = net.prepare()
        for root in range(net.n):
            for p in biases:
                net.check_root(trails, root, p)
                roots += 1
        total.update(net.stats)
    print(json.dumps({
        'status': 'PASS', 'graphs': len(graphs), 'root_bias_cases': roots,
        'biases': [str(p) for p in biases], 'counts': dict(sorted(total.items())),
        'scope': 'Exact constructive flow checks; exhaustive labeled graphs only through order3, plus sharp paths through rank24 and deterministic sampled higher-order graphs. The arbitrary-rank theorem is analytic.'
    }, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
