#!/usr/bin/env python3
"""Exact median compiler for three-color, nonempty prefix-projection words.

Vertices are in anchor order.  Vertex i is adjacent to later j precisely when
j <= reach[i] and height[i] < height[j].  The first b_count vertices form B;
every B list has size at most two.  The remaining vertices form P.  This file
checks the exact language of NONEMPTY color masks at P; singleton masks give
the ordinary P-color-word language.  It intentionally ignores P--P edges.

Only one B component can straddle the median of the three past color maxima.
For that component we retain the top two historical color maxima at each
already expired long-vertex reach.  Active reach classes use the current global
top two records.  All other component histories are canonical or saturated.
Feasibility of a component's restricted two-lists is decided by literal 2-SAT.
No B-model table and no #2-SAT/counting oracle are used by the compiler.

For at most t>=1 distinct long expiries in each component, the deterministic
layer width is at most [6 (N+1)^2]^t, up to a harmless sentinel convention.
Counting accepted words therefore counts DISTINCT projected words, not B
completions.  The comparison oracle below enumerates B colorings independently.

Run with Python 3, no dependencies:
    python3 prefix_expiry45.py
"""

from __future__ import annotations

import argparse
import itertools
import json
import random
from collections import defaultdict
from dataclasses import dataclass
from typing import Dict, Iterable, List, Optional, Sequence, Tuple


COLORS = (0, 1, 2)


@dataclass(frozen=True)
class Vertex:
    height: int
    reach: int
    palette: Tuple[int, ...] = COLORS


@dataclass(frozen=True)
class State:
    # Descending height, then ascending color, with distinct colors.
    records: Tuple[Tuple[int, int], Tuple[int, int]]
    critical: Optional[int]
    # One top-two pair for each already expired reach class in the critical
    # component, in increasing reach order.  At least one class is still live.
    snapshots: Tuple[Tuple[Tuple[int, int], Tuple[int, int]], ...]


@dataclass(frozen=True)
class Component:
    vertices: Tuple[int, ...]
    long: Tuple[int, ...]
    expiries: Tuple[int, ...]
    lo: int
    hi: int
    # Each entry (u,a,v,b) forbids the simultaneous Boolean choices u=a,v=b.
    forbidden_pairs: Tuple[Tuple[int, int, int, int], ...]
    singleton_variables: Tuple[int, ...]


def edges(vertices: Sequence[Vertex], end: Optional[int] = None):
    if end is None:
        end = len(vertices)
    return tuple((i, j) for i in range(end) for j in range(i + 1, end)
                 if j <= vertices[i].reach
                 and vertices[i].height < vertices[j].height)


def satisfiable_2sat(n: int, forbidden_pairs, forbidden_literals) -> bool:
    """Independent Boolean implication/SCC feasibility, not model counting."""
    graph: List[List[int]] = [[] for _ in range(2 * n)]
    reverse: List[List[int]] = [[] for _ in range(2 * n)]

    def arc(a, b):
        graph[a].append(b)
        reverse[b].append(a)

    for u, a, v, b in forbidden_pairs:
        x, y = 2 * u + a, 2 * v + b
        arc(x, y ^ 1)
        arc(y, x ^ 1)
    for u, a in forbidden_literals:
        x = 2 * u + a
        arc(x, x ^ 1)

    seen = [False] * (2 * n)
    finish = []
    for source in range(2 * n):
        if seen[source]:
            continue
        seen[source] = True
        stack = [(source, 0)]
        while stack:
            x, child = stack[-1]
            if child == len(graph[x]):
                finish.append(x)
                stack.pop()
            else:
                stack[-1] = (x, child + 1)
                y = graph[x][child]
                if not seen[y]:
                    seen[y] = True
                    stack.append((y, 0))

    label = [-1] * (2 * n)
    label_id = 0
    for source in reversed(finish):
        if label[source] >= 0:
            continue
        label[source] = label_id
        stack = [source]
        while stack:
            x = stack.pop()
            for y in reverse[x]:
                if label[y] < 0:
                    label[y] = label_id
                    stack.append(y)
        label_id += 1
    return all(label[2 * i] != label[2 * i + 1] for i in range(n))


