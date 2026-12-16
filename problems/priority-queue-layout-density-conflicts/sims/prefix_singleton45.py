#!/usr/bin/env python3
"""Exact diagnostics for the three-color median-band prefix compiler.

The compiler accepts supplied, distinct long-boundary model tables.  The small
test harness constructs those tables by exhaustive coloring, independently
enumerates complete B colorings, and compares every tested singleton/nonempty-
mask word.  These finite diagnostics do not replace the analytic proof.

Run: python prefix_singleton45.py --output prefix_singleton45.json
Only Python's standard library is needed.  Empty letters are deliberately
excluded from the three-color theorem.  The four-color fixture illustrates
why an always harmless fourth color defeats the median argument.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass
from itertools import combinations, product
import json
from pathlib import Path
import random


COLORS = (0, 1, 2)


@dataclass(frozen=True)
class Instance:
    nb: int
    heights: tuple[int, ...]
    reaches: tuple[int, ...]
    lists: tuple[tuple[int, ...], ...]
    weights: tuple[tuple[int, ...], ...]
    name: str = ""

    @property
    def n(self):
        return len(self.heights)

    @property
    def m(self):
        return self.n - self.nb

    def edge(self, u, v):
        if u > v:
            u, v = v, u
        return u < v <= self.reaches[u] and self.heights[u] < self.heights[v]


@dataclass(frozen=True)
class State:
    # Each pair is (color, height), sorted by decreasing height then color.
    top: tuple[tuple[int, int], tuple[int, int]]
    historical_mask: int = 0


def top_update(top, height, selected):
    """Update without retaining the unknown third historical maximum."""
    answer = top
    for color in sorted(selected):
        values = {c: h for c, h in answer}
        values[color] = max(values.get(color, height), height)
        answer = tuple(sorted(values.items(), key=lambda ch: (-ch[1], ch[0]))[:2])
    return answer


def components_on_b(inst):
    unseen = set(range(inst.nb))
    result = []
    while unseen:
        root = min(unseen)
        unseen.remove(root)
        todo, component = [root], []
        while todo:
            u = todo.pop()
            component.append(u)
            adjacent = [v for v in unseen if inst.edge(u, v)]
            for v in adjacent:
                unseen.remove(v)
                todo.append(v)
        result.append(tuple(sorted(component)))
    return result


class ComponentTable:
    def __init__(self, inst, vertices):
        self.vertices = vertices
        self.long = tuple(v for v in vertices if inst.reaches[v] >= inst.nb)
        edges = [(i, j) for i, u in enumerate(vertices)
                 for j, v in enumerate(vertices) if i < j and inst.edge(u, v)]
        long_positions = tuple(vertices.index(v) for v in self.long)
        grouped = defaultdict(int)
        multiplicities = defaultdict(int)
        for assignment in product(*(inst.lists[v] for v in vertices)):
            if any(assignment[i] == assignment[j] for i, j in edges):
                continue
            boundary = tuple(assignment[i] for i in long_positions)
            weight = 1
            for v, color in zip(vertices, assignment):
                weight *= inst.weights[v][color]
            grouped[boundary] += weight
            multiplicities[boundary] += 1
        self.models = tuple(sorted(grouped))
        self.weights = tuple(grouped[x] for x in self.models)
        self.short_multiplicities = tuple(multiplicities[x] for x in self.models)
        self.q = len(self.models)
        self.full = (1 << self.q) - 1
        self.lo = min((inst.heights[v] for v in self.long), default=None)
        self.hi = max((inst.heights[v] for v in self.long), default=None)
        self.last = max((inst.reaches[v] for v in self.long), default=-1)
        # Literal per-color restrictions, not a reconstruction from maxima.
        self.allow = []
        for p in range(inst.nb, inst.n):
            neighbors = [i for i, b in enumerate(self.long) if inst.edge(b, p)]
            self.allow.append(tuple(
                sum(1 << j for j, model in enumerate(self.models)
                    if all(model[i] != color for i in neighbors))
                for color in COLORS))
        # The canonical history assumes every previous letter is this color.
        self.canonical = [(self.full,) * 3]
        for row in self.allow:
            previous = self.canonical[-1]
            self.canonical.append(tuple(previous[c] & row[c] for c in COLORS))
        self.sum_cache = {0: 0}

    def weight_sum(self, mask):
        if mask not in self.sum_cache:
            left, value = mask, 0
            while left:
                bit = left & -left
                value += self.weights[bit.bit_length() - 1]
                left -= bit
            self.sum_cache[mask] = value
        return self.sum_cache[mask]

    def mode(self, mu):
        if self.lo >= mu:
            return "canonical"
        if self.hi < mu:
            return "forced"
        return "historical"


class MedianCompiler:
    """Deterministic projected-language compiler with exact scalar factors."""

    def __init__(self, inst):
        assert inst.m >= 1
        assert all(0 <= c < 3 for ls in inst.lists for c in ls)
        self.inst = inst
        self.tables = [ComponentTable(inst, vs) for vs in components_on_b(inst)]
        self.sentinel = min(inst.heights) - 1
        self.start = State(((0, self.sentinel), (1, self.sentinel)), 0)
        self.initial_factor = 1
        self.feasible = all(t.q for t in self.tables)
        for t in self.tables:
            if not t.long:
                self.initial_factor *= t.weight_sum(t.full)
        self.cache = {}
        self.max_q = max((t.q for t in self.tables), default=0)
        # Audit the geometric band premise on every generated instance.
        bands = [t for t in self.tables if t.long]
        for t, u in combinations(bands, 2):
            assert t.hi <= u.lo or u.hi <= t.lo

    def step(self, layer, state, selected):
        selected = tuple(sorted(selected))
        key = (layer, state, selected)
        if key in self.cache:
            return self.cache[key]
        result = self._step(layer, state, selected)
        self.cache[key] = result
        return result

    def _step(self, layer, state, selected):
        inst = self.inst
        p = inst.nb + layer
        if not selected or any(c not in inst.lists[p] for c in selected):
            return None
        top = state.top
        mu = top[1][1]
        highest_color = top[0][0]
        forced_color = next(c for c in COLORS if c not in (top[0][0], top[1][0]))
        new_top = top_update(top, inst.heights[p], selected)
        new_mu = new_top[1][1]
        assert new_mu >= mu
        factor, new_historical_mask = 1, 0
        for t in self.tables:
            if t.last < p:
                continue
            mode = t.mode(mu)
            if mode == "forced":
                if forced_color in selected and any(inst.edge(b, p) for b in t.long):
                    return None
                continue
            mask = (t.canonical[layer][highest_color]
                    if mode == "canonical" else state.historical_mask)
            assert mask
            for color in selected:
                mask &= t.allow[layer][color]
            if not mask:
                return None
            still_active = t.last >= p + 1
            new_mode = t.mode(new_mu) if still_active else "inactive"
            if new_mode in ("forced", "inactive"):
                factor *= t.weight_sum(mask)
            elif new_mode == "historical":
                assert not new_historical_mask, "two historical components"
                new_historical_mask = mask
            else:
                assert mode == "canonical", "median moved backwards"
                # This is the essential singleton/nonempty-letter recovery.
                assert mask == t.canonical[layer + 1][new_top[0][0]]
        return State(new_top, new_historical_mask), factor

    def run(self, word, check_invariants=False):
        if not self.feasible:
            return False, 0, 0
        state, factor = self.start, self.initial_factor
        actual = [t.full for t in self.tables]
        checks = 0
        for layer, letter in enumerate(word):
            transition = self.step(layer, state, letter)
            for i, t in enumerate(self.tables):
                for c in letter:
                    actual[i] &= t.allow[layer][c]
            if transition is None:
                assert any(mask == 0 for mask in actual)
                return False, 0, checks
            state, scalar = transition
            factor *= scalar
            if check_invariants:
                self.check_state(layer + 1, state, factor, actual)
                checks += 1
        assert not state.historical_mask
        return True, factor, checks

    def check_state(self, prefix_length, state, charged, actual):
        p = self.inst.nb + prefix_length
        mu = state.top[1][1]
        dominant = state.top[0][0]
        third = next(c for c in COLORS if c not in (state.top[0][0], state.top[1][0]))
        outstanding, literal_total, middle_count = 1, 1, 0
        for t, mask in zip(self.tables, actual):
            assert mask
            literal_total *= t.weight_sum(mask)
            if t.last < p:
                continue
            mode = t.mode(mu)
            if mode == "forced":
                active_positions = [i for i, b in enumerate(t.long)
                                    if self.inst.reaches[b] >= p]
                assert all(all(model[i] == third for i in active_positions)
                           for j, model in enumerate(t.models) if mask & (1 << j))
            else:
                outstanding *= t.weight_sum(mask)
                if mode == "canonical":
                    assert mask == t.canonical[prefix_length][dominant]
                else:
                    middle_count += 1
                    assert mask == state.historical_mask
        assert middle_count <= 1
        assert bool(middle_count) == bool(state.historical_mask)
        assert charged * outstanding == literal_total


def literal_models(inst):
    """Separate full-B enumerator, not the component model table builder."""
    assignments, weights = [], []
    for assignment in product(*(inst.lists[v] for v in range(inst.nb))):
        valid = True
        for v in range(inst.nb):
            for u in range(v):
                if inst.edge(u, v) and assignment[u] == assignment[v]:
                    valid = False
                    break
            if not valid:
                break
        if valid:
            weight = 1
            for v, c in enumerate(assignment):
                weight *= inst.weights[v][c]
            assignments.append(assignment)
            weights.append(weight)
    color_count = max((c for ls in inst.lists for c in ls), default=2) + 1
    allow = []
    for p in range(inst.nb, inst.n):
        row = []
        for c in range(color_count):
            mask = 0
            for index, assignment in enumerate(assignments):
                if not any(inst.edge(b, p) and assignment[b] == c for b in range(inst.nb)):
                    mask |= 1 << index
            row.append(mask)
        allow.append(tuple(row))
    return assignments, weights, tuple(allow)


def mask_weight(mask, weights):
    value = 0
    while mask:
        bit = mask & -mask
        value += weights[bit.bit_length() - 1]
        mask -= bit
    return value


def letters(allowed, nonempty_masks):
    if not nonempty_masks:
        return tuple((c,) for c in allowed)
    return tuple(s for size in range(1, len(allowed) + 1)
                 for s in combinations(allowed, size))


def check_instance(inst, nonempty_masks=False):
    engine = MedianCompiler(inst)
    assignments, weights, allow = literal_models(inst)
    alphabets = tuple(letters(inst.lists[p], nonempty_masks)
                      for p in range(inst.nb, inst.n))
    totals = {"words": 0, "accepted": 0, "weighted_total": 0,
              "prefix_invariants": 0, "zero_weight_accepted": 0}
    for word in product(*alphabets):
        mask = (1 << len(assignments)) - 1
        for layer, selected in enumerate(word):
            for c in selected:
                mask &= allow[layer][c]
        literal_weight = mask_weight(mask, weights)
        accepted, compiler_weight, checked = engine.run(word, check_invariants=True)
        assert accepted == bool(mask), (inst.name, word, accepted, bool(mask))
        assert compiler_weight == literal_weight, (inst.name, word, compiler_weight, literal_weight)
        totals["words"] += 1
        totals["accepted"] += accepted
        totals["weighted_total"] += literal_weight
        totals["prefix_invariants"] += checked
        totals["zero_weight_accepted"] += accepted and literal_weight == 0
    # Independent unknown-word layer DP: one count per accepted projected word,
    # and the distinct scalar-weighted count of all its B extensions.
    states = {engine.start: (1, engine.initial_factor)} if engine.feasible else {}
    peak_width = len(states)
    for layer, alphabet in enumerate(alphabets):
        new = defaultdict(lambda: [0, 0])
        for state, (count, weight) in states.items():
            for selected in alphabet:
                transition = engine.step(layer, state, selected)
                if transition is None:
                    continue
                target, scalar = transition
                new[target][0] += count
                new[target][1] += weight * scalar
        states = dict(new)
        peak_width = max(peak_width, len(states))
    assert sum(v[0] for v in states.values()) == totals["accepted"]
    assert sum(v[1] for v in states.values()) == totals["weighted_total"]
    return {**totals, "name": inst.name, "max_boundary_models": engine.max_q,
            "components": len(engine.tables), "peak_reachable_width": peak_width,
            "letter_mode": "nonempty masks" if nonempty_masks else "singletons",
            "contains_height_tie": len(set(inst.heights)) < inst.n,
            "has_zero_input_weight": any(0 in w for w in inst.weights[:inst.nb]),
            "mixed_component": any(len({inst.lists[v] for v in t.vertices}) > 1
                                    for t in engine.tables)}


def random_instance(rng, index, nonempty_masks=False):
    nb = rng.randrange(1, 9)
    m = rng.randrange(1, 5 if nonempty_masks else 7)
    n = nb + m
    heights = tuple(rng.randrange(0, n + 2) for _ in range(n))
    reaches = tuple(rng.randrange(i, n) for i in range(nb)) + tuple(range(nb, n))
    lists = []
    weights = []
    for i in range(n):
        size = rng.choices((1, 2), (1, 6))[0] if i < nb else rng.choices((1, 2, 3), (1, 2, 5))[0]
        lists.append(tuple(sorted(rng.sample(COLORS, size))))
        weights.append(tuple(rng.randrange(4) for _ in COLORS))
    return Instance(nb, heights, reaches, tuple(lists), tuple(weights),
                    ("mask" if nonempty_masks else "singleton") + f"-{index:04d}")


def history_fixture(tie=False, zero=False):
    # B: s,v,u. P: P1,P2,P3,Q. s is short; u expires at P1.
    heights = (1, 6, 2, 3, 4, 6 if tie else 5, 7)
    weights = ((0, 2, 3), (0 if zero else 2, 3, 0), (0, 2, 1)) + ((1, 1, 1),) * 4
    return Instance(3, heights, (2, 6, 3, 3, 4, 5, 6),
                    ((1, 2), (0, 1), (1, 2)) + ((0, 1, 2),) * 4,
                    weights, f"one-history-tie{int(tie)}-zero{int(zero)}")


def star_fixture(leaves=8):
    nb, m = leaves + 1, 6
    heights = (0,) + tuple(range(leaves + 2, 2, -1)) + (4, 9, 6, 11, 5, 12)
    reaches = (leaves,) + tuple(nb + (3 * i + 1) % m for i in range(leaves)) + tuple(range(nb, nb + m))
    lists = ((2,),) + ((0, 1),) * leaves + ((0, 1, 2),) * m
    weights = ((0, 0, 2),) + tuple((i % 3, (i + 1) % 4, 0) for i in range(leaves)) + ((1, 1, 1),) * m
    return Instance(nb, heights, reaches, lists, weights, "exponential-boundary-star")


def four_color_family(m):
    nb, n = 2 * m, 4 * m
    heights, reaches, lists = [], [], []
    for i in range(m, 0, -1):
        heights.extend((4 * i, 4 * i + 2))
        reaches.extend((nb + i - 1, nb + m + i - 1))
        lists.extend(((0, 1), (1, 2)))
    heights.extend(4 * i + 1 for i in range(1, m + 1))
    heights.extend(4 * i + 3 for i in range(1, m + 1))
    reaches.extend(range(nb, n))
    lists.extend(((0, 3),) * m + ((2, 3),) * m)
    return Instance(nb, tuple(heights), tuple(reaches), tuple(lists), ((1, 1, 1, 1),) * n,
                    f"four-color-disjointness-{m}")


def check_four_color(m):
    inst = four_color_family(m)
    assignments, weights, allow = literal_models(inst)
    full = (1 << len(assignments)) - 1
    accepted_count = weighted_total = queries = 0
    all_bits = (1 << m) - 1
    for a in range(1 << m):
        for d in range(1 << m):
            mask = full
            for i in range(m):
                mask &= allow[i][0 if a & (1 << i) else 3]
                mask &= allow[m + i][2 if d & (1 << i) else 3]
            expected = not (a & d)
            assert bool(mask) == expected
            exact = mask_weight(mask, weights)
            expected_weight = 3 ** (m - a.bit_count() - d.bit_count()) if expected else 0
            assert exact == expected_weight
            queries += 1
            accepted_count += bool(mask)
            weighted_total += exact
    fooling_pairs = 0
    for a, other in combinations(range(1 << m), 2):
        assert (a & (all_bits ^ other)) or (other & (all_bits ^ a))
        fooling_pairs += 1
    assert accepted_count == 3 ** m
    assert weighted_total == 5 ** m
    return {"m": m, "vertices": 4 * m, "queries": queries,
            "accepted_restricted_words": accepted_count, "weighted_B_extensions": weighted_total,
            "fooling_set_size": 2 ** m, "distinct_fooling_pairs_checked": fooling_pairs}


def aggregate(records):
    additive = ("words", "accepted", "weighted_total", "prefix_invariants", "zero_weight_accepted")
    result = {key: sum(r[key] for r in records) for key in additive}
    result.update(instances=len(records),
                  instances_with_height_ties=sum(r["contains_height_tie"] for r in records),
                  instances_with_zero_weights=sum(r["has_zero_input_weight"] for r in records),
                  instances_with_mixed_components=sum(r["mixed_component"] for r in records),
                  maximum_boundary_table=max((r["max_boundary_models"] for r in records), default=0),
                  maximum_reachable_width=max((r["peak_reachable_width"] for r in records), default=0))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=450012)
    parser.add_argument("--singleton-cases", type=int, default=240)
    parser.add_argument("--mask-cases", type=int, default=100)
    parser.add_argument("--output", type=Path, default=Path("prefix_singleton45.json"))
    args = parser.parse_args()
    rng = random.Random(args.seed)
    singleton = [check_instance(random_instance(rng, i)) for i in range(args.singleton_cases)]
    masks = [check_instance(random_instance(rng, i, True), True) for i in range(args.mask_cases)]
    fixtures = [check_instance(history_fixture(tie, zero), masks_mode)
                for tie in (False, True) for zero in (False, True) for masks_mode in (False, True)]
    fixtures.append(check_instance(star_fixture()))
    fixtures.append(check_instance(Instance(3, (1, 2, 3, 0), (3, 3, 3, 3),
                                          ((0, 1),) * 3 + ((0, 1, 2),),
                                          ((1, 1, 1),) * 4, "uncolorable-B-triangle")))
    # Explicit same-maxima prefixes with different residual suffix languages.
    inst = history_fixture()
    engine = MedianCompiler(inst)
    words = (((0,), (0,), (1,), (0,)), ((1,), (0,), (1,), (0,)))
    values = [engine.run(word)[:2] for word in words]
    assert values[0][0] and not values[1][0]
    histories = []
    for word in words:
        state, factor = engine.start, engine.initial_factor
        for layer, letter in enumerate(word[:3]):
            state, scalar = engine.step(layer, state, letter)
            factor *= scalar
        histories.append({"top": state.top, "historical_mask": state.historical_mask})
    assert histories[0]["top"] == histories[1]["top"]
    assert histories[0]["historical_mask"] != histories[1]["historical_mask"]
    four = [check_four_color(m) for m in range(1, 7)]
    output = {
        "status": "PASS", "seed": args.seed,
        "scope": "finite exact diagnostics; analytic geometry/automaton/lower-bound proofs are separate",
        "compiler": "three colors; nonempty masks; median-band deterministic state; exact scalar B multiplicity",
        "singleton_random": aggregate(singleton), "nonempty_mask_random": aggregate(masks),
        "structured_fixtures": fixtures,
        "same_maxima_counterexample": {"prefix_states": histories, "suffix_color": 0,
                                        "accepted": [x[0] for x in values]},
        "four_color_singleton_obstruction": four,
        "four_color_query_total": sum(x["queries"] for x in four),
        "all_exact_word_checks": sum(x["words"] for x in singleton + masks + fixtures)
                                 + sum(x["queries"] for x in four),
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({"status": output["status"], "output": str(args.output),
                      "singleton": output["singleton_random"],
                      "nonempty_masks": output["nonempty_mask_random"],
                      "all_exact_word_checks": output["all_exact_word_checks"]}, sort_keys=True))


if __name__ == "__main__":
    main()
