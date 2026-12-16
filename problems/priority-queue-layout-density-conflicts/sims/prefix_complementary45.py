#!/usr/bin/env python3
"""Polynomial two-representative compiler for complementary long boundaries.

Recognition uses two copies of the literal 2-SAT formula, with XOR only on
base-varying long coordinates. No model table is used by the compiler.
The test oracle independently enumerates complete B colorings on small inputs.
"""

from __future__ import annotations

import json
from collections import Counter
from itertools import product
from pathlib import Path
from random import Random

from prefix_singleton45 import Instance, top_update
from prefix_interval_chains45 import IntervalChainCompiler, State
from prefix_expiry45 import satisfiable_2sat
from prefix_closure45 import Vertex, literal_models, literal_accepts
from prefix_live_closure45 import expired_star_family
from median_subset_obstruction45 import selector_family, explicit_models


def as_instance(vertices, split, name=""):
    return Instance(split, tuple(v.height for v in vertices),
                    tuple(v.reach for v in vertices), tuple(v.palette for v in vertices),
                    tuple((1, 1, 1) for _ in vertices), name)


class ComplementaryCompiler(IntervalChainCompiler):
    def __init__(self, inst):
        super().__init__(inst)
        self.stats = Counter()
        self.long = tuple(v for c in self.components for v in c.long)
        self.varying = tuple(v for v in self.long
                             if not (self.sat.base_forced & (3 << (2 * v))))
        self.reference = None
        if not self.sat.feasible:
            self.eligible = True  # Constant rejecting language.
            return
        pairs, unary = [], []
        for copy in (0, 1):
            offset = copy * inst.nb
            for v in range(inst.nb):
                if len(inst.lists[v]) == 1:
                    unary.append((offset + v, 1))
                for w in range(v + 1, inst.nb):
                    if inst.edge(v, w):
                        for color in set(inst.lists[v]) & set(inst.lists[w]):
                            pairs.append((offset + v, inst.lists[v].index(color),
                                          offset + w, inst.lists[w].index(color)))
        for v in self.varying:
            pairs += [(v, 0, v + inst.nb, 0), (v, 1, v + inst.nb, 1)]
        self.eligible = satisfiable_2sat(2 * inst.nb, pairs, unary)
        if not self.eligible:
            return
        # Polynomial search-to-decision extraction of the first reference.
        chosen = []
        for v in range(inst.nb):
            if satisfiable_2sat(2 * inst.nb, pairs, unary + [(v, 1)]):
                chosen.append(0)
                unary.append((v, 1))
            else:
                chosen.append(1)
                unary.append((v, 0))
        self.reference = tuple(chosen)
        assert satisfiable_2sat(2 * inst.nb, pairs, unary)

    def sign_literal(self, v, polarity):
        return 2 * v + (self.reference[v] ^ polarity)

    def units(self, layer, state):
        inst = self.inst
        anchor, mu = inst.nb + layer, state.top[1][1]
        dominant = state.top[0][0]
        third = 3 - dominant - state.top[1][0]
        middle = self.historical(layer, state.top)
        assert len(state.representatives) == (0 if middle is None else 2)
        answer = []
        for ci, component in enumerate(self.components):
            if component.last < anchor:
                continue
            mode = component.mode(mu)
            for v in component.long:
                if mode == "canonical" or (mode == "historical" and inst.heights[v] >= mu):
                    if self.prior_touch[layer][v] and dominant in inst.lists[v]:
                        answer.append(self.sat.literal(v, dominant) ^ 1)
                elif inst.reaches[v] >= anchor:
                    assert third in inst.lists[v]
                    answer.append(self.sat.literal(v, third))
            if ci == middle:
                for polarity, v in enumerate(state.representatives):
                    if v >= 0:
                        assert v in self.varying and inst.heights[v] < mu
                        answer.append(self.sign_literal(v, polarity))
        return tuple(answer)

    def step(self, layer, state, selected):
        assert self.eligible
        if not self.sat.feasible:
            return None
        key = layer, state, tuple(selected)
        if key in self.cache:
            return self.cache[key]
        inst, anchor = self.inst, self.inst.nb + layer
        if not selected or any(c not in inst.lists[anchor] for c in selected):
            return None
        units = list(self.units(layer, state))
        for v in range(inst.nb):
            if inst.edge(v, anchor):
                for color in selected:
                    if color in inst.lists[v]:
                        units.append(self.sat.literal(v, color) ^ 1)
        closure = self.sat.closure(units)
        if not self.sat.consistent(closure):
            self.cache[key] = None
            return None
        new_top = top_update(state.top, inst.heights[anchor], selected)
        mu = new_top[1][1]
        middle = self.historical(layer + 1, new_top)
        representatives = []
        if middle is not None:
            component = self.components[middle]
            varying = [v for v in component.long if v in self.varying]
            high_mask = sum(3 << (2 * v) for v in varying if inst.heights[v] >= mu)
            for polarity in (0, 1):
                sign_mask = sum(1 << self.sign_literal(v, polarity)
                                for v in varying if inst.heights[v] >= mu)
                best, best_profile = -1, 0
                for v in varying:
                    if inst.heights[v] >= mu:
                        continue
                    literal = self.sign_literal(v, polarity)
                    if not closure >> literal & 1:
                        continue
                    profile = self.sat.reach[literal] & high_mask
                    assert profile & ~sign_mask == 0
                    assert profile & ~best_profile == 0 or best_profile & ~profile == 0
                    if profile and (best_profile & ~profile == 0) and (
                            profile != best_profile or best == -1 or v < best):
                        best, best_profile = v, profile
                representatives.append(best)
            self.stats["historical_compressions"] += 1
            self.stats["two_nonempty_representatives"] += all(v >= 0 for v in representatives)
            self.stats["nonempty_representatives"] += sum(v >= 0 for v in representatives)
        result = State(new_top, tuple(representatives))
        assert all(closure >> literal & 1 for literal in self.units(layer + 1, result))
        self.cache[key] = result
        return result

    def accepts(self, masks):
        if not self.sat.feasible:
            return False
        state = self.start
        for layer, mask in enumerate(masks):
            state = self.step(layer, state, tuple(c for c in range(3) if mask >> c & 1))
            if state is None:
                return False
        return True

    def count(self, singletons=False):
        states = Counter({self.start: 1}) if self.sat.feasible else Counter()
        widths = [len(states)]
        for layer in range(self.inst.m):
            nxt = Counter()
            for state, count in states.items():
                for mask in ((1, 2, 4) if singletons else range(1, 8)):
                    selected = tuple(c for c in range(3) if mask >> c & 1)
                    dest = self.step(layer, state, selected)
                    if dest is not None:
                        nxt[dest] += count
            states = nxt
            widths.append(len(states))
        return sum(states.values()), widths