class ExpiryMedianCompiler:
    """A deterministic, layer-dependent exact projection recognizer."""

    def __init__(self, vertices: Sequence[Vertex], b_count: int):
        self.vertices = tuple(vertices)
        self.b_count = b_count
        self.n = len(vertices)
        assert 0 <= b_count <= self.n
        assert all(i <= v.reach < self.n for i, v in enumerate(vertices))
        assert all(v.palette and len(set(v.palette)) == len(v.palette)
                   and set(v.palette) <= set(COLORS) for v in vertices)
        assert all(len(v.palette) <= 2 for v in vertices[:b_count])
        self.low = min((v.height for v in vertices), default=0) - 1
        self.b_edges = edges(vertices, b_count)
        self.components = self._components()
        self.oracle_calls = 0
        self.branch_counts = defaultdict(int)
        self.max_frozen_classes = 0
        self._oracle_cache: Dict[Tuple[int, Tuple[int, ...]], bool] = {}
        self._transition_cache = {}
        self._canonical_cache = {}
        self.initial_feasible = all(
            self.component_feasible(i, self.empty_cutoffs(c))
            for i, c in enumerate(self.components))
        self.initial = State(((self.low, 0), (self.low, 1)), None, ())

    def _components(self):
        adjacency = [[] for _ in range(self.b_count)]
        for u, v in self.b_edges:
            adjacency[u].append(v)
            adjacency[v].append(u)
        remaining = set(range(self.b_count))
        result = []
        while remaining:
            todo = [min(remaining)]
            remaining.remove(todo[0])
            members = []
            while todo:
                u = todo.pop()
                members.append(u)
                for v in adjacency[u]:
                    if v in remaining:
                        remaining.remove(v)
                        todo.append(v)
            members.sort()
            local = {u: i for i, u in enumerate(members)}
            long = tuple(u for u in members if self.vertices[u].reach >= self.b_count)
            expiries = tuple(sorted({self.vertices[u].reach for u in long}))
            lo = min((self.vertices[u].height for u in long), default=self.low)
            hi = max((self.vertices[u].height for u in long), default=self.low)
            pairs = []
            for u, v in self.b_edges:
                if u not in local or v not in local:
                    continue
                up, vp = self.vertices[u].palette, self.vertices[v].palette
                for a, cu in enumerate((up[0], up[-1])):
                    for b, cv in enumerate((vp[0], vp[-1])):
                        if cu == cv:
                            pairs.append((local[u], a, local[v], b))
            singletons = tuple(local[u] for u in members
                               if len(self.vertices[u].palette) == 1)
            result.append(Component(tuple(members), long, expiries, lo, hi,
                                    tuple(pairs), singletons))
        return tuple(result)

    @staticmethod
    def empty_cutoffs(component: Component):
        # A query of height <= lo bans no color on a long vertex.
        return (component.lo,) * (3 * len(component.expiries))

    def component_feasible(self, ci: int, cutoffs: Tuple[int, ...]) -> bool:
        key = (ci, cutoffs)
        if key in self._oracle_cache:
            return self._oracle_cache[key]
        self.oracle_calls += 1
        component = self.components[ci]
        assert len(cutoffs) == 3 * len(component.expiries)
        expiry_index = {tau: j for j, tau in enumerate(component.expiries)}
        long_set = set(component.long)
        units = [(i, 1) for i in component.singleton_variables]
        for i, u in enumerate(component.vertices):
            if u not in long_set:
                continue
            vertex = self.vertices[u]
            j = expiry_index[vertex.reach]
            for a, color in enumerate((vertex.palette[0], vertex.palette[-1])):
                if vertex.height < cutoffs[3 * j + color]:
                    units.append((i, a))
        result = satisfiable_2sat(len(component.vertices),
                                 component.forbidden_pairs, units)
        self._oracle_cache[key] = result
        return result

    def active(self, component: Component, next_anchor: int) -> bool:
        return bool(component.expiries and component.expiries[-1] >= next_anchor)

    def critical_component(self, next_anchor, records):
        median = records[1][0]
        candidates = [ci for ci, component in enumerate(self.components)
                      if self.active(component, next_anchor)
                      and component.lo < median <= component.hi]
        assert len(candidates) <= 1, "Long component height bands must not overlap."
        return candidates[0] if candidates else None

    @staticmethod
    def update_records(records, height, mask):
        # An omitted third old maximum is <= the current second record.  It
        # cannot enter the new top two unless the present event supplies it.
        best = {color: old_height for old_height, color in records}
        for color in mask:
            best[color] = max(best.get(color, height), height)
        return tuple(sorted(((h, c) for c, h in best.items()),
                            key=lambda pair: (-pair[0], pair[1]))[:2])

    def canonical_cutoffs(self, ci, next_anchor, records):
        """Exact effective history above the median, computable from geometry."""
        component = self.components[ci]
        assert records[1][0] <= component.lo
        top_color = records[0][1]
        key = (ci, next_anchor, top_color)
        if key in self._canonical_cache:
            return self._canonical_cache[key]
        values = list(self.empty_cutoffs(component))
        for j, expiry in enumerate(component.expiries):
            values[3 * j + top_color] = max(
                (self.vertices[p].height
                 for p in range(self.b_count, min(next_anchor, expiry + 1))),
                default=component.lo)
            values[3 * j + top_color] = max(values[3 * j + top_color], component.lo)
        answer = tuple(values)
        self._canonical_cache[key] = answer
        return answer

    def advance_cutoffs(self, component, cutoffs, anchor, height, mask):
        values = list(cutoffs)
        for j, expiry in enumerate(component.expiries):
            if anchor <= expiry:
                for color in mask:
                    values[3 * j + color] = max(values[3 * j + color], height)
        return tuple(values)

    def recover_critical_cutoffs(self, component, anchor, state):
        """Recover exact *effective bans*, not the omitted numerical maximum.

        At a feasible history, an omitted third maximum cannot be above the
        height of any vertex in that reach class: all three colors would then
        be banned there.  Thus its omission changes no list restriction.
        """
        values = list(self.empty_cutoffs(component))
        expired = 0
        for j, expiry in enumerate(component.expiries):
            if expiry < anchor:
                records = state.snapshots[expired]
                expired += 1
            else:
                records = state.records
            for height, color in records:
                values[3 * j + color] = max(component.lo, height)
        assert expired == len(state.snapshots)
        return tuple(values)

    @staticmethod
    def freeze_expired(component, next_anchor, feasible_cutoffs):
        """Compress only AFTER literal new bans have passed the 2-SAT oracle."""
        answer = []
        for j, expiry in enumerate(component.expiries):
            if expiry < next_anchor:
                records = tuple(sorted(
                    ((feasible_cutoffs[3 * j + c], c) for c in COLORS),
                    key=lambda pair: (-pair[0], pair[1]))[:2])
                answer.append(records)
        return tuple(answer)

    def transition(self, anchor: int, state: State, mask: Iterable[int]):
        mask = tuple(sorted(set(mask)))
        assert self.b_count <= anchor < self.n
        assert mask, "The median recovery theorem requires nonempty letters."
        assert set(mask) <= set(self.vertices[anchor].palette)
        key = (anchor, state, mask)
        if key in self._transition_cache:
            return self._transition_cache[key]
        assert state.critical == self.critical_component(anchor, state.records)
        height = self.vertices[anchor].height
        median = state.records[1][0]
        records = self.update_records(state.records, height, mask)
        next_critical = self.critical_component(anchor + 1, records)
        next_snapshots = ()
        full_colors = {state.records[0][1], state.records[1][1]}
        remaining_color = next(color for color in COLORS if color not in full_colors)
        for ci, component in enumerate(self.components):
            if not self.active(component, anchor):
                continue
            if component.hi < median:
                self.branch_counts["saturated"] += 1
                # Both record colors were banned on every currently active
                # long vertex; feasibility makes its color the remaining one.
                assert next_critical != ci
                if remaining_color in mask and any(
                        anchor <= self.vertices[u].reach
                        and self.vertices[u].height < height
                        for u in component.long):
                    self._transition_cache[key] = None
                    return None
                continue
            if component.lo < median:
                self.branch_counts["critical"] += 1
                self.branch_counts["critical_with_frozen_expiry"] += bool(state.snapshots)
                assert state.critical == ci
                before = self.recover_critical_cutoffs(component, anchor, state)
            else:
                self.branch_counts["canonical"] += 1
                before = self.canonical_cutoffs(ci, anchor, state.records)
            after = self.advance_cutoffs(component, before, anchor, height, mask)
            if not self.component_feasible(ci, after):
                self._transition_cache[key] = None
                return None
            if ci == next_critical:
                next_snapshots = self.freeze_expired(component, anchor + 1, after)
        answer = State(records, next_critical, next_snapshots)
        if next_critical is not None:
            expected = sum(expiry < anchor + 1
                           for expiry in self.components[next_critical].expiries)
            assert len(next_snapshots) == expected
            assert expected < len(self.components[next_critical].expiries)
            self.max_frozen_classes = max(self.max_frozen_classes, expected)
        self._transition_cache[key] = answer
        return answer

    def alphabet(self, anchor: int, nonempty_masks: bool):
        palette = self.vertices[anchor].palette
        if not nonempty_masks:
            return tuple((c,) for c in palette)
        return tuple(tuple(palette[j] for j in range(len(palette)) if bits >> j & 1)
                     for bits in range(1, 1 << len(palette)))

    def count_words(self, nonempty_masks: bool = False):
        if not self.initial_feasible:
            return 0, 0
        layer = {self.initial: 1}
        peak = 1
        for anchor in range(self.b_count, self.n):
            new = defaultdict(int)
            for state, count in layer.items():
                for mask in self.alphabet(anchor, nonempty_masks):
                    target = self.transition(anchor, state, mask)
                    if target is not None:
                        new[target] += count
            layer = new
            peak = max(peak, len(layer))
        return sum(layer.values()), peak


