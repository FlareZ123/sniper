#!/usr/bin/env python3
"""Unambiguous least-model table projection and its three-color median splice.

The table must be a complete boundary projection of a satisfiable 2-CNF.
Short B vertices are existentially projected out before table construction.
The checker counts paths as well as words, so ambiguity is detected directly.
The language tests extension to B. Any additional P-P word constraints must
be imposed separately; the displayed selector and sequential families have
independent P suffixes.
"""

from __future__ import annotations

import json
from collections import Counter
from itertools import product
from math import log2
from pathlib import Path
from random import Random

from prefix_closure45 import Vertex, edge, literal_models, literal_accepts
from median_subset_obstruction45 import selector_family, explicit_models


class LeastTableUFA:
    def __init__(self, rows):
        self.rows = tuple(sorted(set(map(tuple, rows))))
        assert self.rows
        self.q = len(self.rows)
        self.reference = self.rows[0]
        n = len(self.reference)
        assert all(len(t) == n for t in self.rows)
        assert all(len({t[i] for t in self.rows}) <= 2 for i in range(n))
        support = [sum(1 << j for j, t in enumerate(self.rows)
                       if t[i] != self.reference[i]) for i in range(n)]
        self.sources, self.mark = [], []
        for t in self.rows:
            true_classes = {support[i] for i in range(n) if t[i] != self.reference[i]}
            sources = tuple(sorted(s for s in true_classes
                                   if not any(z != s and z & ~s == 0 for z in true_classes)))
            self.sources.append(sources)
            self.mark.append(tuple(sum(1 << j for j, s in enumerate(sources)
                                       if support[i] == s) for i in range(n)))
        self.W = sum(1 << len(s) for s in self.sources)
        source_family = {frozenset(s) for s in self.sources}
        assert len(source_family) == self.q
        # This checks the extra downset bound on the actual source family.
        for sources in self.sources:
            for bits in range(1 << len(sources)):
                subset = frozenset(s for j, s in enumerate(sources) if bits >> j & 1)
                assert subset in source_family, "Table violates the required 2-CNF source property"
        assert self.W <= self.q ** log2(3) + 1e-8
        self.initial = tuple((j, 0) for j in range(self.q))

    def step(self, state, pins):
        if pins is None:
            return None
        j, seen = state
        t = self.rows[j]
        for i, value in pins:
            if t[i] != value:
                return None
            if value != self.reference[i]:
                seen |= self.mark[j][i]
        return j, seen

    def final(self, state):
        j, seen = state
        return seen == (1 << len(self.sources[j])) - 1

    def compatible(self, pins):
        return any(self.step(state, pins) is not None for state in self.initial)

    def initialize(self, pins):
        return tuple(dest for state in self.initial
                     if (dest := self.step(state, pins)) is not None)

    def paths(self, word):
        states = self.initial
        for pins in word:
            states = tuple(dest for state in states
                           if (dest := self.step(state, pins)) is not None)
        return sum(self.final(state) for state in states)


class TableComponent:
    def __init__(self, vertices, split, members, supplied=None):
        self.members = tuple(members)
        self.long = tuple(v for v in members if vertices[v].reach >= split)
        self.local = {v: i for i, v in enumerate(self.long)}
        self.lo = min((vertices[v].height for v in self.long), default=None)
        self.hi = max((vertices[v].height for v in self.long), default=None)
        self.last = max((vertices[v].reach for v in self.long), default=-1)
        if supplied is None:
            indices = {v: i for i, v in enumerate(members)}
            edges = [(indices[u], indices[v]) for u in members for v in members
                     if u < v and edge(vertices, u, v)]
            full = [t for t in product(*(vertices[v].palette for v in members))
                    if all(t[a] != t[b] for a, b in edges)]
            rows = {tuple(t[indices[v]] for v in self.long) for t in full}
            self.full_model_count = len(full)
        else:
            rows = supplied
            self.full_model_count = None
        self.table = LeastTableUFA(rows) if rows else None
        self.pins = []
        for p in range(split, len(vertices)):
            row = []
            for mask in range(8):
                pins, impossible = [], False
                for v in self.long:
                    if not edge(vertices, v, p):
                        continue
                    remaining = [c for c in vertices[v].palette if not (mask >> c & 1)]
                    if not remaining:
                        impossible = True
                        break
                    if len(remaining) == 1:
                        pins.append((self.local[v], remaining[0]))
                row.append(None if impossible else tuple(pins))
            self.pins.append(tuple(row))
        self.canonical = []
        for color in range(3):
            history = ()
            at_layer = [history]
            for row in self.pins:
                new = row[1 << color]
                history = None if history is None or new is None else history + new
                at_layer.append(history)
            self.canonical.append(tuple(at_layer))


