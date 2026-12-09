#!/usr/bin/env python3
"""Independent, deterministic CNF construction for the four-boundary theorem.

The input is a list of concrete forbidden neighborhood cycles, each line
'C v x1 ... xk' describing a hub v and a cyclically ordered rim. Optional
'P x1 ... x19' records a Hamilton path. Every such cut is independently
checked for syntax and has the mathematical implication described in the proof.
No solver library, graph-isomorphism library, or C++ generator is required.
"""
from itertools import combinations, permutations
from pathlib import Path
import argparse
import hashlib


class Formula:
    def __init__(self):
        self.n = 0
        self.clauses = []

    def variable(self):
        self.n += 1
        return self.n

    def add(self, *clause):
        assert all(0 < abs(x) <= self.n for x in clause)
        self.clauses.append(tuple(clause))

    def both(self, xs):
        r = self.variable()
        for x in xs:
            self.add(x, -r)
        self.add(*(-x for x in xs), r)
        return r

    def either(self, xs):
        r = self.variable()
        for x in xs:
            self.add(-x, r)
        self.add(*xs, -r)
        return r

    def write(self, file):
        with open(file, 'w', encoding='ascii', newline='\n') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for clause in self.clauses:
                f.write(''.join(f'{x} ' for x in clause) + '0\n')