def enumerate_b_models(vertices: Sequence[Vertex], b_count: int):
    pairs = edges(vertices, b_count)
    return tuple(values for values in itertools.product(
        *(v.palette for v in vertices[:b_count]))
        if all(values[u] != values[v] for u, v in pairs))


def independent_literal_table(vertices, b_count, models):
    table = {}
    for p in range(b_count, len(vertices)):
        neighbors = tuple(b for b in range(b_count)
                          if p <= vertices[b].reach
                          and vertices[b].height < vertices[p].height)
        for color in COLORS:
            table[p, color] = sum(1 << i for i, model in enumerate(models)
                                  if all(model[b] != color for b in neighbors))
    return table


def verify_instance(vertices, b_count, nonempty_masks=False):
    """Every literal word is covered; DP merely merges identical oracle pairs."""
    compiler = ExpiryMedianCompiler(vertices, b_count)
    models = enumerate_b_models(vertices, b_count)
    assert compiler.initial_feasible == bool(models)
    literal = independent_literal_table(vertices, b_count, models)
    full_models = (1 << len(models)) - 1
    if not models:
        assert compiler.count_words(nonempty_masks)[0] == 0
        return {"words": 0, "prefixes": 0, "pairs": 0, "models": 0,
                "peak": 0, "oracle_calls": compiler.oracle_calls,
                "critical_steps": 0, "frozen_steps": 0,
                "canonical_steps": 0, "saturated_steps": 0,
                "max_frozen_classes": 0}
    layer = {(compiler.initial, full_models): 1}
    total_prefixes = 1
    compared_pairs = 0
    peak = 1
    for anchor in range(b_count, len(vertices)):
        new = defaultdict(int)
        for (state, choices), count in layer.items():
            for mask in compiler.alphabet(anchor, nonempty_masks):
                target = compiler.transition(anchor, state, mask)
                survivors = choices
                for color in mask:
                    survivors &= literal[anchor, color]
                compared_pairs += 1
                assert (target is not None) == bool(survivors), (
                    vertices, b_count, anchor, state, mask, target, survivors)
                if survivors:
                    new[target, survivors] += count
        layer = new
        total_prefixes += sum(layer.values())
        peak = max(peak, len({state for state, _ in layer}))
    exact_count = sum(layer.values())
    compiled_count, compiled_peak = compiler.count_words(nonempty_masks)
    assert compiled_count == exact_count
    assert compiled_peak == peak
    return {"words": exact_count, "prefixes": total_prefixes,
            "pairs": compared_pairs, "models": len(models), "peak": peak,
            "oracle_calls": compiler.oracle_calls,
            "critical_steps": compiler.branch_counts["critical"],
            "frozen_steps": compiler.branch_counts["critical_with_frozen_expiry"],
            "canonical_steps": compiler.branch_counts["canonical"],
            "saturated_steps": compiler.branch_counts["saturated"],
            "max_frozen_classes": compiler.max_frozen_classes}


