"""Finite square-graph exploration at (n,r)=(7,5).

This is exploratory until a rational primal or dual certificate is exported.
Graph generation is by adding one edge, exact canonicalization, and pruning
only proved necessary maximum-degree and independence conditions.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb, factorial, prod
from pathlib import Path
import json
import time

import sympy as sp


ROOT = Path(__file__).parent


def matrix(key):
    v, flat = key
    a = [[0] * v for _ in range(v)]
    it = iter(flat)
    for i in range(v):
        for j in range(i + 1, v):
            a[i][j] = a[j][i] = next(it)
    return a


def canonical(a):
    v = len(a)
    if not v:
        return (0, ())
    signatures = [(sum(row), tuple(sorted(x for x in row if x))) for row in a]
    labels = {s: i for i, s in enumerate(sorted(set(signatures)))}
    colors = [labels[s] for s in signatures]
    while True:
        signatures = [(colors[i], tuple(sorted((colors[j], a[i][j]) for j in range(v) if a[i][j]))) for i in range(v)]
        labels = {s: i for i, s in enumerate(sorted(set(signatures)))}
        new = [labels[s] for s in signatures]
        if len(set(new)) == len(set(colors)):
            colors = new
            break
        colors = new
    classes = [[i for i in range(v) if colors[i] == c] for c in sorted(set(colors))]
    best = None
    for blocks in product(*(permutations(c) for c in classes)):
        order = tuple(i for b in blocks for i in b)
        flat = tuple(a[order[i]][order[j]] for i in range(v) for j in range(i + 1, v))
        if best is None or flat < best:
            best = flat
    return (v, best)


def canonical_general(a):
    """Connected-component canonicalization with individualization/refinement."""
    remaining = set(range(len(a)))
    components = []
    while remaining:
        stack = [min(remaining)]
        component = []
        remaining.remove(stack[0])
        while stack:
            i = stack.pop()
            component.append(i)
            for j in sorted(remaining.intersection(j for j, w in enumerate(a[i]) if w)):
                remaining.remove(j)
                stack.append(j)
        components.append(component)
    pieces = []
    for vertices in components:
        b = [[a[i][j] for j in vertices] for i in vertices]
        v = len(b)
        if v <= 7:
            pieces.append(canonical(b))
            continue
        def refine(colors):
            while True:
                signatures = [(colors[i], tuple(sorted((colors[j], b[i][j]) for j in range(v) if b[i][j]))) for i in range(v)]
                labels = {s: i for i, s in enumerate(sorted(set(signatures)))}
                new = tuple(labels[s] for s in signatures)
                if len(set(new)) == len(set(colors)):
                    return new
                colors = new
        def recurse(colors):
            colors = refine(colors)
            classes = [[i for i in range(v) if colors[i] == c] for c in sorted(set(colors))]
            if len(classes) == v:
                order = [c[0] for c in classes]
                return tuple(b[order[i]][order[j]] for i in range(v) for j in range(i + 1, v))
            cell = min((c for c in classes if len(c) > 1), key=lambda c: (len(c), colors[c[0]]))
            best = None
            for vertex in cell:
                changed = list(colors)
                changed[vertex] = max(colors) + 1
                candidate = recurse(tuple(changed))
                if best is None or candidate < best:
                    best = candidate
            return best
        initial = [(sum(row), tuple(sorted(x for x in row if x))) for row in b]
        labels = {s: i for i, s in enumerate(sorted(set(initial)))}
        pieces.append((v, recurse(tuple(labels[s] for s in initial))))
    pieces.sort()
    v = len(a)
    output = [[0] * v for _ in range(v)]
    offset = 0
    for piece in pieces:
        b = matrix(piece)
        for i in range(len(b)):
            for j in range(len(b)):
                output[offset + i][offset + j] = b[i][j]
        offset += len(b)
    return (v, tuple(output[i][j] for i in range(v) for j in range(i + 1, v)))


def graph_levels(max_v=7, max_e=10, cap=4, general=False):
    levels = {(0, ())}
    start = time.monotonic()
    for e in range(1, max_e + 1):
        result = set()
        for key in levels:
            v, _ = key
            old = matrix(key)
            degree = [sum(row) for row in old]
            choices = [(i, j, v) for i in range(v) for j in range(i + 1, v) if degree[i] < cap and degree[j] < cap]
            if v < max_v:
                choices += [(i, v, v + 1) for i in range(v) if degree[i] < cap]
            if v + 2 <= max_v:
                choices += [(v, v + 1, v + 2)]
            for i, j, nv in choices:
                a = [row + [0] * (nv - v) for row in old] + [[0] * nv for _ in range(nv - v)]
                a[i][j] += 1
                a[j][i] += 1
                result.add(canonical_general(a) if general else canonical(a))
        levels = result
        print(f"edge level {e}: {len(levels)} canonical graphs; {time.monotonic()-start:.2f}s", flush=True)
    return sorted(levels)


def independent_ok(key, n=7, cap=3):
    v, _ = key
    a = matrix(key)
    allowed = cap - (n - v)
    if allowed < 0:
        return False
    for s in combinations(range(v), allowed + 1):
        if all(a[i][j] == 0 for i, j in combinations(s, 2)):
            return False
    return True


@lru_cache(None)
def graph_coefficients(key, include_ones=False):
    """Sum labelled monomial coefficients by exponent partition, omitting ones.

    Full orbit coefficient at partition lam is this number times
    (n-len(lam))! times the factorials of positive-part multiplicities.
    """
    v, _ = key
    a = matrix(key)
    remaining = set(range(v))
    components = []
    while remaining:
        stack = [min(remaining)]
        remaining.remove(stack[0])
        component = []
        while stack:
            i = stack.pop()
            component.append(i)
            for j in sorted(remaining.intersection(j for j, w in enumerate(a[i]) if w)):
                remaining.remove(j)
                stack.append(j)
        components.append(component)
    if len(components) > 1:
        result = {(): 1}
        for component in components:
            b = [[a[i][j] for j in component] for i in component]
            part = graph_coefficients(canonical_general(b), include_ones=include_ones)
            nxt = defaultdict(int)
            for lam, c in result.items():
                for mu, d in part.items():
                    nxt[tuple(sorted(lam + mu, reverse=True))] += c * d
            result = {lam: c for lam, c in nxt.items() if c}
        return result
    poly = {0: 1}
    edges = [(i, j, a[i][j]) for i in range(v) for j in range(i + 1, v) if a[i][j]]
    edges.sort(key=lambda e: -e[2])
    for i, j, e in edges:
        terms = [(h * (1 << (4 * i)) + (2 * e - h) * (1 << (4 * j)), (-1) ** h * comb(2 * e, h)) for h in range(2 * e + 1)]
        nxt = defaultdict(int)
        for code, coeff in poly.items():
            for shift, scale in terms:
                nxt[code + shift] += coeff * scale
        poly = {code: c for code, c in nxt.items() if c}
    answer = defaultdict(int)
    for code, coeff in poly.items():
        exponents = [(code >> (4 * i)) & 15 for i in range(v)]
        if not include_ones and 1 in exponents:
            continue
        lam = tuple(sorted((x for x in exponents if x), reverse=True))
        answer[lam] += coeff
    return {lam: c for lam, c in answer.items() if c}


@lru_cache(None)
def elementary_step(lam, j, n):
    frequency = Counter(lam)
    frequency[0] = n - len(lam)
    values = sorted(frequency)
    denom = prod(factorial(frequency[v]) for v in values)
    answer = defaultdict(int)
    for selected in product(*(range(min(j, frequency[v]) + 1) for v in values)):
        if sum(selected) != j:
            continue
        target = frequency.copy()
        ways = 1
        for v, count in zip(values, selected):
            target[v] -= count
            target[v + 1] += count
            ways *= comb(frequency[v], count)
        mu = tuple(sorted((v for v, count in target.items() if v for _ in range(count)), reverse=True))
        numerator = ways * prod(factorial(count) for count in target.values())
        assert numerator % denom == 0
        answer[mu] += numerator // denom
    return tuple(answer.items())


@lru_cache(None)
def elementary_product(exponents, n):
    if not any(exponents):
        return {(): 1}
    j = next(i + 1 for i, e in enumerate(exponents) if e)
    prev = list(exponents)
    prev[j - 1] -= 1
    base = elementary_product(tuple(prev), n)
    answer = defaultdict(int)
    for lam, coeff in base.items():
        for mu, scale in elementary_step(lam, j, n):
            answer[mu] += coeff * scale
    return dict(answer)


def target_coefficients(n=7, r=5, include_ones=False):
    t = sp.Symbol("t")
    e = sp.symbols(f"e1:{r+1}")
    q = t**r + sum((-1)**j * sp.Rational(comb(r, j), comb(n, j)) * e[j - 1] * t**(r-j) for j in range(1, r + 1))
    disc = sp.Poly(sp.discriminant(q, t), *e)
    all_coefficients = defaultdict(Fraction)
    for exponents, coeff in disc.terms():
        c = Fraction(coeff)
        for lam, scale in elementary_product(exponents, n).items():
            all_coefficients[lam] += c * scale
    full = {lam: c for lam, c in all_coefficients.items() if c}
    assert all(max(lam) <= 2 * r - 2 for lam in full)
    result = {}
    for lam, coeff in full.items():
        if include_ones or 1 not in lam:
            factor = factorial(n - len(lam)) * prod(factorial(v) for v in Counter(lam).values())
            result[lam] = coeff / factor
    return result


def main():
    import numpy as np
    from scipy.optimize import linprog

    cache = ROOT / "quintic_graphs_n7_agent60.json"
    if cache.exists():
        graphs = [(v, tuple(flat)) for v, flat in json.loads(cache.read_text())]
    else:
        all_graphs = graph_levels()
        graphs = [g for g in all_graphs if independent_ok(g)]
        print(f"independence face: {len(graphs)}/{len(all_graphs)} graphs", flush=True)
        cache.write_text(json.dumps(graphs))
    start = time.monotonic()
    target = target_coefficients()
    print(f"target built: {len(target)} no-one coordinates in {time.monotonic()-start:.2f}s", flush=True)
    columns = []
    for j, g in enumerate(graphs):
        columns.append(graph_coefficients(g))
        if j % 100 == 99:
            print(f"expanded {j+1}/{len(graphs)} graphs; {time.monotonic()-start:.2f}s", flush=True)
    rows = sorted(set(target).union(*(set(c) for c in columns)), reverse=True)
    A = np.array([[c.get(lam, 0) for c in columns] for lam in rows], dtype=float)
    b = np.array([float(target.get(lam, 0)) for lam in rows])
    scale = np.maximum(1, np.max(np.abs(A), axis=1))
    A = A / scale[:, None]
    b = b / scale
    b = b / np.max(np.abs(b))
    result = linprog(np.zeros(len(graphs)), A_eq=A, b_eq=b, bounds=(0, None), method="highs", options={"dual_feasibility_tolerance": 1e-9, "primal_feasibility_tolerance": 1e-9})
    print("LP status:", result.status, result.message, flush=True)
    if result.success:
        support = np.where(result.x > 1e-8)[0].tolist()
        print("support", len(support), support, flush=True)
        exact_A = sp.Matrix([[columns[j].get(lam, 0) for j in support] for lam in rows])
        exact_b = sp.Matrix([sp.Rational(target.get(lam, 0)) for lam in rows])
        try:
            sol, params = exact_A.gauss_jordan_solve(exact_b)
            assert not params.rows
            assert all(x >= 0 for x in sol)
            assert exact_A * sol == exact_b
            certificate = [{"graph": graphs[j], "coefficient": str(sol[i])} for i, j in enumerate(support)]
            (ROOT / "quintic_n7_primal_agent60.json").write_text(json.dumps(certificate, indent=2))
            print("EXACT PRIMAL PASS", len(certificate), flush=True)
        except Exception as exc:
            print("exact support recovery failed", type(exc).__name__, str(exc), flush=True)
    np.savez(ROOT / "quintic_n7_lp_agent60.npz", A=A, b=b)
    (ROOT / "quintic_n7_coordinates_agent60.json").write_text(json.dumps({"rows": rows, "target": [str(target.get(lam, 0)) for lam in rows], "columns": [[c.get(lam, 0) for lam in rows] for c in columns]}))


if __name__ == "__main__":
    main()
