#!/usr/bin/env python3
"""Exact global middle-rectangle and endpoint-cover exclusions for P5.
Requires the companion p5_pair_graph110.cpp census, CaDiCaL and Lean 4.36.0-rc2.
All graph cases are retained, including duplicates under isomorphism.
"""
import argparse
import collections
import concurrent.futures
import hashlib
import itertools
from pathlib import Path
import subprocess

Q = range(10)


class CNF:
    def __init__(self):
        self.n = 0
        self.cl = []

    def var(self):
        self.n += 1
        return self.n

    def add(self, *lits):
        self.cl.append(lits)

    def exactly(self, lits, k):
        if len(lits) < k:
            self.add()
            return
        for s in itertools.combinations(lits, k + 1):
            self.add(*(-v for v in s))
        for s in itertools.combinations(lits, len(lits) - k + 1):
            self.add(*s)

    def write(self, path):
        with path.open('w') as w:
            w.write(f'p cnf {self.n} {len(self.cl)}\n')
            w.writelines(' '.join(map(str, c)) + ' 0\n' for c in self.cl)


def table(f, g, degree):
    X = {}
    for h in Q:
        for obs in itertools.product([v for v in Q if v != h], repeat=degree):
            lits = []
            for c in Q:
                if c == h or c in obs or g[h] >> c & 1:
                    continue
                X[h, *obs, c] = f.var()
                lits.append(X[h, *obs, c])
            f.exactly(lits, 1)
    return X


def make_cnf(g, coupled=False):
    f = CNF()
    X = table(f, g, 2)
    ends = [table(f, g, 1), table(f, g, 1)] if coupled else []
    for h, k in itertools.combinations(Q, 2):
        if not g[h] >> k & 1:
            continue
        D = set(Q) - {h, k}
        for F in ends:
            for a in sorted(D):
                lits = []
                for b in sorted(D - {a}):
                    x, y = F.get((h, b, a)), F.get((k, b, a))
                    if x:
                        lits.append(x)
                    if y:
                        lits.append(y)
                    if x and y:
                        f.add(-x, -y)
                f.exactly(lits, 2)
        for c in sorted(D):
            E = sorted(D - {c})
            A = {v: f.var() for v in E}
            B = {v: f.var() for v in E}
            f.exactly(list(A.values()), 4)
            f.exactly(list(B.values()), 4)
            for a, b in itertools.product(E, repeat=2):
                x, y = X.get((h, a, b, c)), X.get((k, a, b, c))
                lits = [v for v in (x, y) if v]
                for v in lits:
                    f.add(-v, A[a])
                    f.add(-v, B[b])
                if x and y:
                    f.add(-x, -y)
                f.add(-A[a], -B[b], *lits)
            for F, V in zip(ends, (A, B)):
                for bs in itertools.combinations(E, 3):
                    for a in sorted(D - set(bs)):
                        lits = [V[b] for b in bs]
                        for b in bs:
                            lits.extend(v for v in (F.get((h, b, a)), F.get((k, b, a))) if v)
                        f.add(*lits)
    return f


def parse(row):
    n, edges = row.split(':')
    g = [0] * 10
    for s in edges.split():
        a, b = map(int, s)
        assert 0 <= a < b < 10 and not g[a] >> b & 1
        g[a] |= 1 << b
        g[b] |= 1 << a
    assert sum(m.bit_count() for m in g) == 2 * int(n)
    return int(n), g


def cubic(part):
    # Delete one of the two possible 2-regular complement cycle partitions.
    g = [sum(1 << j for j in (range(5, 10) if h < 5 else range(5))) for h in Q]
    for cycle in part:
        for a, b in zip(cycle, cycle[1:] + cycle[:1]):
            g[a] &= ~(1 << b)
            g[b] &= ~(1 << a)
    assert all(m.bit_count() == 3 for m in g)
    return 15, g


def cases(census):
    r = subprocess.run([str(Path(census).resolve()), '15'], capture_output=True, text=True, check=True)
    rows = [parse(row) for row in r.stdout.splitlines()]
    assert collections.Counter(e for e, _ in rows) == {15: 141, 16: 20}
    return [(e, g, False) for e, g in rows] + [
        (*cubic([[0, 5, 1, 6, 2, 7, 3, 8, 4, 9]]), True),
        (*cubic([[0, 5, 1, 6], [2, 7, 3, 8, 4, 9]]), True),
    ]


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--census', required=True)
    ap.add_argument('--cadical', default='cadical')
    ap.add_argument('--lean', default='lean')
    ap.add_argument('--checker', default=str(Path(__file__).with_name('P5GlobalCheck110.lean')))
    ap.add_argument('--out', type=Path, required=True)
    ap.add_argument('--jobs', type=int, default=1)
    ap.add_argument('--case', type=int, action='append')
    ap.add_argument('--emit-only', action='store_true')
    a = ap.parse_args()
    a.out.mkdir(parents=True, exist_ok=True)
    rows = cases(a.census)
    indices = a.case if a.case is not None else list(range(len(rows)))

    def run(i):
        e, g, coupled = rows[i]
        cnf, lrat = a.out / f'{i:03}.cnf', a.out / f'{i:03}.lrat'
        make_cnf(g, coupled).write(cnf)
        if a.emit_only:
            return f'{i} {e} {digest(cnf)}'
        r = subprocess.run([a.cadical, '-q', '--lrat', str(cnf), str(lrat)], capture_output=True)
        if r.returncode != 20:
            raise RuntimeError(f'case {i}: expected UNSAT, got {r.returncode}')
        r = subprocess.run([a.lean, '--run', a.checker, str(cnf), str(lrat)], capture_output=True, text=True, check=True)
        s = r.stdout.splitlines()[-1]
        assert s.startswith('PASS ')
        return f'{i} {e} {s} {digest(cnf)} {digest(lrat)}'

    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        for s in ex.map(run, indices):
            print(s, flush=True)


if __name__ == '__main__':
    main()
