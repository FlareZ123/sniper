#!/usr/bin/env python3
"""Reproduce SAT models of a deliberately weak B=0 support-5/6 relaxation.

This is NOT a graph-host construction. It encodes only residual-row K4 pair
coverage, two image targets per residual edge, exact tag-degree sequences, and
the known local K5 group relation at saturated residual leaves. It omits the
site-side one-path profile and cross-center consistency, so SAT is not a
counterexample; it demonstrates why the weak support-4 relaxation alone
cannot settle the support-5/6 cases.

Requires CaDiCaL on PATH. Usage: python3 Support56Relaxation37.py
"""
import itertools
import os
import shutil
import subprocess
import tempfile


class CNF:
    def __init__(self):
        self.ids = {}
        self.clauses = []

    def var(self, key):
        if key not in self.ids:
            self.ids[key] = len(self.ids) + 1
        return self.ids[key]

    def add(self, *lits):
        lits = tuple(dict.fromkeys(lits))
        if any(-x in lits for x in lits):
            return
        self.clauses.append(lits)

    def at_least(self, vs, k):
        if k <= 0:
            return
        if len(vs) < k:
            self.add()
            return
        for subset in itertools.combinations(vs, len(vs) - k + 1):
            self.add(*subset)

    def exactly(self, vs, k):
        self.at_least(vs, k)
        for subset in itertools.combinations(vs, k + 1):
            self.add(*(-x for x in subset))

    def dimacs(self):
        head = f"p cnf {len(self.ids)} {len(self.clauses)}\n"
        body = "".join(" ".join(map(str, c)) + " 0\n" for c in self.clauses)
        return (head + body).encode()


def build(mask, n, row_p_sets, degree_sequence):
    p = list(range(4, 4 + n))
    vertices = list(range(4 + n))
    arcs = {10: [(0, 2), (1, 0)], 18: [(0, 2), (1, 2)],
            20: [(0, 3), (1, 2)]}[mask]
    rows = [
        {arcs[0][1]} | set(row_p_sets[0]),
        {arcs[1][1]} | set(row_p_sets[1]),
        set(row_p_sets[2]), set(row_p_sets[3])]
    assert all(len(r) == 4 for r in rows)
    assert set(p) <= set.union(*rows)

    edges = sorted({tuple(sorted((i, a))) for i, row in enumerate(rows) for a in row})
    assert len(edges) == 16
    q = CNF()
    f = {}
    for edge in edges:
        candidates = [v for v in vertices if v not in edge]
        flags = [q.var(("F", edge, v)) for v in candidates]
        q.exactly(flags, 2)
        for v, flag in zip(candidates, flags):
            f[(edge[0], edge[1], v)] = flag

    # Every pair in each residual K4 must be hit in at least one direction.
    for i, row in enumerate(rows):
        for a, b in itertools.combinations(sorted(row), 2):
            ea, eb = tuple(sorted((i, a))), tuple(sorted((i, b)))
            q.add(f[(ea[0], ea[1], b)], f[(eb[0], eb[1], a)])

    # Exact tag degrees, already narrowed by the aggregate budget/profile cases.
    for vertex, degree in degree_sequence.items():
        flags = [flag for (i, a, t), flag in f.items() if t == vertex]
        q.exactly(flags, degree)

    # Local equivalence classes of size at most five at each saturated center.
    # Every residual source at that center and each image target lie in one class.
    for center in p:
        labels = [v for v in vertices if v != center]

        def g(s, t):
            return q.var(("G", center, *sorted((s, t))))

        for s, t in itertools.combinations(labels, 2):
            g(s, t)
        for s, t, u in itertools.permutations(labels, 3):
            q.add(-g(s, t), -g(t, u), g(s, u))
        for six in itertools.combinations(labels, 6):
            q.add(*(-g(six[0], x) for x in six[1:]))
        incident_sites = [i for i, row in enumerate(rows) if center in row]
        for site in incident_sites:
            edge = tuple(sorted((site, center)))
            for target in labels:
                if target != site:
                    q.add(-f[(edge[0], edge[1], target)], g(site, target))
        for s, t in itertools.combinations(incident_sites, 2):
            es, et = tuple(sorted((s, center))), tuple(sorted((t, center)))
            ps, pt = f[(es[0], es[1], t)], f[(et[0], et[1], s)]
            q.add(-ps, -pt)
            q.add(-g(s, t), ps, pt)
    return q, rows, f


def solve_and_validate(name, q, rows, f, solver):
    with tempfile.TemporaryDirectory() as d:
        cnf_path, model_path = os.path.join(d, "case.cnf"), os.path.join(d, "model")
        with open(cnf_path, "wb") as out:
            out.write(q.dimacs())
        result = subprocess.run([solver, "-w", model_path, cnf_path],
                                capture_output=True, text=True, check=False)
        if result.returncode != 10:
            raise RuntimeError(f"{name}: expected SAT, got {result.returncode}: "
                               f"{result.stdout[-500:]} {result.stderr[-500:]}")
        values = {}
        with open(model_path, encoding="ascii") as model:
            for line in model:
                if line.startswith("v "):
                    for token in line.split()[1:]:
                        lit = int(token)
                        if lit:
                            values[abs(lit)] = lit > 0
        for clause in q.clauses:
            if not any(values.get(abs(lit), False) == (lit > 0) for lit in clause):
                raise AssertionError(f"{name}: model fails clause {clause}")
        degrees = {v: 0 for v in range(max(t for _, _, t in f) + 1)}
        images = []
        for (i, a, t), flag in f.items():
            if values.get(flag, False):
                degrees[t] += 1
                images.append(((i, a), t))
        print(f"{name}: SAT; {len(q.ids)} vars, {len(q.clauses)} clauses; all clauses checked")
        print("rows:", [sorted(r) for r in rows])
        print("tag degrees:", degrees)
        print("image endpoints:", sorted(images))


def main():
    solver = shutil.which("cadical")
    if solver is None:
        raise SystemExit("cadical not found on PATH; use the Lean toolchain's bin directory")
    # Mask 10: n=6, all four sites have two tags and all six P vertices four.
    q, rows, f = build(10, 6,
        [{4, 5, 6}, {5, 6, 7}, {4, 5, 6, 7}, {4, 5, 8, 9}],
        {0: 2, 1: 2, 2: 2, 3: 2, 4: 4, 5: 4, 6: 4, 7: 4, 8: 4, 9: 4})
    solve_and_validate("mask10-support6", q, rows, f, solver)
    # Mask 18: n=5, the unique (2,0) site is odd; one P vertex has two extra tags.
    q, rows, f = build(18, 5,
        [{4, 5, 6}, {4, 7, 8}, {4, 5, 6, 7}, {4, 5, 6, 8}],
        {0: 2, 1: 2, 2: 4, 3: 2, 4: 6, 5: 4, 6: 4, 7: 4, 8: 4})
    solve_and_validate("mask18-support5", q, rows, f, solver)


if __name__ == "__main__":
    main()