class MedianTableUFA:
    def __init__(self, vertices, split, supplied_tables=None):
        self.vertices, self.split = vertices, split
        self.m = len(vertices) - split
        unseen, self.components = set(range(split)), []
        while unseen:
            start = min(unseen)
            unseen.remove(start)
            group, frontier = [start], [start]
            while frontier:
                u = frontier.pop()
                nxt = [v for v in unseen if edge(vertices, u, v)]
                for v in nxt:
                    unseen.remove(v)
                    group.append(v)
                    frontier.append(v)
            members = tuple(sorted(group))
            given = None if supplied_tables is None else supplied_tables.get(members)
            self.components.append(TableComponent(vertices, split, members, given))
        self.sat = all(c.table is not None for c in self.components)
        self.sentinel = min(v.height for v in vertices) - 1
        self.initial = ((self.sentinel, 0, self.sentinel, 1), None)
        self.cache = {}
        self.events = Counter()

    def critical(self, layer, median):
        anchor = self.split + layer
        found = [i for i, c in enumerate(self.components)
                 if c.long and c.last >= anchor and c.lo < median <= c.hi]
        assert len(found) <= 1
        return found[0] if found else None

    def top_update(self, top, height, mask):
        h1, a, h2, b = top
        values = {a: h1, b: h2, 3 - a - b: self.sentinel}
        for color in range(3):
            if mask >> color & 1:
                values[color] = max(values[color], height)
        ordered = sorted(values, key=lambda color: (-values[color], color))[:2]
        return values[ordered[0]], ordered[0], values[ordered[1]], ordered[1]

    def step(self, layer, state, mask):
        key = layer, state, mask
        if key not in self.cache:
            self.cache[key] = self._step(layer, state, mask)
        return self.cache[key]

    def _step(self, layer, state, mask):
        p = self.split + layer
        allowed = sum(1 << c for c in self.vertices[p].palette)
        if not self.sat or mask == 0 or mask & ~allowed:
            return ()
        top, branch = state
        _, a, median, b = top
        old = self.critical(layer, median)
        assert (branch is None) == (old is None)
        updated, canonical_pins = None, {}
        for ci, component in enumerate(self.components):
            if not component.long or component.last < p:
                continue
            if component.hi < median:
                self.events["forced_checks"] += 1
                if mask >> (3 - a - b) & 1 and any(edge(self.vertices, v, p) for v in component.long):
                    return ()
                continue
            current = component.pins[layer][mask]
            if ci == old:
                assert branch[0] == ci
                updated = component.table.step(branch[1:], current)
                if updated is None:
                    return ()
            else:
                assert component.lo >= median
                previous = component.canonical[a][layer]
                pins = None if previous is None or current is None else previous + current
                if not component.table.compatible(pins):
                    return ()
                canonical_pins[ci] = pins
        next_top = self.top_update(top, self.vertices[p].height, mask)
        new = self.critical(layer + 1, next_top[2])
        if old is not None and old != new:
            self.events["historical_exits"] += 1
            assert updated is not None
            if not self.components[old].table.final(updated):
                self.events["nonleast_exit_rejections"] += 1
                return ()
        if new is None:
            return ((next_top, None),)
        if new == old:
            return ((next_top, (new,) + updated),)
        self.events["historical_entries"] += 1
        branches = self.components[new].table.initialize(canonical_pins[new])
        return tuple((next_top, (new,) + candidate) for candidate in branches)

    def paths(self, masks):
        states = Counter({self.initial: 1}) if self.sat else Counter()
        for layer, mask in enumerate(masks):
            nxt = Counter()
            for state, count in states.items():
                for dest in self.step(layer, state, mask):
                    nxt[dest] += count
            states = nxt
        assert all(branch is None for _, branch in states)
        return sum(states.values())

    def count(self, singletons=False):
        states = Counter({self.initial: 1}) if self.sat else Counter()
        widths = [len(states)]
        for layer in range(self.m):
            nxt = Counter()
            for state, count in states.items():
                for mask in ((1, 2, 4) if singletons else range(1, 8)):
                    for dest in self.step(layer, state, mask):
                        nxt[dest] += count
            states = nxt
            widths.append(len(states))
        assert all(branch is None for _, branch in states)
        return sum(states.values()), widths


