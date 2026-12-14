#!/usr/bin/env python3
"""Targeted single-component least-sector UFA with all-positive S markers.

Each sector is compiled without a full model table. This implements the 3^k
version; the manuscript proves the sharper projected-source marker bound and
the median splice across original components. Tests inspect accepting-path
counts explicitly, including overlapping sector languages.
"""

from __future__ import annotations

import json
from collections import Counter
from dataclasses import replace
from itertools import product
from pathlib import Path

from prefix_interval_chains45 import FixedTwoSat
from prefix_complementary45 import ComplementaryCompiler, as_instance, short_leaf_star
from prefix_closure45 import literal_accepts
from median_subset_obstruction45 import selector_family, explicit_models


class ConditionedUFA:
    def __init__(self, inst, coordinates):
        self.inst, self.S = inst, tuple(coordinates)
        self.k, self.sat = len(self.S), FixedTwoSat(inst)
        assert self.sat.feasible
        units, reference = [], []
        for v in range(inst.nb):
            literal = 2 * v
            if not self.sat.consistent(self.sat.closure(units + [literal])):
                literal ^= 1
            units.append(literal)
            reference.append(literal & 1)
        self.reference = tuple(reference)
        assert all(inst.reaches[v] >= inst.nb and len(inst.lists[v]) == 2
                   and not self.sat.base_forced & (3 << (2 * v)) for v in self.S)
        self.target_literals = [2 * v + (reference[v] ^ 1) for v in self.S]
        self.sectors = {}
        for sector in range(1 << self.k):
            lists = list(inst.lists)
            for j, v in enumerate(self.S):
                bit = reference[v] ^ ((sector >> j) & 1)
                lists[v] = (inst.lists[v][bit],)
            compiler = ComplementaryCompiler(replace(inst, lists=tuple(lists)))
            if not compiler.sat.feasible:
                continue
            assert compiler.eligible, ("Conditioning hypothesis fails", sector)
            assert len(compiler.components) == 1, "This targeted implementation uses one component"
            self.sectors[sector] = compiler
        self.mark = []
        for p in range(inst.nb, inst.n):
            row = []
            for mask in range(8):
                hit = 0
                for v in range(inst.nb):
                    if len(inst.lists[v]) != 2 or not inst.edge(v, p):
                        continue
                    reference_color = inst.lists[v][reference[v]]
                    if mask >> reference_color & 1:
                        positive = 2 * v + (reference[v] ^ 1)
                        closure = self.sat.reach[positive]
                        for j, target in enumerate(self.target_literals):
                            if closure >> target & 1:
                                hit |= 1 << j
                row.append(hit)
            self.mark.append(tuple(row))
        self.initial = tuple((sector, compiler.start, 0)
                             for sector, compiler in self.sectors.items())

    def step(self, layer, state, mask):
        sector, inner, seen = state
        selected = tuple(c for c in range(3) if mask >> c & 1)
        dest = self.sectors[sector].step(layer, inner, selected)
        if dest is None:
            return None
        return sector, dest, seen | (self.mark[layer][mask] & sector)

    def paths(self, masks, canonical=True):
        states = self.initial
        for layer, mask in enumerate(masks):
            states = tuple(dest for state in states
                           if (dest := self.step(layer, state, mask)) is not None)
        return sum(not canonical or seen == sector for sector, _, seen in states)

    def count(self, singletons=False, canonical=True):
        states = Counter({state: 1 for state in self.initial})
        widths = [len(states)]
        for layer in range(self.inst.m):
            nxt = Counter()
            for state, count in states.items():
                for mask in ((1, 2, 4) if singletons else range(1, 8)):
                    if (dest := self.step(layer, state, mask)) is not None:
                        nxt[dest] += count
            states = nxt
            widths.append(len(states))
        return sum(count for (sector, _, seen), count in states.items()
                   if not canonical or seen == sector), widths


def audit():
    selectors = []
    for m in (3, 4):
        vertices, split, names = selector_family(m)
        coordinates = [names.index(f"a{i}") for i in range(1, m - 1)]
        compiler = ConditionedUFA(as_instance(vertices, split), coordinates)
        assert not ComplementaryCompiler(as_instance(vertices, split)).eligible
        alphabets = [[mask for mask in range(1, 8)
                      if mask & ~sum(1 << c for c in v.palette) == 0]
                     for v in vertices[split:]]
        checked = overlaps = feasible = 0
        for word in product(*alphabets):
            expected = literal_accepts(vertices, split, explicit_models(m), word)
            assert compiler.paths(word) == int(expected)
            overlaps += compiler.paths(word, canonical=False) > 1
            checked += 1
            feasible += expected
        singletons, singleton_width = compiler.count(singletons=True)
        masks, mask_width = compiler.count()
        assert singletons == (m + 2) * 2 ** (m - 1)
        assert masks == (2 * m + 3) * 3 ** (m - 1) == feasible
        assert overlaps > 0
        selectors.append({"m": m, "k": len(coordinates),
                          "feasible_sectors": len(compiler.sectors),
                          "complete_mask_words_checked": checked,
                          "words_with_overlapping_sector_acceptance": overlaps,
                          "distinct_singleton_words": singletons,
                          "distinct_mask_words": masks,
                          "maximum_singleton_width": max(singleton_width),
                          "maximum_mask_width": max(mask_width)})
    stars = []
    for m in (2, 8, 32):
        vertices, split = short_leaf_star(m, m)
        compiler = ConditionedUFA(as_instance(vertices, split), (0,))
        singleton, widths = compiler.count(singletons=True)
        masks, mask_widths = compiler.count()
        naive_singleton, _ = compiler.count(singletons=True, canonical=False)
        assert singleton == 2 * 3 ** (m + 1) + 2 ** (m + 1)
        assert masks == 3 * 5 ** (m + 1) + 2 * 3 ** (m + 1)
        assert naive_singleton > singleton
        # A positive pin away from S reaches S, so direct-S-only markers
        # would miss a required witness. The first neutral event is followed
        # by a leaf query banning its reference value.
        nonlocal_hits = sum(bool(compiler.mark[layer][mask])
                            and not vertices[0].reach >= split + layer
                            for layer in range(len(vertices) - split)
                            for mask in (1, 2, 4))
        assert nonlocal_hits > 0
        stars.append({"m": m, "vertices": len(vertices), "k": 1,
                      "full_boundary_models_q": 2 ** (m + 1) + 1,
                      "distinct_singleton_words": singleton,
                      "distinct_mask_words": masks,
                      "naive_sector_singleton_sum": naive_singleton,
                      "maximum_singleton_width": max(widths),
                      "maximum_mask_width": max(mask_widths),
                      "positive_implication_hits_after_S_expiry": nonlocal_hits})
    return {"selector_strict_extension": selectors,
            "exponential_boundary_conditioned_stars": stars,
            "implementation_scope": "single original B component; all-positive S markers; no full model tables",
            "theorem_scope": "median composition across components and sharper projected-source marker bound proved in manuscript"}


if __name__ == "__main__":
    result = audit()
    Path(__file__).with_name("prefix_conditioned45_results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