def encode(lengths, witnesses, symmetry):
    n = sum(lengths)
    assert n == 19 and tuple(sorted(lengths)) == tuple(lengths)
    assert len(lengths) == 4 and min(lengths) >= 4
    f = Formula()
    V = range(n)
    groups = []
    pred, succ, owner = {}, {}, {}
    start = 0
    for g, d in enumerate(lengths):
        group = list(range(start, start + d))
        groups.append(group)
        for i, v in enumerate(group):
            pred[v] = group[i - 1]
            succ[v] = group[(i + 1) % d]
            owner[v] = g
        start += d
    E = list(combinations(V, 2))
    boundary = {tuple(sorted((v, succ[v]))) for v in V}
    edge = {}
    for u, v in E:
        x = f.variable()
        edge[u, v] = edge[v, u] = x
        if (u, v) in boundary:
            f.add(x)

    # Each graph triangle is represented by its exact edge conjunction.
    ts = {uv: [] for uv in E}
    for u, v, w in combinations(V, 3):
        t = f.both((edge[u, v], edge[u, w], edge[v, w]))
        for uv in ((u, v), (u, w), (v, w)):
            ts[uv].append(t)
    for u, v in E:
        t = ts[u, v]
        if (u, v) in boundary:
            f.add(*t, -edge[u, v])
            for x, y in combinations(t, 2):
                f.add(-x, -y)
        else:
            for i in range(len(t)):
                f.add(-edge[u, v], *t[:i], *t[i + 1:])
            for x, y, z in combinations(t, 3):
                f.add(-x, -y, -z)

    # A K4 contains a triangle in a neighborhood, contrary to local linearity.
    for u, v, w, z in combinations(V, 4):
        f.add(-edge[u, v], -edge[u, w], -edge[u, z],
              -edge[v, w], -edge[v, z], -edge[w, z])

    # Connected quotient: one representative per complementary pair of cuts.
    for mask in range(1, 15, 2):
        f.add(*(edge[u, v] for u, v in E
                if ((mask >> owner[u]) ^ (mask >> owner[v])) & 1))

    # A chord of a boundary four-cycle forces an isolated diamond.
    for g in groups:
        if len(g) == 4:
            f.add(-edge[g[0], g[2]])
            f.add(-edge[g[1], g[3]])

    # Optional lex-leader clauses. For every listed permutation, require
    # adjacency word <= its permuted word (false precedes true). A global
    # orbit minimum satisfies all these simultaneous comparisons.
    def lex_leader(p):
        q = None  # equality of the empty prefix is true
        for u, v in E:
            x, y = edge[u, v], edge[p[u], p[v]]
            if x == y:
                continue
            if q is None:
                f.add(-x, y)
            else:
                f.add(-q, -x, y)
            r = f.variable()
            if q is None:
                f.add(x, y, r)
                f.add(-x, -y, r)
            else:
                f.add(-r, q)
                f.add(-q, x, y, r)
                f.add(-q, -x, -y, r)
            f.add(-r, -x, y)
            f.add(-r, x, -y)
            q = r

    if symmetry:
        for g in groups:
            d = len(g)
            for sign in (-1, 1):
                for k in range(d):
                    if sign == 1 and k == 0:
                        continue
                    p = list(V)
                    for i, v in enumerate(g):
                        p[v] = g[(sign * i + k) % d]
                    lex_leader(p)
        for g, h in combinations(groups, 2):
            if len(g) == len(h):
                p = list(V)
                for u, v in zip(g, h):
                    p[u], p[v] = v, u
                lex_leader(p)

    # A(v,g): v has a cross-neighbor in g.
    attach = {(v, g): f.either([edge[v, w] for w in groups[g]])
              for v in V for g in range(4) if owner[v] != g}
    # Good(v,g): a boundary neighbor of v has a cross-neighbor in g.
    good = {(v, g): f.either([attach[pred[v], g], attach[succ[v], g]])
            for v in V for g in range(4) if owner[v] != g}

    # A chain of four boundary paths, using three cross edges, is forbidden.
    for A, B, C, D in permutations(range(4)):
        if A > D:
            continue
        for u in groups[B]:
            for v in groups[C]:
                f.add(-edge[u, v], -good[u, A], -good[v, D])

    # A splice (u,v ; w,z): replace two boundary edges uv,wz by uw,vz.
    # The splice produces a single cycle on the union of the two groups.
    splices = []
    for i, j in combinations(range(4), 2):
        for u in groups[i]:
            for w in groups[j]:
                for sign in (-1, 1):
                    v = succ[u]
                    z = succ[w] if sign == 1 else pred[w]
                    s = f.both((edge[u, w], edge[v, z]))
                    splices.append((i, j, u, v, w, z, s))

    def cut(splice, group):
        i, j, u, v, w, z, s = splice
        if group == i:
            return u
        assert group == j
        return w if succ[w] == z else z

    # Two splices that join different pairs of groups produce either two
    # disjoint spanning cycles (four groups) or a cycle on three groups
    # plus the fourth. In the shared-group case the removed edges must differ.
    for x, y in combinations(splices, 2):
        if x[:2] == y[:2]:
            continue
        common = set(x[:2]) & set(y[:2])
        if not common or cut(x, next(iter(common))) != cut(y, next(iter(common))):
            f.add(-x[-1], -y[-1])

    # One splice reduces the problem to three cycles. A middle cycle with
    # adjacent ports to the other two permits a spanning path.
    for splice in splices:
        i, j, u, v, w, z, s = splice
        C, D = [g for g in range(4) if g not in (i, j)]
        for g, h in ((C, D), (D, C)):
            for a in groups[g]:
                for b in (pred[a], succ[a]):
                    for merged in (i, j):
                        f.add(-s, -attach[a, merged], -attach[b, h])
        retained = []
        for g in (i, j):
            for a in groups[g]:
                if a != cut(splice, g):
                    retained.append((a, succ[a]))
        retained.extend(((u, w), (v, z)))
        for a, b in retained:
            f.add(-s, -attach[a, C], -attach[b, D])
            f.add(-s, -attach[a, D], -attach[b, C])

    base = len(f.clauses)
    count_c = count_p = 0
    for lineno, line in enumerate(Path(witnesses).read_text().splitlines(), 1):
        kind, *tokens = line.split()
        a = list(map(int, tokens))
        assert len(set(a)) == len(a) and all(0 <= v < n for v in a), lineno
        if kind == 'C':
            assert len(a) >= 4, lineno
            hub, *rim = a
            lits = []
            for v, w in zip(rim, rim[1:] + rim[:1]):
                lits.extend((-edge[hub, v], -edge[v, w]))
            f.add(*lits)
            count_c += 1
        elif kind == 'P':
            assert len(a) == n, lineno
            f.add(*(-edge[u, v] for u, v in zip(a, a[1:])
                    if tuple(sorted((u, v))) not in boundary))
            count_p += 1
        else:
            raise ValueError(f'line {lineno}: unknown witness kind')
    print(f'{lengths}: {f.n} variables, {base} base clauses, '
          f'{count_c} cycle and {count_p} path witness clauses')
    return f


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('lengths', nargs=4, type=int)
    parser.add_argument('witnesses')
    parser.add_argument('output')
    parser.add_argument('--no-symmetry', action='store_true')
    args = parser.parse_args()
    f = encode(args.lengths, args.witnesses, not args.no_symmetry)
    f.write(args.output)
    print('sha256', hashlib.sha256(Path(args.output).read_bytes()).hexdigest())


if __name__ == '__main__':
    main()
