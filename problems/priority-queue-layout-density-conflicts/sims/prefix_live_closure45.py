#!/usr/bin/env python3
"""Median projection with implication closures restricted to future pin sites.

This builds on prefix_closure45.py's literal 2-SAT and chain-cover routines.
It does not retain historical restrictions on variables that no future P atom
can pin.  New bans are checked BEFORE the current pin sites are forgotten.
The test oracle enumerates literal B colorings independently.
"""

from __future__ import annotations

import json
from itertools import product
from math import prod
from random import Random

from prefix_closure45 import (
    Vertex, MedianClosureCompiler, chain_cover, contradictory, edge,
    literal_accepts, literal_models,
)


class LiveMedianCompiler(MedianClosureCompiler):
    def __init__(self, vertices, split):
        super().__init__(vertices, split)
        self.live = []
        self.live_chains = []
        self._step_cache = {}
        for component in self.components:
            live = [0] * (self.m + 1)
            for layer in reversed(range(self.m)):
                p = split + layer
                live[layer] = live[layer + 1]
                for v in component.long:
                    if edge(vertices, v, p) and set(vertices[v].palette) & set(vertices[p].palette):
                        live[layer] |= 3 << (2 * component.local[v])
            chains = []
            for layer in range(self.m + 1):
                profiles = []
                for old in range(layer):
                    for color in vertices[split + old].palette:
                        signature = component.atom[old][color]
                        if not contradictory(signature, component.size):
                            profiles.append(signature & live[layer])
                chains.append(chain_cover(profiles))
            self.live.append(tuple(live))
            self.live_chains.append(tuple(chains))

    def decode_live(self, ci, layer, levels):
        chains = self.live_chains[ci][layer]
        assert len(levels) == len(chains)
        return sum_union(chain[level - 1] for chain, level in zip(chains, levels) if level)

    def encode_live(self, ci, layer, closure):
        chains = self.live_chains[ci][layer]
        levels = tuple(max((j for j, signature in enumerate(chain, 1)
                            if signature & ~closure == 0), default=0)
                       for chain in chains)
        assert self.decode_live(ci, layer, levels) == closure
        return levels

    def step(self, layer, state, mask):
        key = (layer, state, mask)
        if key in self._step_cache:
            return self._step_cache[key]
        result = self._step(layer, state, mask)
        self._step_cache[key] = result
        return result

    def _step(self, layer, state, mask):
        if not self.base_sat or mask == 0:
            return None
        p = self.split + layer
        if mask & ~sum(1 << c for c in self.vertices[p].palette):
            return None
        top, levels = state
        _, a, median, b = top
        old_critical = self.critical(layer, median)
        if old_critical is None:
            assert levels == ()
        updated = {}
        remaining_color = 3 - a - b
        for ci, component in enumerate(self.components):
            if not component.long or component.last < p:
                continue
            if component.hi < median:
                if mask >> remaining_color & 1 and any(
                        edge(self.vertices, v, p) for v in component.long):
                    return None
                continue
            live = self.live[ci][layer]
            if component.lo >= median:
                closure = component.canonical[a][layer] & live
            else:
                assert ci == old_critical
                closure = self.decode_live(ci, layer, levels)
            for color in range(3):
                if mask >> color & 1:
                    closure |= component.atom[layer][color] & live
            # Every new unit originates in the CURRENT future-pin set.  A
            # contradiction elsewhere implies one between such originating
            # units, so this projected complement test is complete.
            if contradictory(closure, component.size):
                return None
            updated[ci] = closure & self.live[ci][layer + 1]
        new_top = self.update_top(top, self.vertices[p].height, mask)
        assert new_top[2] >= median
        next_critical = self.critical(layer + 1, new_top[2])
        new_levels = () if next_critical is None else self.encode_live(
            next_critical, layer + 1, updated[next_critical])
        return new_top, new_levels

    def local_parameters(self):
        width = max((len(chains) for row in self.live_chains for chains in row), default=0)
        size = max((prod(len(chain) + 1 for chain in chains)
                    for row in self.live_chains for chains in row), default=1)
        return width, size


def sum_union(items):
    answer = 0
    for item in items:
        answer |= item
    return answer


def expired_star_family(m, two_list_queries=False):
    """One critical B star, raw chain width 2m+2, future chain width <=1.

    At a fixed final cut there are 2^m raw histories with the same global
    records, all having the same future language.  The optional restriction
    makes EVERY vertex's original list have size at most two.
    """
    assert m >= 1
    split = m + 2
    n = 2 * m + 6
    vertices = [Vertex(0, split, (0, 2)),
                Vertex(4 * m + 20, n - 1, (0, 1))]
    vertices += [Vertex(4 * i, split + i, (0, 1)) for i in range(m, 0, -1)]
    vertices.append(Vertex(1, split, (0,) if two_list_queries else (0, 1, 2)))
    for i in range(1, m + 1):
        vertices.append(Vertex(4 * i + 1, split + i,
                               (0, 1) if two_list_queries else (0, 1, 2)))
    vertices.append(Vertex(4 * m + 2, split + m + 1, (0,)))
    vertices.append(Vertex(4 * m + 3, split + m + 2, (1,)))
    vertices.append(Vertex(4 * m + 21, split + m + 3,
                           (0, 1) if two_list_queries else (0, 1, 2)))
    assert len(vertices) == n
    return vertices, split


