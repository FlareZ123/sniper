"""Exact median-component compiler using two-SAT signature chain covers.

Standalone reproduction for Agent45's prefix projection work.  This program
counts distinct nonempty availability-mask words, not binary completions.
The audit compares it with literal graph coloring, not another sweep.
"""

from __future__ import annotations

from collections import Counter
from dataclasses import dataclass
from itertools import product
from random import Random
from typing import Iterable


@dataclass(frozen=True)
class Vertex:
    height: int
    reach: int
    palette: tuple[int, ...] = (0, 1, 2)


def edge(vertices: list[Vertex], i: int, j: int) -> bool:
    if i > j:
        i, j = j, i
    return i < j <= vertices[i].reach and vertices[i].height < vertices[j].height


def contradictory(bits: int, variables: int) -> bool:
    return any(bits & (3 << (2 * i)) == 3 << (2 * i) for i in range(variables))


def chain_cover(signatures: Iterable[int]):
    """Minimum inclusion-chain cover by a maximum matching in the order DAG."""
    sigs = sorted(set(signatures) - {0}, key=lambda z: (z.bit_count(), z))
    n = len(sigs)
    succ = [[j for j in range(i + 1, n) if sigs[i] & ~sigs[j] == 0]
            for i in range(n)]
    right_match = [-1] * n

    def augment(i, seen):
        for j in succ[i]:
            if j in seen:
                continue
            seen.add(j)
            if right_match[j] == -1 or augment(right_match[j], seen):
                right_match[j] = i
                return True
        return False

    for i in range(n):
        augment(i, set())
    left_match = [-1] * n
    for j, i in enumerate(right_match):
        if i >= 0:
            left_match[i] = j
    chains = []
    for start in range(n):
        if right_match[start] != -1:
            continue
        chain = []
        i = start
        while i != -1:
            chain.append(sigs[i])
            i = left_match[i]
        chains.append(tuple(chain))
    assert sum(map(len, chains)) == n
    for chain in chains:
        assert all(x & ~y == 0 for x, y in zip(chain, chain[1:]))
    return tuple(chains)


class Component:
    def __init__(self, vertices, split, members):
        self.members = tuple(members)
        self.local = {v: i for i, v in enumerate(members)}
        self.long = tuple(v for v in members if vertices[v].reach >= split)
        self.size = len(members)
        self.lo = min((vertices[v].height for v in self.long), default=None)
        self.hi = max((vertices[v].height for v in self.long), default=None)
        self.last = max((vertices[v].reach for v in self.long), default=-1)
        options = [vertices[v].palette for v in members]
        if any(not opts or len(opts) > 2 for opts in options):
            raise ValueError("Every B list must have one or two distinct colors")
        if any(len(set(opts)) != len(opts) for opts in options):
            raise ValueError("Repeated list color")
        reach = [1 << i for i in range(2 * self.size)]
        for i, opts in enumerate(options):
            if len(opts) == 1:
                # The unused second Boolean value is forbidden.
                reach[2 * i + 1] |= 1 << (2 * i)
        for x, u in enumerate(members):
            for y in range(x + 1, self.size):
                v = members[y]
                if edge(vertices, u, v):
                    for color in set(options[x]) & set(options[y]):
                        a = 2 * x + options[x].index(color)
                        b = 2 * y + options[y].index(color)
                        reach[a] |= 1 << (b ^ 1)
                        reach[b] |= 1 << (a ^ 1)
        for k in range(2 * self.size):
            for i in range(2 * self.size):
                if reach[i] >> k & 1:
                    reach[i] |= reach[k]
        self.sat = all(not (reach[2 * i] >> (2 * i + 1) & 1 and
                           reach[2 * i + 1] >> (2 * i) & 1)
                       for i in range(self.size))
        self.atom = []
        for p in range(split, len(vertices)):
            row = []
            for color in range(3):
                closure = 0
                for v in self.long:
                    if edge(vertices, v, p) and color in vertices[v].palette:
                        lit = 2 * self.local[v] + vertices[v].palette.index(color)
                        closure |= reach[lit ^ 1]
                row.append(closure)
            self.atom.append(tuple(row))
        feasible = [s for row in self.atom for s in row
                    if not contradictory(s, self.size)]
        self.chains = chain_cover(feasible)
        self.canonical = [[0] for _ in range(3)]
        for row in self.atom:
            for color in range(3):
                self.canonical[color].append(self.canonical[color][-1] | row[color])

    def encode(self, closure):
        levels = tuple(max((j for j, s in enumerate(chain, 1)
                            if s & ~closure == 0), default=0)
                       for chain in self.chains)
        assert self.decode(levels) == closure
        return levels

    def decode(self, levels):
        assert len(levels) == len(self.chains)
        closure = 0
        for chain, level in zip(self.chains, levels):
            if level:
                closure |= chain[level - 1]
        return closure