def random_instance(rng, max_b=8, max_p=5):
    b = rng.randint(1, max_b)
    p = rng.randint(1, max_p)
    n = b + p
    if rng.randrange(3):
        heights = list(range(n))
        rng.shuffle(heights)
    else:
        # Equal heights stress strict comparisons and touching height bands.
        heights = [rng.randrange(max(2, n // 2)) for _ in range(n)]
    expiries = tuple(sorted({b, b + (p - 1) // 2, n - 1}))
    palettes = ((0, 1), (0, 2), (1, 2))
    vertices = []
    for i in range(b):
        reach = rng.choice(expiries) if rng.randrange(4) else rng.randrange(i, b)
        palette = rng.choice(palettes) if rng.randrange(7) else (rng.randrange(3),)
        vertices.append(Vertex(heights[i], reach, palette))
    for i in range(b, n):
        vertices.append(Vertex(heights[i], i, COLORS))
    return tuple(vertices), b


def exponential_boundary_star(m: int, p: int = 5):
    """Connected mixed-palette B, t=1, q=2^m+1 exact boundary colorings."""
    b = m + 1
    n = b + p
    # The leaves decrease in height along anchors, so B is precisely a star.
    vertices = [Vertex(0, n - 1, (0, 1))]
    vertices += [Vertex(2 * (m - j), n - 1, (1, 2)) for j in range(m)]
    vertices += [Vertex(1 + (2 * m + 2) * j // max(1, p - 1), b + j, COLORS)
                 for j in range(p)]
    return tuple(vertices), b


def targeted_fixtures():
    # A new third-color event below the current median must be tested before
    # top-two compression.  It bans the last available color at the low stem.
    vertices = (Vertex(4, 4, (0, 2)), Vertex(10, 4, (1, 2)),
                Vertex(8, 2), Vertex(6, 3), Vertex(5, 4))
    compiler = ExpiryMedianCompiler(vertices, 2)
    state = compiler.initial
    state = compiler.transition(2, state, (0,))
    assert state is not None
    state = compiler.transition(3, state, (1,))
    assert state is not None
    assert compiler.update_records(state.records, 5, (2,)) == state.records
    assert compiler.transition(4, state, (2,)) is None
    verify_instance(vertices, 2, False)
    verify_instance(vertices, 2, True)

    # Exact same global records, different frozen histories, different future
    # singleton languages.  The edge has two long-expiry classes.
    vertices = (Vertex(1, 2, (0, 1)), Vertex(5, 5, (0, 1)),
                Vertex(2, 2), Vertex(3, 3), Vertex(4, 4), Vertex(6, 5))
    compiler = ExpiryMedianCompiler(vertices, 2)

    def prefix(word):
        state = compiler.initial
        for p, color in enumerate(word, start=2):
            state = compiler.transition(p, state, (color,))
            assert state is not None
        return state

    a, b = prefix((0, 0, 2)), prefix((2, 0, 2))
    assert a.records == b.records == ((4, 2), (3, 0))
    assert a.critical == b.critical == 0
    assert a.snapshots != b.snapshots
    assert compiler.transition(5, a, (0,)) is None
    assert compiler.transition(5, b, (0,)) is not None
    verify_instance(vertices, 2, False)
    verify_instance(vertices, 2, True)
    return {"third_event_checked_before_compression": True,
            "frozen_history_witness": {
                "B": [{"h": 1, "r": 2, "list": [0, 1]},
                      {"h": 5, "r": 5, "list": [0, 1]}],
                "P_heights": [2, 3, 4, 6],
                "prefixes": [[0, 0, 2], [2, 0, 2]],
                "common_top_two": [[4, 2], [3, 0]],
                "distinguishing_suffix": [0],
                "extension_outcomes": [False, True]}}


def run_checks(random_cases=240, mask_cases=100, seed=4504042):
    rng = random.Random(seed)
    totals = defaultdict(int)
    max_peak = 0
    max_frozen = 0
    for nonempty_masks, count in ((False, random_cases), (True, mask_cases)):
        for _ in range(count):
            vertices, b = random_instance(rng, max_p=4 if nonempty_masks else 5)
            report = verify_instance(vertices, b, nonempty_masks)
            for key, value in report.items():
                if key not in ("peak", "max_frozen_classes"):
                    totals[key] += value
            max_peak = max(max_peak, report["peak"])
            max_frozen = max(max_frozen, report["max_frozen_classes"])
            totals["instances"] += 1
    stars = []
    for m in (1, 2, 4, 8, 12, 24, 48, 96):
        vertices, b = exponential_boundary_star(m)
        compiler = ExpiryMedianCompiler(vertices, b)
        assert len(compiler.components) == 1
        assert len(compiler.components[0].expiries) == 1
        q = (1 << m) + 1
        if m <= 12:
            assert len(enumerate_b_models(vertices, b)) == q
            verify_instance(vertices, b, False)
            verify_instance(vertices, b, True)
        singleton_count, singleton_peak = compiler.count_words(False)
        mask_count, mask_peak = compiler.count_words(True)
        stars.append({"leaves": m, "boundary_colorings": str(q), "expiries": 1,
                      "singleton_words": singleton_count,
                      "nonempty_mask_words": mask_count,
                      "singleton_peak": singleton_peak, "mask_peak": mask_peak,
                      "oracle_calls": compiler.oracle_calls})
    return {"status": "PASS", "seed": seed, "random_totals": dict(totals),
            "largest_random_layer": max_peak,
            "largest_frozen_expiry_array": max_frozen,
            "targeted_fixtures": targeted_fixtures(),
            "unbounded_q_t1_stars": stars,
            "star_q_source": "2^m+1 analytically; enumerated independently for m<=12",
            "scope": "Exact finite comparison; the general median proof is analytic. "
                     "P--P edges ignored; counts are distinct nonempty projected words."}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--random-cases", type=int, default=240)
    parser.add_argument("--mask-cases", type=int, default=100)
    parser.add_argument("--seed", type=int, default=4504042)
    args = parser.parse_args()
    print(json.dumps(run_checks(args.random_cases, args.mask_cases, args.seed),
                     sort_keys=True, indent=2))