def one_way_fixture():
    # The B implication SCCs are singleton variable classes. Neither spans
    # the median 3, yet the one-way implication u=1 => v=2 carries history.
    vertices = [Vertex(1, 2, (0, 1)), Vertex(5, 5, (1, 2)),
                Vertex(2, 2), Vertex(3, 3), Vertex(4, 4), Vertex(6, 5)]
    compiler = LiveMedianCompiler(vertices, 2)

    def state(word):
        result = compiler.initial
        for layer, color in enumerate(word):
            result = compiler.step(layer, result, 1 << color)
            assert result is not None
        return result

    a, b = state((0, 0, 2)), state((2, 0, 2))
    assert a[0] == b[0] == (4, 2, 3, 0)
    assert a[1] != b[1]
    assert compiler.step(3, a, 1 << 2) is None
    assert compiler.step(3, b, 1 << 2) is not None
    return {"B_lists": [[0, 1], [1, 2]], "B_heights": [1, 5],
            "B_expiries": [2, 5], "P_heights": [2, 3, 4, 6],
            "prefixes": [[0, 0, 2], [2, 0, 2]],
            "global_top_two": [4, 2, 3, 0], "suffix_color": 2,
            "accepted": [False, True], "median_spanning_SCC_classes": 0}


def audit(seed=4540402, cases=180):
    rng = Random(seed)
    words = satisfiable = 0
    palettes = [(0,), (1,), (2,), (0, 1), (0, 2), (1, 2)]
    for case in range(cases):
        split, p_count = rng.randrange(1, 9), rng.randrange(1, 5)
        n = split + p_count
        heights = rng.sample(range(3 * n), n) if case % 3 else [rng.randrange(n) for _ in range(n)]
        vertices = [Vertex(heights[i], rng.randrange(i, n),
                           rng.choice(palettes) if i < split else (0, 1, 2))
                    for i in range(n)]
        compiler = LiveMedianCompiler(vertices, split)
        models = literal_models(vertices, split)
        assert compiler.base_sat == bool(models)
        satisfiable += bool(models)
        expected = 0
        for masks in product(range(1, 8), repeat=p_count):
            wanted = literal_accepts(vertices, split, models, masks)
            actual = compiler.accepts(masks)
            assert actual == wanted, (case, vertices, split, masks, wanted)
            expected += wanted
            words += 1
        assert compiler.count()[0] == expected

    family = []
    for m in (1, 2, 3, 4, 8, 16, 24):
        vertices, split = expired_star_family(m)
        compiler = LiveMedianCompiler(vertices, split)
        assert len(compiler.components) == 1
        component = compiler.components[0]
        assert len(component.chains) == 2 * m + 2
        assert compiler.local_parameters() == (1, 2)
        if m <= 4:
            assert len(literal_models(vertices, split)) == 2 ** (m + 1) + 1
        singleton_count, widths = compiler.count(singletons=True)
        mask_count, mask_widths = compiler.count()
        assert singleton_count == 2 * 3 ** (m + 1) + 2 ** (m + 1)
        assert mask_count == 3 * 5 ** (m + 1) + 2 * 3 ** (m + 1)

        # Directly exhibit all 2^m histories only for bounded m; the general
        # formula is proved in the accompanying note.
        raw_count = None
        if m <= 8:
            raw, states = set(), set()
            for colors in product((0, 1), repeat=m):
                word = (0,) + colors + (0, 1)
                closure, state = 0, compiler.initial
                for layer, color in enumerate(word):
                    closure |= component.atom[layer][color]
                    state = compiler.step(layer, state, 1 << color)
                    assert state is not None
                raw.add(closure)
                states.add(state)
            raw_count = len(raw)
            assert raw_count == 2 ** m
            assert len(states) == 1
            only = next(iter(states))
            assert only[0] == (4 * m + 3, 1, 4 * m + 2, 0)
            assert compiler.critical(m + 3, 4 * m + 2) == 0
            assert all(compiler.step(m + 3, only, 1 << c) is not None for c in range(3))

        restricted, rsplit = expired_star_family(m, two_list_queries=True)
        restricted_compiler = LiveMedianCompiler(restricted, rsplit)
        assert all(len(v.palette) <= 2 for v in restricted)
        assert restricted_compiler.local_parameters() == (0, 1)
        assert restricted_compiler.count(singletons=True)[0] == 2 ** (m + 1)
        family.append({"m": m, "vertices": len(vertices),
                       "B_boundary_models": 2 ** (m + 1) + 1,
                       "expiry_classes": m + 2, "raw_chain_width": 2 * m + 2,
                       "future_chain_width": 1, "future_chain_state_bound": 2,
                       "raw_histories_enumerated": raw_count,
                       "singleton_words": singleton_count, "nonempty_mask_words": mask_count,
                       "singleton_peak": max(widths), "mask_peak": max(mask_widths),
                       "all_two_list_future_chain_width": 0})
    return {"status": "PASS", "seed": seed, "random_instances": cases,
            "satisfiable_B_instances": satisfiable, "literal_nonempty_words": words,
            "one_way_SCC_fixture": one_way_fixture(), "expired_star_family": family,
            "scope": "Exact distinct projected-word counts; P--P edges checked separately. "
                     "The general theorem and unbounded-family formulas are analytic."}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2, sort_keys=True))
