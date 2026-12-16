#!/usr/bin/env python3
"""Experimental polynomial deterministic projection compiler: all B long.

State: top-two per-color height maxima + one earliest forced low-height
vertex per color.  This preserves Boolean active-boundary projections, not B
extension multiplicities.  The 2-SAT core uses the fixed implication closure.
"""

from __future__ import annotations

from collections import defaultdict
from dataclasses import dataclass
from itertools import product
from pathlib import Path
import json
import random

import prefix_singleton45 as old
Instance = old.Instance


@dataclass(frozen=True)
class State:
    top: tuple
    representatives: tuple = (-1, -1, -1)


class FixedTwoSat:
    def __init__(self, inst):
        self.inst = inst
        nb = inst.nb
        reach = [1 << i for i in range(2 * nb)]
        for i in range(nb):
            if len(inst.lists[i]) == 1:
                reach[2 * i + 1] |= 1 << (2 * i)
        for i in range(nb):
            for j in range(i + 1, nb):
                if inst.edge(i, j):
                    for color in set(inst.lists[i]) & set(inst.lists[j]):
                        a, b = self.literal(i, color), self.literal(j, color)
                        reach[a] |= 1 << (b ^ 1)
                        reach[b] |= 1 << (a ^ 1)
        for k in range(2 * nb):
            for i in range(2 * nb):
                if reach[i] & (1 << k):
                    reach[i] |= reach[k]
        self.reach = reach
        self.feasible = not any((reach[2*i] >> (2*i+1)) & 1 and
                                (reach[2*i+1] >> (2*i)) & 1 for i in range(nb))
        self.base_forced = sum(1 << x for x in range(2 * nb)
                               if reach[x ^ 1] & (1 << x))

    def literal(self, vertex, color):
        return 2 * vertex + self.inst.lists[vertex].index(color)

    def closure(self, units):
        forced = self.base_forced
        for unit in units:
            forced |= self.reach[unit]
        return forced

    def consistent(self, forced):
        return self.feasible and not any(forced & (3 << (2*i)) == (3 << (2*i))
                                         for i in range(self.inst.nb))

    def colors(self, forced, vertex):
        return [color for color in self.inst.lists[vertex]
                if forced & (1 << self.literal(vertex, color))]


class RepresentativeCompiler:
    def __init__(self, inst):
        assert all(inst.reaches[b] >= inst.nb for b in range(inst.nb)), "all B must be long"
        assert inst.m >= 1
        self.inst = inst
        self.sat = FixedTwoSat(inst)
        sentinel = min(inst.heights) - 1
        self.start = State(((0, sentinel), (1, sentinel)))
        self.cache = {}
        self.prior_touch = [[False] * inst.nb]
        for p in range(inst.nb, inst.n):
            self.prior_touch.append([self.prior_touch[-1][b] or inst.edge(b, p)
                                     for b in range(inst.nb)])

    def units(self, layer, state):
        inst = self.inst
        mu = state.top[1][1]
        dominant = state.top[0][0]
        third = next(c for c in (0, 1, 2) if c not in (state.top[0][0], state.top[1][0]))
        answer = []
        for b in range(inst.nb):
            if inst.heights[b] >= mu:
                if self.prior_touch[layer][b] and dominant in inst.lists[b]:
                    answer.append(self.sat.literal(b, dominant) ^ 1)
            elif inst.reaches[b] >= inst.nb + layer:
                assert third in inst.lists[b]
                answer.append(self.sat.literal(b, third))
        for color, b in enumerate(state.representatives):
            if b >= 0:
                assert inst.heights[b] < mu and color in inst.lists[b]
                answer.append(self.sat.literal(b, color))
        return tuple(answer)

    def step(self, layer, state, selected):
        key = (layer, state, selected)
        if key in self.cache:
            return self.cache[key]
        assert selected
        inst = self.inst
        p = inst.nb + layer
        units = list(self.units(layer, state))
        for b in range(inst.nb):
            if inst.edge(b, p):
                for c in selected:
                    if c in inst.lists[b]:
                        units.append(self.sat.literal(b, c) ^ 1)
        closure = self.sat.closure(units)
        if not self.sat.consistent(closure):
            self.cache[key] = None
            return None
        new_top = old.top_update(state.top, inst.heights[p], selected)
        new_mu = new_top[1][1]
        reps = [-1] * 3
        for b in range(inst.nb):
            if inst.heights[b] < new_mu:
                for c in self.sat.colors(closure, b):
                    if reps[c] < 0:
                        reps[c] = b
        answer = State(new_top, tuple(reps))
        # Every retained new unit is a consequence of the actual proxy update.
        assert all(closure & (1 << x) for x in self.units(layer + 1, answer))
        self.cache[key] = answer
        return answer