def generic_table_audit(seed=45522026, cases=80):
    rng, words, hidden_collapses = Random(seed), 0, 0
    tables, maximum_q, maximum_W = 0, 0, 0
    for case in range(cases):
        n = rng.randrange(3, 8)
        clauses = [(rng.randrange(n), rng.randrange(2), rng.randrange(n), rng.randrange(2))
                   for _ in range(rng.randrange(1, 2 * n + 2))]
        models = [t for t in product((0, 1), repeat=n)
                  if all(t[i] == x or t[j] == y for i, x, j, y in clauses)]
        if not models:
            continue
        boundary = sorted(rng.sample(range(n), rng.randrange(1, n)))
        rows = {tuple(t[i] for i in boundary) for t in models}
        table = LeastTableUFA(rows)
        hidden_collapses += len(models) > len(rows)
        tables += 1
        maximum_q, maximum_W = max(maximum_q, table.q), max(maximum_W, table.W)
        alphabet = [(), None, ((0, 0),), ((0, 1),), ((0, 0), (0, 1))]
        if len(boundary) >= 2:
            alphabet += [((1, 0),), ((1, 1),), ((0, 1), (1, 0))]
        for word in product(alphabet, repeat=3):
            expected = any(all(pins is not None and all(row[i] == value for i, value in pins)
                               for pins in word) for row in rows)
            assert table.paths(word) == int(expected), (case, rows, word)
            words += 1
        assert table.paths(()) == 1
    cubes = []
    for r in range(9):
        table = LeastTableUFA(product((0, 1), repeat=r))
        assert table.q == 2 ** r and table.W == 3 ** r
        cubes.append({"dimension": r, "q": table.q, "source_marker_width_W": table.W})
    return {"seed": seed, "genuine_projected_2CNF_tables": tables,
            "tables_with_hidden_witness_multiplicity": hidden_collapses,
            "literal_unit_words_checked": words, "maximum_random_q": maximum_q,
            "maximum_random_W": maximum_W, "Boolean_cube_equalities": cubes}


def graph_audit(seed=45633026, cases=36):
    rng, words, ambiguity_checks, multiplicity_cases = Random(seed), 0, 0, 0
    events = Counter()
    palettes = [(0,), (1,), (2,), (0, 1), (0, 2), (1, 2)]
    for case in range(cases):
        split, p_count = rng.randrange(3, 9), rng.randrange(2, 5)
        n = split + p_count
        heights = rng.sample(range(3 * n), n)
        vertices = [Vertex(heights[i], rng.randrange(i, n),
                           rng.choice(palettes) if i < split else (0, 1, 2))
                    for i in range(n)]
        compiler = MedianTableUFA(vertices, split)
        models = literal_models(vertices, split)
        assert compiler.sat == bool(models)
        multiplicity_cases += any(c.table is not None and c.full_model_count > c.table.q
                                  for c in compiler.components)
        wanted = 0
        for masks in product(range(1, 8), repeat=p_count):
            expected = literal_accepts(vertices, split, models, masks)
            paths = compiler.paths(masks)
            assert paths == int(expected), (case, vertices, masks, paths, expected)
            wanted += expected
            words += 1
            ambiguity_checks += 1
        assert compiler.count()[0] == wanted
        events.update(compiler.events)
    return {"seed": seed, "represented_instances": cases,
            "literal_nonempty_words_checked": words,
            "exact_accepting_path_multiplicity_checks": ambiguity_checks,
            "instances_with_hidden_short_multiplicity": multiplicity_cases,
            "transition_events": dict(events)}