class MedianClosureCompiler:
    def __init__(self, vertices: list[Vertex], split: int):
        self.vertices, self.split = vertices, split
        self.m = len(vertices) - split
        unseen = set(range(split))
        self.components = []
        while unseen:
            start = min(unseen)
            unseen.remove(start)
            group, frontier = [start], [start]
            while frontier:
                v = frontier.pop()
                nxt = [u for u in unseen if edge(vertices, u, v)]
                for u in nxt:
                    unseen.remove(u)
                    group.append(u)
                    frontier.append(u)
            self.components.append(Component(vertices, split, sorted(group)))
        self.base_sat = all(c.sat for c in self.components)
        bands = sorted((c.lo, c.hi) for c in self.components if c.long)
        assert all(hi <= lo1 for (_, hi), (lo1, _) in zip(bands, bands[1:])), bands
        self.sentinel = min((v.height for v in vertices), default=0) - 1
        self.initial = ((self.sentinel, 0, self.sentinel, 1), ())

    def critical(self, layer, median):
        next_anchor = self.split + layer
        found = [i for i, c in enumerate(self.components)
                 if c.long and c.last >= next_anchor and c.lo < median <= c.hi]
        assert len(found) <= 1
        return found[0] if found else None

    def update_top(self, top, height, mask):
        h1, a, h2, b = top
        # The omitted value is <= h2. Its exact value can never affect the two
        # largest records after updating selected colors by the current height.
        values = {a: h1, b: h2}
        omitted = 3 - a - b
        values[omitted] = self.sentinel
        for color in range(3):
            if mask >> color & 1:
                values[color] = max(values[color], height)
        records = sorted(((value, color) for color, value in values.items()),
                         key=lambda item: (-item[0], item[1]))[:2]
        # Ties at the old median may conceal the omitted value. Canonical top
        # colors are immaterial when all maxima tie; nevertheless preserving
        # the two known colors avoids inventing a larger unseen value.
        return (records[0][0], records[0][1], records[1][0], records[1][1])

    def step(self, layer, state, mask):
        if not self.base_sat or mask == 0:
            return None
        p = self.split + layer
        if mask & ~sum(1 << c for c in self.vertices[p].palette):
            return None
        top, levels = state
        h1, a, median, b = top
        old_critical = self.critical(layer, median)
        if old_critical is None:
            assert levels == ()
        updated = {}
        remaining_color = 3 - a - b
        for i, comp in enumerate(self.components):
            if not comp.long or comp.last < p:
                continue
            if comp.hi < median:
                # Every still-active B vertex has the third color in every
                # surviving completion; a new query checks just that color.
                if mask >> remaining_color & 1 and any(
                        edge(self.vertices, v, p) for v in comp.long):
                    return None
                continue
            if comp.lo >= median:
                closure = comp.canonical[a][layer]
            else:
                assert i == old_critical
                closure = comp.decode(levels)
            for color in range(3):
                if mask >> color & 1:
                    closure |= comp.atom[layer][color]
            if contradictory(closure, comp.size):
                return None
            updated[i] = closure
        new_top = self.update_top(top, self.vertices[p].height, mask)
        assert new_top[2] >= median
        new_critical = self.critical(layer + 1, new_top[2])
        new_levels = () if new_critical is None else self.components[new_critical].encode(updated[new_critical])
        return (new_top, new_levels)

    def accepts(self, masks):
        if not self.base_sat:
            return False
        state = self.initial
        for i, mask in enumerate(masks):
            state = self.step(i, state, mask)
            if state is None:
                return False
        return True

    def count(self, singletons=False):
        states = Counter({self.initial: 1}) if self.base_sat else Counter()
        widths = [len(states)]
        for layer in range(self.m):
            nxt = Counter()
            letters = (1, 2, 4) if singletons else range(1, 8)
            for state, count in states.items():
                for mask in letters:
                    dest = self.step(layer, state, mask)
                    if dest is not None:
                        nxt[dest] += count
            states = nxt
            widths.append(len(states))
        return sum(states.values()), widths


