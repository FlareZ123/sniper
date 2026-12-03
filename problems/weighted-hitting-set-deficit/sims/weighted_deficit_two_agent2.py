#!/usr/bin/env python3
"""Generate and exactly verify the finite polynomial certificates in deficit-two-agent2.md.

Generation uses NumPy and SciPy/HiGHS. Verification uses only Python integer
arithmetic, itertools and JSON: no optimizer, float comparisons or grid sampling.
Run: python weighted_deficit_two_agent2.py --generate --directory certificates
     python weighted_deficit_two_agent2.py --verify --directory certificates
The model enumeration, row ordering and dual certificate checks are deterministic.
"""
import argparse
import json
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from pathlib import Path


CASES = [(4, 'all', 5), (5, 'pairs', 6), (5, 'one', 6),
         (5, 'two', 5), (5, 'commonpair', 5), (5, 'threecore', 5),
         (5, 'fourcore', 5)] + [(4, 'hub', 5, lo, lo + 1) for lo in range(4)]


def union(xs):
    z = 0
    for x in xs:
        z |= x
    return z


def covers(types, mask):
    """Inclusion-minimal covers of mask by distinct types, retaining type indices."""
    for k in range(1, mask.bit_count() + 1):
        for ids in combinations(range(len(types)), k):
            if union(types[j] for j in ids) & mask != mask:
                continue
            if all(types[i] & mask & ~union(types[j] for j in ids if j != i)
                   for i in ids):
                yield ids


def bounded_types(m, case):
    singles = [1 << i for i in range(m)]
    pairs = [union(1 << i for i in a) for a in combinations(range(m), 2)]
    triples = [union(1 << i for i in a) for a in combinations(range(m), 3)]
    if case == 'pairs': ts = []
    elif case == 'all': ts = triples
    elif case == 'commonpair': ts = [t for t in triples if t & 3 == 3]
    elif case == 'fourcore': ts = [t for t in triples if not(t & 16)]
    elif case == 'one': ts = [7]
    elif case == 'two': ts = [7, 11]
    elif case == 'threecore': ts = [7, 11, 13]
    else: raise ValueError(case)
    return singles + [p for p in pairs if all(p & t for t in ts)] + ts


def hub_model():
    base = [1, 2, 4, 3, 5, 6]
    types = base + [t | 8 for t in base] + [8]
    beta = 12
    old = list(covers(base, 7))
    poly = Counter()
    expanded = []
    for ids in old:
        for flags in product([0, 6], repeat=len(ids)):
            k = tuple(sorted(i + f for i, f in zip(ids, flags)))
            expanded.append(k)
            poly[k] += 10
            poly[tuple(sorted((*k, beta)))] += 10
            poly[tuple(sorted((*k, beta, beta)))] += 5
        poly[ids] -= 10
        for i, t in enumerate(base):
            if all(base[j] & ~t & ~union(base[k] for k in ids if k != j)
                   for j in ids):
                poly[tuple(sorted((*ids, i + 6)))]+=10
    poly[()] -= 4
    poly[(beta,)] -= 4
    poly[(beta, beta)] -= 2
    return types, poly, expanded


def build(spec):
    m, case, degree, *interval = spec
    if case == 'hub':
        types, poly, old = hub_model()
        p_iter = ((*p, 3) for p in permutations(range(3)))
    else:
        types = bounded_types(m, case)
        poly = Counter(covers(types, (1 << m) - 1))
        p_iter = permutations(range(m))
    d = len(types)
    ti = {t: i for i, t in enumerate(types)}
    group = []
    for p in p_iter:
        ts = [union(1 << p[i] for i in range(m) if t >> i & 1) for t in types]
        if all(t in ti for t in ts):
            group.append(tuple(ti[t] for t in ts))
    index, reps = {}, []
    for n in range(degree + 1):
        for k in combinations_with_replacement(range(d), n):
            if k in index: continue
            rep = len(reps)
            reps.append(k)
            for p in group:
                index[tuple(sorted(p[j] for j in k))] = rep
    c = [0] * len(reps)
    for k, a in poly.items(): c[index[k]] += a
    idxs = [[j for j, t in enumerate(types) if t >> i & 1] for i in range(m)]
    A = [{0: 1}]
    for k in reps:
        if len(k) >= degree: break
        seen = set()
        for js in idxs:
            cols = tuple(sorted(index[tuple(sorted((*k, j)))] for j in js))
            if cols in seen: continue
            seen.add(cols)
            row = Counter(cols)
            row[index[k]] -= 1
            A.append(dict(row))
    B = []
    if case == 'hub':
        lo, hi = interval
        for k in reps:
            if len(k) >= degree: break
            ki = index[k]
            kb = index[tuple(sorted((*k, 12)))]
            if lo > 0: B.append({ki: lo, kb: -4})
            if hi < 4: B.append({kb: 4, ki: -hi})
        for k in reps:
            if len(k) > degree - 3: break
            row = Counter({index[k]: 11})
            for o in old: row[index[tuple(sorted((*k, *o)))]] -= 16
            B.append(dict(row))
    elif case == 'two':
        # Valid restrictions 4 W_pair >= 3 and 16 W_triple >= 11 when no
        # incidence type hits all three restricted lists.
        seen_rows = set()
        for n in (2, 3):
            for sub in combinations(range(m), n):
                mask = union(1 << j for j in sub)
                if n == 3 and any(t & mask == mask for t in types): continue
                old = list(covers(types, mask))
                for k in reps:
                    if len(k) > degree - n: break
                    row = Counter({index[k]: 3 if n == 2 else 11})
                    for o in old:
                        row[index[tuple(sorted((*k, *o)))]] -= 4 if n == 2 else 16
                    sig = tuple(sorted((i, v) for i, v in row.items() if v))
                    if sig in seen_rows: continue
                    seen_rows.add(sig)
                    B.append(dict(sig))
    return c, A, B