def selector_audit():
    result = []
    for m in (1, 2, 4, 8, 12, 24):
        vertices, split, _ = selector_family(m)
        long = [v for v in range(split) if vertices[v].reach >= split]
        rows = [tuple(model[v] for v in long) for model in explicit_models(m)]
        compiler = MedianTableUFA(vertices, split, {tuple(range(split)): rows})
        table = compiler.components[0].table
        singletons, singleton_width = compiler.count(singletons=True)
        masks, mask_width = compiler.count()
        assert singletons == (m + 2) * 2 ** (m - 1)
        assert masks == (2 * m + 3) * 3 ** (m - 1)
        assert table.q == m + 1 and table.W == 2 * m + 1
        checked = 0
        if m <= 4:
            alphabets = [[1 << c for c in v.palette] for v in vertices[split:]]
            models = explicit_models(m)
            for word in product(*alphabets):
                expected = literal_accepts(vertices, split, models, word)
                assert compiler.paths(word) == int(expected)
                checked += 1
        result.append({"m": m, "vertices": len(vertices), "q": table.q, "W": table.W,
                       "DFA_fixed_record_width": 2 ** m,
                       "UFA_singleton_fixed_record_width": singleton_width[m + 2],
                       "UFA_mask_fixed_record_width": mask_width[m + 2],
                       "max_singleton_width": max(singleton_width),
                       "max_mask_width": max(mask_width),
                       "distinct_singleton_words": singletons,
                       "distinct_mask_words": masks,
                       "literal_singleton_path_checks": checked})
    return result


def sequential_component_audit():
    # B components have descending, disjoint height bands. Their query blocks
    # occur in reverse component order, after every B anchor. Thus each whole
    # query block finishes before the next component enters historical mode.
    sizes = (2, 3, 4)
    originals = [selector_family(m) for m in sizes]
    split = sum(s for _, s, _ in originals)
    n = sum(len(v) for v, _, _ in originals)
    vertex_maps, b_offset = [], 0
    for vertices, old_split, _ in originals:
        mapping = {i: b_offset + i for i in range(old_split)}
        vertex_maps.append(mapping)
        b_offset += old_split
    p_offset = split
    for ci in reversed(range(len(sizes))):
        vertices, old_split, _ = originals[ci]
        for i in range(old_split, len(vertices)):
            vertex_maps[ci][i] = p_offset
            p_offset += 1
    vertices, supplied = [None] * n, {}
    height_offset = 0
    for ci in reversed(range(len(sizes))):
        old_vertices, old_split, _ = originals[ci]
        mapping = vertex_maps[ci]
        for i, v in enumerate(old_vertices):
            vertices[mapping[i]] = Vertex(v.height + height_offset, mapping[v.reach], v.palette)
        long = [i for i in range(old_split) if old_vertices[i].reach >= old_split]
        supplied[tuple(mapping[i] for i in range(old_split))] = [
            tuple(model[i] for i in long) for model in explicit_models(sizes[ci])]
        height_offset += max(v.height for v in old_vertices) + 10
    compiler = MedianTableUFA(vertices, split, supplied)
    assert len(compiler.components) == 3
    singleton_count, widths = compiler.count(singletons=True)
    mask_count, mask_widths = compiler.count()
    expected_singleton, expected_masks = 1, 1
    for m in sizes:
        expected_singleton *= (m + 2) * 2 ** (m - 1)
        expected_masks *= (2 * m + 3) * 3 ** (m - 1)
    assert singleton_count == expected_singleton
    assert mask_count == expected_masks
    rng = Random(458910)
    for trial in range(96):
        word = [None] * (n - split)
        for ci, m in enumerate(sizes):
            old_vertices, old_split, _ = originals[ci]
            demand = rng.randrange(m + 1)
            for old_p in range(old_split, len(old_vertices)):
                layer = old_p - old_split
                if layer < m:
                    i = m - layer
                    color = 2 if i == demand or rng.randrange(2) else 1
                elif layer < m + 2:
                    color = layer - m + 1
                else:
                    i = 2 * m + 2 - layer
                    color = 2 if i == demand else 0
                word[vertex_maps[ci][old_p] - split] = 1 << color
        assert compiler.paths(word) == 1
    return {"selector_component_parameters": list(sizes), "vertices": n,
            "complete_component_table_product": 3 * 4 * 5,
            "maximum_component_q": 5, "maximum_component_W": 9,
            "distinct_singleton_words": singleton_count,
            "distinct_mask_words": mask_count,
            "maximum_singleton_width": max(widths),
            "maximum_mask_width": max(mask_widths),
            "explicit_feasible_words_with_one_accepting_path": 96,
            "transition_events": dict(compiler.events)}


def audit():
    return {"generic_least_witness_tables": generic_table_audit(),
            "median_composition": graph_audit(),
            "selector_DFA_UFA_separation": selector_audit(),
            "sequential_historical_components": sequential_component_audit(),
            "scope": "Exact distinct B-extension words and one accepting path per feasible word; P-P constraints separate; no B multiplicities"}


if __name__ == "__main__":
    result = audit()
    Path(__file__).with_name("prefix_table_ufa45_results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