def unit_model_mask(units, assignments, sat):
    result = 0
    for j, assignment in enumerate(assignments):
        if all(sat.literal(u // 2, assignment[u // 2]) == u for u in units):
            result |= 1 << j
    return result


def projected_set(mask, assignments, active):
    return {tuple(assignment[b] for b in active) for j, assignment in enumerate(assignments)
            if mask & (1 << j)}


def check(inst, masks=False):
    compiler = RepresentativeCompiler(inst)
    assignments, _, allow = old.literal_models(inst)
    assert compiler.sat.feasible == bool(assignments)
    alphabets = tuple(old.letters(inst.lists[p], masks) for p in range(inst.nb, inst.n))
    word_checks = prefix_checks = accepted = 0
    # Build all prefixes once; check exact active-boundary projection, which
    # is strictly stronger than merely matching this fixed suffix language.
    frontier = [((), compiler.start, (1 << len(assignments)) - 1)] if assignments else []
    layer_states = [{compiler.start}] if assignments else [set()]
    for layer, alphabet in enumerate(alphabets):
        new = []
        observed = set()
        for prefix, state, model_mask in frontier:
            for selected in alphabet:
                literal = model_mask
                for c in selected:
                    literal &= allow[layer][c]
                target = compiler.step(layer, state, selected)
                assert bool(literal) == (target is not None), (inst.name, prefix, selected)
                if target is not None:
                    active = [b for b in range(inst.nb) if inst.reaches[b] >= inst.nb + layer + 1]
                    proxy = unit_model_mask(compiler.units(layer + 1, target), assignments, compiler.sat)
                    assert projected_set(proxy, assignments, active) == projected_set(literal, assignments, active), (inst.name, prefix, selected, target)
                    prefix_checks += 1
                    observed.add(target)
                    new.append((prefix + (selected,), target, literal))
                if layer == inst.m - 1:
                    word_checks += 1
                    accepted += bool(literal)
        frontier = new
        layer_states.append(observed)
    # Independent DP counts all accepted projected words, including merging
    # equivalent histories with different forgotten internal multiplicities.
    counts = {compiler.start: 1} if assignments else {}
    for layer, alphabet in enumerate(alphabets):
        new = defaultdict(int)
        for state, count in counts.items():
            for selected in alphabet:
                target = compiler.step(layer, state, selected)
                if target is not None:
                    new[target] += count
        counts = dict(new)
    assert sum(counts.values()) == accepted
    all_word_count = 1
    for alphabet in alphabets:
        all_word_count *= len(alphabet)
    return {"name": inst.name, "B": inst.nb, "P": inst.m, "base_B_models": len(assignments),
            "all_words": all_word_count, "accepted": accepted,
            "active_projection_checks": prefix_checks,
            "peak_width": max(map(len, layer_states)),
            "connected_B": len(old.components_on_b(inst)) == 1,
            "mode": "nonempty masks" if masks else "singletons"}


def random_instance(rng, index, masks=False):
    nb = rng.randrange(2, 11)
    m = rng.randrange(1, 5 if masks else 7)
    planted = [rng.randrange(3) for _ in range(nb)]
    by_color = {c: iter(sorted((rng.randrange(1, 4 * nb) for _ in range(planted.count(c))), reverse=True))
                for c in range(3)}
    heights = tuple(next(by_color[c]) for c in planted) + tuple(rng.randrange(0, 4 * nb + 2) for _ in range(m))
    reaches = tuple(rng.randrange(nb, nb + m) for _ in range(nb)) + tuple(range(nb, nb + m))
    lists = tuple((c,) if rng.randrange(6) == 0 else tuple(sorted((c, rng.choice([d for d in range(3) if d != c]))))
                  for c in planted) + ((0, 1, 2),) * m
    return Instance(nb, heights, reaches, lists, ((1, 1, 1),) * (nb + m), f"all-long-{index}")


def star(leaves):
    nb, m = leaves + 1, 6
    heights = (0,) + tuple(range(leaves + 2, 2, -1)) + (4, 8, 6, 12, 5, 14)
    reaches = (nb + m - 1,) + tuple(nb + (3 * i + 1) % m for i in range(leaves)) + tuple(range(nb, nb + m))
    lists = ((0, 1),) + ((1, 2),) * leaves + ((0, 1, 2),) * m
    return Instance(nb, heights, reaches, lists, ((1, 1, 1),) * (nb + m), f"star-{leaves}")


def main():
    rng = random.Random(450019)
    records = [check(random_instance(rng, i)) for i in range(160)]
    records += [check(random_instance(rng, i, True), True) for i in range(60)]
    records += [check(star(i)) for i in (4, 7, 9)]
    output = {"status": "PASS", "seed": 450019, "instances": len(records),
              "all_words": sum(r["all_words"] for r in records),
              "accepted": sum(r["accepted"] for r in records),
              "active_projection_checks": sum(r["active_projection_checks"] for r in records),
              "connected_B_instances": sum(r["connected_B"] for r in records),
              "maximum_B_models": max(r["base_B_models"] for r in records),
              "maximum_reachable_width": max(r["peak_width"] for r in records),
              "records": records}
    target = Path(__file__).with_suffix('.json')
    target.write_text(json.dumps(output, indent=2) + '\n')
    print(json.dumps({k: v for k, v in output.items() if k != 'records'}, sort_keys=True))


if __name__ == '__main__':
    main()