def short_leaf_star(m, s):
    old, split = expired_star_family(m)
    mapping = {i: i if i < 2 else i + s for i in range(len(old))}
    vertices = [None] * (len(old) + s)
    scale = s + 1
    for i, v in enumerate(old):
        vertices[mapping[i]] = Vertex(v.height * scale, mapping[v.reach], v.palette)
    for j in range(s):
        anchor = 2 + j
        vertices[anchor] = Vertex(old[1].height * scale - j - 1, anchor, (0, 1))
    return vertices, split + s


def audit(seed=45744026, attempts=150):
    rng, words, eligible, hidden = Random(seed), 0, 0, 0
    stats = Counter()
    for case in range(attempts):
        split, p_count = rng.randrange(3, 9), rng.randrange(2, 4)
        n = split + p_count
        heights = rng.sample(range(3 * n), n)
        palettes = ((0,), (1,), (2,), (0, 1), (0, 2), (1, 2))
        vertices = [Vertex(heights[i], rng.randrange(i, n),
                           rng.choice(palettes) if i < split else (0, 1, 2))
                    for i in range(n)]
        compiler = ComplementaryCompiler(as_instance(vertices, split))
        if not compiler.eligible or not compiler.sat.feasible:
            continue
        models = literal_models(vertices, split)
        long = compiler.long
        boundary = {tuple(model[v] for v in long) for model in models}
        hidden += len(models) > len(boundary)
        eligible += 1
        # Independently check the two-copy recognition result on actual rows.
        varying_positions = [j for j, v in enumerate(long) if v in compiler.varying]
        assert any(all(a[j] != b[j] for j in varying_positions)
                   for a in boundary for b in boundary)
        expected = 0
        for masks in product(range(1, 8), repeat=p_count):
            wanted = literal_accepts(vertices, split, models, masks)
            assert compiler.accepts(masks) == wanted, (case, vertices, masks)
            expected += wanted
            words += 1
        assert compiler.count()[0] == expected
        stats.update(compiler.stats)
    # The m=2 selector has complementary boundary states e1 and e2. Its
    # all-exclusion prefix simultaneously needs both polarity representatives.
    # For m>=3 no two of 0,e1,...,em are complementary.
    selector_checks = []
    for m in (1, 2, 3, 4):
        vertices, split, _ = selector_family(m)
        compiler = ComplementaryCompiler(as_instance(vertices, split))
        assert compiler.eligible == (m <= 2)
        checked = 0
        if compiler.eligible:
            masks_at = [[mask for mask in range(1, 8)
                         if mask & ~sum(1 << c for c in v.palette) == 0]
                        for v in vertices[split:]]
            for masks in product(*masks_at):
                expected = literal_accepts(vertices, split, explicit_models(m), masks)
                assert compiler.accepts(masks) == expected
                checked += 1
            if m == 2:
                assert compiler.stats["two_nonempty_representatives"] > 0
        selector_checks.append({"m": m, "eligible": compiler.eligible,
                                "complete_mask_words_checked": checked,
                                "transition_stats": dict(compiler.stats)})
    # Keep only signal 1 long in the m=3 selector. Its two boundary values
    # are complementary, but its four full B states have NO complementary
    # pair, even though every B coordinate varies. Independent short copies
    # are therefore necessary in recognition.
    hidden_vertices, hidden_split, hidden_names = selector_family(3)
    for i in (2, 3):
        for stem in ("a", "b"):
            at = hidden_names.index(f"{stem}{i}")
            v = hidden_vertices[at]
            hidden_vertices[at] = Vertex(v.height, hidden_split - 1, v.palette)
    hidden_compiler = ComplementaryCompiler(as_instance(hidden_vertices, hidden_split))
    assert hidden_compiler.eligible
    hidden_models = literal_models(hidden_vertices, hidden_split)
    assert len(hidden_models) == 4
    assert all(len({row[v] for row in hidden_models}) == 2 for v in range(hidden_split))
    assert not any(all(a[v] != b[v] for v in range(hidden_split))
                   for a in hidden_models for b in hidden_models)
    hidden_alphabets = [[mask for mask in range(1, 8)
                        if mask & ~sum(1 << c for c in v.palette) == 0]
                       for v in hidden_vertices[hidden_split:]]
    for masks in product(*hidden_alphabets):
        assert hidden_compiler.accepts(masks) == literal_accepts(
            hidden_vertices, hidden_split, hidden_models, masks)
    assert hidden_compiler.count(singletons=True)[0] == 48
    assert hidden_compiler.count()[0] == 405
    hidden_fixture = {"full_B_models": 4, "boundary_models": 2,
                      "every_B_coordinate_varies": True,
                      "full_complementary_pair_exists": False,
                      "boundary_complementary_pair_exists": True,
                      "complete_mask_words_checked": 729,
                      "distinct_singleton_words": 48, "distinct_mask_words": 405}
    family = []
    for m in (1, 2, 4, 8, 16, 32):
        vertices, split = short_leaf_star(m, m)
        compiler = ComplementaryCompiler(as_instance(vertices, split))
        assert compiler.eligible and compiler.sat.feasible
        singleton, widths = compiler.count(singletons=True)
        masks, mask_widths = compiler.count()
        assert singleton == 2 * 3 ** (m + 1) + 2 ** (m + 1)
        assert masks == 3 * 5 ** (m + 1) + 2 * 3 ** (m + 1)
        family.append({"m": m, "short_leaves": m, "vertices": len(vertices),
                       "boundary_models_q": 2 ** (m + 1) + 1,
                       "long_expiry_classes": m + 2,
                       "distinct_singleton_words": singleton,
                       "distinct_mask_words": masks,
                       "maximum_singleton_width": max(widths),
                       "maximum_mask_width": max(mask_widths),
                       "transition_stats": dict(compiler.stats)})
    return {"seed": seed, "represented_instances_considered": attempts,
            "satisfiable_complementary_boundary_instances": eligible,
            "instances_with_hidden_short_multiplicity": hidden,
            "complete_nonempty_words_checked": words,
            "transition_stats": dict(stats), "two_representative_selector_fixture": selector_checks,
            "boundary_only_complement_fixture": hidden_fixture,
            "unbounded_short_star_family": family,
            "scope": "Exact distinct B-extension words; P-P constraints separate; no B multiplicity"}


if __name__ == "__main__":
    result = audit()
    Path(__file__).with_name("prefix_complementary45_results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