def filename(spec):
    m, case, degree, *interval = spec
    if case == 'hub': return f'cert-hub-local-{degree}-{interval[0]}-{interval[1]}.json'
    prefix = 'cert-restriction' if case == 'two' else 'cert'
    return f'{prefix}-{m}-{case}-{degree}.json'


def exact_check(spec, data, model=None):
    c, A, B = build(spec) if model is None else model
    m, case, degree, *interval = spec
    assert (data['m'], data['case'], data['degree']) == (m, case, degree)
    if interval: assert [data['lo'], data['hi']] == interval
    scale = data['scale']
    assert type(scale) is int and scale > 0
    residual = [-scale * x for x in c]
    z0 = 0
    for kind, rows in [('dual', A), ('duali', B)]:
        seen = set()
        for i, v in data.get(kind, []):
            assert type(i) is int and type(v) is int and 0 <= i < len(rows)
            assert i not in seen and (kind != 'duali' or v <= 0)
            seen.add(i)
            for j, a in rows[i].items(): residual[j] += a * v
            if kind == 'dual' and i == 0: z0 = v
    bound = z0 - sum(max(0, x) for x in residual)
    assert bound == data['bound'], (spec, bound, data['bound'])
    if case == 'hub': assert bound >= 0
    else: assert 10000 * bound >= 3999 * scale
    return bound, scale, len(c), len(A), len(B)


def generate(spec, model):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    c, A, B = model
    def sparse(rows):
        ix, jx, vals = [], [], []
        for i, row in enumerate(rows):
            for j, v in row.items():
                if v:
                    ix.append(i); jx.append(j); vals.append(v)
        return coo_matrix((vals, (ix, jx)), shape=(len(rows), len(c))).tocsr()
    a = sparse(A)
    b = sparse(B) if B else None
    rhs = np.zeros(len(A)); rhs[0] = 1
    res = linprog(np.array(c), A_eq=a, b_eq=rhs, A_ub=b,
                  b_ub=np.zeros(len(B)) if B else None, bounds=(0, None),
                  method='highs', options={'time_limit': 240})
    if not res.success: raise RuntimeError((spec, res.message))
    scale = 10**8
    dual = [(i, int(round(v * scale))) for i, v in enumerate(res.eqlin.marginals)
            if round(v * scale)]
    duali = [(i, min(0, int(round(v * scale)))) for i, v in enumerate(res.ineqlin.marginals)
             if round(v * scale) < 0] if B else []
    m, case, degree, *interval = spec
    data = dict(m=m, case=case, degree=degree, scale=scale, dual=dual, duali=duali)
    if interval: data.update(lo=interval[0], hi=interval[1])
    # Compute the claimed value entirely over integers, then check independently.
    resid = [-scale * x for x in c]
    for rows, mults in [(A, dual), (B, duali)]:
        for i, v in mults:
            for j, aij in rows[i].items(): resid[j] += v * aij
    data['bound'] = dict(dual).get(0, 0) - sum(max(0, x) for x in resid)
    exact_check(spec, data, model)
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--generate', action='store_true')
    group.add_argument('--verify', action='store_true')
    parser.add_argument('--directory', type=Path, required=True)
    parser.add_argument('--case', choices=sorted({x[1] for x in CASES}))
    args = parser.parse_args()
    args.directory.mkdir(parents=True, exist_ok=True)
    for spec in CASES:
        if args.case and spec[1] != args.case: continue
        path = args.directory / filename(spec)
        model = build(spec)
        if args.generate:
            data = generate(spec, model)
            path.write_text(json.dumps(data, separators=(',', ':')) + '\n')
        else:
            data = json.loads(path.read_text())
        bound, scale, cols, rows, ineq = exact_check(spec, data, model)
        print('PASS', spec, f'{bound}/{scale}', f'cols={cols} eq={rows} ineq={ineq}', flush=True)


if __name__ == '__main__':
    main()