def literal_models(vertices, split):
    pairs = [(i, j) for i in range(split) for j in range(i + 1, split)
             if edge(vertices, i, j)]
    return [word for word in product(*(v.palette for v in vertices[:split]))
            if all(word[i] != word[j] for i, j in pairs)]


def literal_accepts(vertices, split, models, masks):
    for model in models:
        if all(not (mask >> model[v] & 1)
               for j, mask in enumerate(masks)
               for v in range(split) if edge(vertices, v, split + j)):
            return True
    return False


def all_three_palette_family(s):
    """K_(2s+1,s), all three palettes, q=2^(s+1), unbounded expiries.

    One low-side vertex is short and forces the long high-side vertices to
    share a color. The 2s queries lie above every long low-side vertex and
    below every high-side vertex. Their component-neighborhoods decrease by
    anchor, so each color's implication closures form a chain (width <= 3).
    """
    assert s >= 1
    split = 3 * s + 1
    vertices = []
    for i in range(2 * s):
        palette = (0, 1) if i < s else (0, 2)
        expiry = split + s + i if i < s else split + i - s
        vertices.append(Vertex(2 * s - i, expiry, palette))
    vertices.append(Vertex(0, split - 1, (1, 2)))
    for i in range(s):
        vertices.append(Vertex(8 * s - i, split + 2 * s - 1, (1, 2)))
    for i in range(2 * s):
        vertices.append(Vertex(4 * s + i, split + i, (0, 1, 2)))
    return vertices, split


def audit(seed=4520261214, cases=160):
    rng = Random(seed)
    checked_words = checked_sat_instances = 0
    palette_types = [(0,), (1,), (2,), (0, 1), (0, 2), (1, 2)]
    for case in range(cases):
        split = rng.randrange(1, 8)
        m = rng.randrange(1, 5)
        n = split + m
        if case % 3:
            heights = rng.sample(range(3 * n), n)
        else:
            heights = [rng.randrange(n) for _ in range(n)]
        vertices = [Vertex(heights[i], rng.randrange(i, n),
                           rng.choice(palette_types) if i < split else (0, 1, 2))
                    for i in range(n)]
        compiler = MedianClosureCompiler(vertices, split)
        models = literal_models(vertices, split)
        assert compiler.base_sat == bool(models)
        if models:
            checked_sat_instances += 1
        expected = 0
        for masks in product(range(1, 8), repeat=m):
            literal = literal_accepts(vertices, split, models, masks)
            obtained = compiler.accepts(masks)
            assert obtained == literal, (case, vertices, split, masks, literal)
            expected += literal
            checked_words += 1
        counted, widths = compiler.count()
        assert counted == expected, (case, counted, expected)
    family_rows = []
    for s in range(1, 7):
        vertices, split = all_three_palette_family(s)
        compiler = MedianClosureCompiler(vertices, split)
        comp = compiler.components[0]
        assert len(compiler.components) == 1
        assert len(comp.chains) <= 3
        assert len({vertices[v].reach for v in comp.long}) == 2 * s
        if s <= 4:
            models = literal_models(vertices, split)
            assert len(models) == 2 ** (s + 1)
            literal_count = sum(literal_accepts(vertices, split, models, masks)
                                for masks in product((1, 2, 4), repeat=2 * s))
        else:
            literal_count = None
        actual, widths = compiler.count(singletons=True)
        mask_count, mask_widths = compiler.count()
        if literal_count is not None:
            assert actual == literal_count
        assert actual == 4 ** s + 2 ** s - 1
        assert mask_count == 9 ** s + 3 ** s - 1
        assert len(comp.chains) == 2
        family_rows.append({"s": s, "B_vertices": split,
                            "boundary_models": 2 ** (s + 1),
                            "expiry_classes": 2 * s,
                            "chain_width": len(comp.chains),
                            "projected_singletons": actual,
                            "projected_nonempty_masks": mask_count,
                            "peak_singleton_states": max(widths),
                            "peak_nonempty_mask_states": max(mask_widths)})
    return {"seed": seed, "random_instances": cases,
            "satisfiable_B_instances": checked_sat_instances,
            "literal_mask_words_checked": checked_words,
            "three_palette_family": family_rows}


if __name__ == "__main__":
    import json
    print(json.dumps(audit(), indent=2))
