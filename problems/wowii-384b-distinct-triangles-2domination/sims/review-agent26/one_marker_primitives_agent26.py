#!/usr/bin/env python3
"""Independent finite diagnostics for the one-marker proof primitives.

These are checks of exact counts and logical encodings, not a proof of 384b.
The accompanying mathematical review supplies the arbitrary-size arguments.
"""
import argparse
import importlib.util
import itertools as it
import json
from collections import Counter
from functools import lru_cache
from pathlib import Path
import sys


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


@lru_cache(None)
def selections(population, sizes):
    blocks = []
    start = 0
    for n, k in zip(population, sizes):
        blocks.append(tuple(it.combinations(range(start, start + n), k)))
        start += n
    return tuple(frozenset(it.chain.from_iterable(parts))
                 for parts in it.product(*blocks))


def direct_failure_count(population, role, ns, e, family, group, marked,
                         union, anchor_role=None, anchored_marker=None):
    p, *sizes = family
    if role in marked or role == union:
        if not p or anchored_marker is not None and role in (anchored_marker, union):
            return 0
        center = None
        required = 1
    else:
        center_group = len(population) - 1 if role == anchor_role else group[role]
        center = sum(population[:center_group])
        required = 1 if role == anchor_role else 2
    neighbors = set()
    start = 0
    for n, count in zip(population, ns):
        available = [v for v in range(start, start + n) if v != center]
        assert 0 <= count <= len(available)
        neighbors.update(available[:count])
        start += n
    answer = 0
    for selected in selections(tuple(population), tuple(sizes)):
        if center is not None and center not in selected:
            continue
        outside = len(neighbors - selected)
        if center is not None:
            outside += e * (1 - p)
        answer += outside < required
    return -answer if role == union else answer


def sampling_checks(module, populations, leaf=False):
    count = 0
    for population in populations:
        q = (sum(population) + 1) // 2
        # All sizes, including zero and full strata, and both pair choices.
        families = [(p, *sizes) for p in (0, 1)
                    for sizes in it.product(*(range(n + 1) for n in population))
                    if q < p + sum(sizes) <= q + 3]
        cases = []
        if not leaf:
            union = getattr(module, 'UNION', 10)
            cases = [(role, None, None) for role in (*module.W, *module.P, union)
                     if role not in module.W or population[module.GROUP[role]]]
        else:
            union = module.UNION
            # A singleton sixth stratum is the distinguished W anchor.
            if len(population) == 6:
                cases = [(role, 0, None) for role in (*module.W, *module.P, union, module.ANCHOR)
                         if role not in module.W or population[module.GROUP[role]]]
            else:
                cases = [(role, anchor, anchor) for anchor in module.P
                         for role in (*module.W, *module.P, union)
                         if role not in module.W or population[module.GROUP[role]]]
        for role, anchor, anchored_marker in cases:
            anchor_role = module.ANCHOR if leaf and len(population) == 6 else None
            limits = list(population)
            if role in module.W:
                limits[module.GROUP[role]] -= 1
            elif role == anchor_role:
                limits[-1] -= 1
            for ns in it.product(*(range(n + 1) for n in limits)):
                for e in ((0, 1, 2) if role in module.W or role == anchor_role else (0,)):
                    for family in families:
                        expected = direct_failure_count(
                            population, role, ns, e, family, module.GROUP,
                            module.P, union, anchor_role, anchored_marker)
                        got = (module.sample_num(population, role, ns, e, family, anchor)
                               if leaf else module.sample_num(population, role, ns, e, family))
                        assert got == expected, (module.__name__, population, role, ns, e,
                                                 family, anchor, got, expected)
                        count += 1
    return count


def unit_propagate(clauses, assumptions):
    values = dict(assumptions)
    while True:
        changed = False
        for clause in clauses:
            pending = []
            satisfied = False
            for lit in clause:
                value = values.get(abs(lit))
                if value is None:
                    pending.append(lit)
                elif value == (lit > 0):
                    satisfied = True
                    break
            if satisfied:
                continue
            if not pending:
                return None
            pending = list(dict.fromkeys(pending))
            if len(pending) == 1:
                lit = pending[0]
                values[abs(lit)] = lit > 0
                changed = True
        if not changed:
            return values


def totalizer_checks(CNF):
    count = 0
    # Repeated variables, complementary literals, constants, and truncation.
    # Lists of inputs are multisets: the mathematical count includes repeats.
    symbols = ('T', 'F', 'x', '-x', 'y', '-y')
    for n in range(7):
        for names in it.combinations_with_replacement(symbols, n):
            for cap in range(n + 2):
                F = CNF()
                x, y = F.var(), F.var()
                mapping = dict(zip(symbols, (F.T, -F.T, x, -x, y, -y)))
                inputs = tuple(mapping[s] for s in names)
                out = F.total(inputs, cap)
                for xv, yv in it.product((False, True), repeat=2):
                    values = unit_propagate(F.cs, {x: xv, y: yv})
                    assert values is not None, (names, cap, xv, yv)
                    original = {F.T: True, x: xv, y: yv}
                    actual = sum(original[abs(lit)] == (lit > 0) for lit in inputs)
                    for k, lit in enumerate(out, 1):
                        assert abs(lit) in values, ('undetermined', names, cap, k)
                        assert (values[abs(lit)] == (lit > 0)) == (actual >= k), (names, cap, xv, yv, k)
                    count += 1
    return count


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--sources', type=Path, required=True)
    args = parser.parse_args()
    sys.path.insert(0, str(args.sources.resolve()))
    strong = load('strong_relax', args.sources / 'strong_relax.py')
    split = load('split_relax', args.sources / 'split_relax.py')
    leaf = load('leaf_relax', args.sources / 'leaf_relax.py')
    anchor = load('anchor_model_review26', args.sources / 'anchor_model.py')
    v1 = load('anchor_model_v1_review26', args.sources / 'anchor_model_v1.py')
    result = {}
    result['strong_direct_sample_counts'] = sampling_checks(strong, ((1,1,1,0),(2,1,1,1),(1,2,2,0)))
    print('PASS strong sample counts', result['strong_direct_sample_counts'], flush=True)
    result['split_direct_sample_counts'] = sampling_checks(split, ((1,1,1,1,1),(2,1,0,1,1)))
    print('PASS split sample counts', result['split_direct_sample_counts'], flush=True)
    result['leaf_direct_sample_counts'] = sampling_checks(leaf, ((1,1,1,1,1),(1,0,1,1,1,1)), leaf=True)
    print('PASS leaf sample counts', result['leaf_direct_sample_counts'], flush=True)
    result['compact_totalizer_truth_tables'] = totalizer_checks(anchor.CNF)
    print('PASS compact totalizer', result['compact_totalizer_truth_tables'], flush=True)
    result['v1_totalizer_truth_tables'] = totalizer_checks(v1.CNF)
    print('PASS v1 totalizer', result['v1_totalizer_truth_tables'], flush=True)
    print(json.dumps(result, sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
