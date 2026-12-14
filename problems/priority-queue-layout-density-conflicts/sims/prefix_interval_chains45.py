#!/usr/bin/env python3
"""Deterministic three-color projection through interval-chain representatives.

Every normalized B list has size one or two (an empty list is an initial NO).
Short B vertices are allowed. A fixed
containment-chain cover is constructed separately in each B component and
color, for the B-truncated horizontal intervals of vertices allowing that
color. Only the component whose long-height band contains the current median
retains representatives. This compiler counts projected P words; it does not
preserve multiplicities of B extensions.

Run beside prefix_singleton45.py:
    python prefix_interval_chains45.py --output prefix_interval_chains45.json

Only Python's standard library and that sibling file are used.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path
import json
import random

from prefix_singleton45 import (
    Instance, components_on_b, history_fixture, letters, literal_models,
    top_update,
)


@dataclass(frozen=True)
class State:
    top: tuple
    representatives: tuple = ()


class FixedTwoSat:
    """Fixed implication graph with exact unit-assumption closure."""

    def __init__(self, inst):
        self.inst = inst
        nb = inst.nb
        assert all(1 <= len(inst.lists[b]) <= 2 for b in range(nb))
        reach = [1 << i for i in range(2 * nb)]
        for i in range(nb):
            if len(inst.lists[i]) == 1:
                reach[2*i + 1] |= 1 << (2*i)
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
        self.feasible = not any((reach[2*i] >> (2*i + 1)) & 1 and
                                (reach[2*i + 1] >> (2*i)) & 1 for i in range(nb))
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


class Component:
    def __init__(self, inst, vertices):
        self.vertices = tuple(vertices)
        self.long = tuple(v for v in vertices if inst.reaches[v] >= inst.nb)
        self.lo = min((inst.heights[v] for v in self.long), default=None)
        self.hi = max((inst.heights[v] for v in self.long), default=None)
        self.last = max((inst.reaches[v] for v in self.long), default=-1)
        # A supplied valid cover would work equally well. The greedy cover
        # below partitions the right-end sequence into nonincreasing chains.
        self.chains = []
        for color in (0, 1, 2):
            chains = []
            for v in vertices:
                if color not in inst.lists[v]:
                    continue
                end = min(inst.reaches[v], inst.nb - 1)
                candidates = [i for i, chain in enumerate(chains)
                              if min(inst.reaches[chain[-1]], inst.nb - 1) >= end]
                if candidates:
                    target = min(candidates, key=lambda i:
                                 min(inst.reaches[chains[i][-1]], inst.nb - 1))
                    chains[target].append(v)
                else:
                    chains.append([v])
            for chain in chains:
                assert all(a < b and min(inst.reaches[a], inst.nb - 1) >=
                           min(inst.reaches[b], inst.nb - 1)
                           for a, b in zip(chain, chain[1:]))
                self.chains.append((color, tuple(chain)))
        self.chain_width = len(self.chains)
        self.state_factor = 1
        for _, chain in self.chains:
            self.state_factor *= len(chain) + 1

    def mode(self, mu):
        if self.lo >= mu:
            return "canonical"
        if self.hi < mu:
            return "forced"
        return "historical"


class IntervalChainCompiler:
    def __init__(self, inst):
        assert inst.m >= 1
        self.inst = inst
        self.components = [Component(inst, vs) for vs in components_on_b(inst)]
        self.sat = FixedTwoSat(inst)
        sentinel = min(inst.heights) - 1
        self.start = State(((0, sentinel), (1, sentinel)))
        self.cache = {}
        self.prior_touch = [[False] * inst.nb]
        for p in range(inst.nb, inst.n):
            self.prior_touch.append([self.prior_touch[-1][b] or inst.edge(b, p)
                                     for b in range(inst.nb)])
        bands = [c for c in self.components if c.long]
        for i, c in enumerate(bands):
            for d in bands[i + 1:]:
                assert c.hi <= d.lo or d.hi <= c.lo

    def historical(self, layer, top):
        p, mu = self.inst.nb + layer, top[1][1]
        found = [i for i, c in enumerate(self.components)
                 if c.last >= p and c.mode(mu) == "historical"]
        assert len(found) <= 1
        return found[0] if found else None

    def units(self, layer, state):
        inst = self.inst
        p, mu = inst.nb + layer, state.top[1][1]
        dominant = state.top[0][0]
        third = next(c for c in (0, 1, 2) if c not in (state.top[0][0], state.top[1][0]))
        middle = self.historical(layer, state.top)
        if middle is None:
            assert state.representatives == ()
        else:
            assert len(state.representatives) == self.components[middle].chain_width
        answer = []
        for i, component in enumerate(self.components):
            if component.last < p:
                continue
            mode = component.mode(mu)
            if mode == "canonical":
                for b in component.vertices:
                    if self.prior_touch[layer][b] and dominant in inst.lists[b]:
                        answer.append(self.sat.literal(b, dominant) ^ 1)
            elif mode == "forced":
                for b in component.long:
                    if inst.reaches[b] >= p:
                        assert third in inst.lists[b]
                        answer.append(self.sat.literal(b, third))
            else:
                assert i == middle
                for b in component.vertices:
                    if inst.heights[b] >= mu:
                        if self.prior_touch[layer][b] and dominant in inst.lists[b]:
                            answer.append(self.sat.literal(b, dominant) ^ 1)
                    elif inst.reaches[b] >= p:
                        assert third in inst.lists[b]
                        answer.append(self.sat.literal(b, third))
                for (color, chain), representative in zip(component.chains, state.representatives):
                    if representative >= 0:
                        assert representative in chain and inst.heights[representative] < mu
                        answer.append(self.sat.literal(representative, color))
        return tuple(answer)

    def step(self, layer, state, selected):
        key = (layer, state, selected)
        if key in self.cache:
            return self.cache[key]
        assert selected
        inst = self.inst
        p = inst.nb + layer
        if any(c not in inst.lists[p] for c in selected):
            return None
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
        new_top = top_update(state.top, inst.heights[p], selected)
        new_mu = new_top[1][1]
        assert new_mu >= state.top[1][1]
        middle = self.historical(layer + 1, new_top)
        representatives = []
        if middle is not None:
            # Chains are outermost first. Pick the maximum forced LOW interval,
            # not the maximum assumption and not a high containing interval.
            for color, chain in self.components[middle].chains:
                selected_vertex = next((b for b in chain if inst.heights[b] < new_mu and
                                        closure & (1 << self.sat.literal(b, color))), -1)
                representatives.append(selected_vertex)
        answer = State(new_top, tuple(representatives))
        # Every retained new unit is an actual consequence of the old proxy
        # plus this letter; compression only forgets restrictions.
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


def letter_weight(inst, p, selected):
    weight = 1
    for c in selected:
        weight *= inst.weights[p][c]
    return weight


def check(inst, masks=False):
    compiler = IntervalChainCompiler(inst)
    assignments, _, allow = literal_models(inst)
    assert compiler.sat.feasible == bool(assignments)
    alphabets = tuple(letters(inst.lists[p], masks) for p in range(inst.nb, inst.n))
    prefix_checks = rejected = accepted = weighted_total = 0
    top_color_changes = third_color_entries = short_representative_prefixes = 0
    maximum_pins = 0
    frontier = [((), compiler.start, (1 << len(assignments)) - 1, 1)] if assignments else []
    layer_states = [{compiler.start}] if assignments else [set()]
    for layer, alphabet in enumerate(alphabets):
        new, observed = [], set()
        for prefix, state, model_mask, prefix_weight in frontier:
            for selected in alphabet:
                literal = model_mask
                for c in selected:
                    literal &= allow[layer][c]
                target = compiler.step(layer, state, selected)
                assert bool(literal) == (target is not None), (inst.name, prefix, selected)
                if target is None:
                    rejected += 1
                    continue
                next_layer = layer + 1
                active = [b for b in range(inst.nb) if inst.reaches[b] >= inst.nb + next_layer]
                proxy = unit_model_mask(compiler.units(next_layer, target), assignments, compiler.sat)
                assert projected_set(proxy, assignments, active) == projected_set(literal, assignments, active), (inst.name, prefix, selected, target)
                prefix_checks += 1
                top_color_changes += target.top[0][0] != state.top[0][0]
                third_color_entries += any(c not in (state.top[0][0], state.top[1][0])
                                           for c, _ in target.top)
                pins = [b for b in target.representatives if b >= 0]
                # Color-specific chains partition each color's vertices. A
                # vertex could be repeated only by forcing its two different
                # colors simultaneously, which consistency excludes. This is
                # the three-status fact behind the 3^s short-vertex bound.
                assert len(pins) == len(set(pins))
                maximum_pins = max(maximum_pins, len(pins))
                short_representative_prefixes += any(inst.reaches[b] < inst.nb for b in pins)
                weight = prefix_weight * letter_weight(inst, inst.nb + layer, selected)
                observed.add(target)
                new.append((prefix + (selected,), target, literal, weight))
                if layer == inst.m - 1:
                    accepted += 1
                    weighted_total += weight
        frontier = new
        layer_states.append(observed)
    # This DP merges history-equivalent words; it counts distinct P words and
    # independent P-letter weights, deliberately ignoring B multiplicities.
    counts = {compiler.start: (1, 1)} if assignments else {}
    for layer, alphabet in enumerate(alphabets):
        new = defaultdict(lambda: [0, 0])
        for state, (count, weight) in counts.items():
            for selected in alphabet:
                target = compiler.step(layer, state, selected)
                if target is not None:
                    new[target][0] += count
                    new[target][1] += weight * letter_weight(inst, inst.nb + layer, selected)
        counts = dict(new)
    assert sum(c for c, _ in counts.values()) == accepted
    assert sum(w for _, w in counts.values()) == weighted_total
    full_domain = 1
    for alphabet in alphabets:
        full_domain *= len(alphabet)
    bound_factor = max((c.state_factor for c in compiler.components if c.long), default=1)
    width = max(map(len, layer_states))
    assert width <= 6 * (inst.m + 1) ** 2 * bound_factor
    return {"name": inst.name, "B": inst.nb, "P": inst.m, "base_B_models": len(assignments),
            "all_word_domain_size": full_domain, "accepted_projected_words": accepted,
            "weighted_P_total": weighted_total, "active_projection_checks": prefix_checks,
            "rejected_prefix_transitions": rejected, "peak_reachable_width": width,
            "connected_B": len(compiler.components) == 1,
            "has_mixed_short_long_component": any(c.long and len(c.long) < len(c.vertices)
                                                  for c in compiler.components),
            "maximum_component_chain_width": max((c.chain_width for c in compiler.components if c.long), default=0),
            "maximum_chain_state_factor": bound_factor,
            "maximum_retained_pins": maximum_pins,
            "prefixes_retaining_short_vertices": short_representative_prefixes,
            "top_color_changes": top_color_changes, "third_color_entries": third_color_entries,
            "contains_height_tie": len(set(inst.heights)) < inst.n,
            "has_zero_P_weight": any(0 in inst.weights[p] for p in range(inst.nb, inst.n)),
            "mode": "nonempty masks" if masks else "singletons"}


def proposed_random(rng, index, masks=False):
    nb = rng.randrange(4, 11)
    m = rng.randrange(1, 5 if masks else 7)
    planted = [rng.randrange(3) for _ in range(nb)]
    by_color = {c: iter(sorted((rng.randrange(0, 4*nb) for _ in range(planted.count(c))), reverse=True))
                for c in range(3)}
    heights = tuple(next(by_color[c]) for c in planted) + tuple(rng.randrange(0, 4*nb + 2) for _ in range(m))
    reaches = tuple(rng.randrange(i, nb) if rng.random() < 0.55 else rng.randrange(nb, nb+m)
                    for i in range(nb)) + tuple(range(nb, nb+m))
    lists = tuple((c,) if rng.randrange(7) == 0 else tuple(sorted((c, rng.choice([d for d in range(3) if d != c]))))
                  for c in planted) + ((0, 1, 2),) * m
    weights = tuple(tuple(rng.randrange(4) for _ in range(3)) for _ in range(nb + m))
    return Instance(nb, heights, reaches, lists, weights, f"short-chain-{index}")


def targeted_instance(rng, index, masks=False):
    attempts = 0
    while True:
        attempts += 1
        inst = proposed_random(rng, index, masks)
        components = [Component(inst, vs) for vs in components_on_b(inst)]
        if any(c.long and len(c.long) < len(c.vertices) and c.chain_width >= 4 and
               len({inst.lists[v] for v in c.vertices}) > 1 for c in components):
            return inst, attempts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=450023)
    parser.add_argument("--output", type=Path, default=Path("prefix_interval_chains45.json"))
    args = parser.parse_args()
    rng, records, generator_attempts = random.Random(args.seed), [], 0
    for masks, count in ((False, 80), (True, 30)):
        for i in range(count):
            inst, attempts = targeted_instance(rng, i, masks)
            generator_attempts += attempts
            records.append(check(inst, masks))
    records += [check(history_fixture(tie, zero), masks)
                for tie in (False, True) for zero in (False, True) for masks in (False, True)]
    # A disconnected harmless short vertex supplies a separate base factor;
    # its zero scalar weight must not turn a Boolean-feasible word into NO.
    zero = Instance(2, (0, 4, 3, 5), (0, 3, 2, 3),
                    ((0, 1), (1, 2), (0, 1, 2), (0, 1, 2)),
                    ((0, 0, 0), (1, 1, 1), (0, 2, 1), (1, 0, 3)),
                    "zero-B-weight-not-Boolean-rejection")
    records.append(check(zero, True))
    result = {"status": "PASS", "seed": args.seed, "instances": len(records),
              "random_generation_attempts": generator_attempts,
              "scope": "finite exact diagnostics of deterministic projection, not B-extension multiplicity",
              "all_word_domain_size": sum(r["all_word_domain_size"] for r in records),
              "accepted_projected_words": sum(r["accepted_projected_words"] for r in records),
              "active_projection_checks": sum(r["active_projection_checks"] for r in records),
              "rejected_prefix_transitions": sum(r["rejected_prefix_transitions"] for r in records),
              "connected_B_instances": sum(r["connected_B"] for r in records),
              "mixed_short_long_component_instances": sum(r["has_mixed_short_long_component"] for r in records),
              "prefixes_retaining_short_vertices": sum(r["prefixes_retaining_short_vertices"] for r in records),
              "top_color_changes": sum(r["top_color_changes"] for r in records),
              "third_color_entries": sum(r["third_color_entries"] for r in records),
              "zero_P_weight_instances": sum(r["has_zero_P_weight"] for r in records),
              "maximum_component_chain_width": max(r["maximum_component_chain_width"] for r in records),
              "maximum_retained_pins": max(r["maximum_retained_pins"] for r in records),
              "maximum_B_models": max(r["base_B_models"] for r in records),
              "maximum_reachable_width": max(r["peak_reachable_width"] for r in records),
              "records": records}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "records"}, sort_keys=True))


if __name__ == "__main__":
    main()
