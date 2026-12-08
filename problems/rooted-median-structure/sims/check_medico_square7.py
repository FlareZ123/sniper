#!/usr/bin/env python3
"""Exact Boolean local-root regression and optional narrow-conjecture SAT search.

Default: all nonempty isometric families containing 0 in dimensions 1..4,
all ambient assignments, independent direct-majority and incomplete-square tests.
Optional --sat D --min-weight K --cadical PATH produces an exact DIMACS model.
A solver UNSAT report is computational evidence, not a checked LRAT proof.
"""
import argparse
import itertools
from pathlib import Path
import subprocess
import tempfile


def isometric(F, d):
    for x in F:
        dist = {x: 0}
        queue = [x]
        for u in queue:
            for i in range(d):
                v = u ^ (1 << i)
                if v in F and v not in dist:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        if len(dist) != len(F) or any(t != (x ^ y).bit_count()
                                     for y, t in dist.items()):
            return False
    return True


def almost_median(F, d):
    return all(isometric({x for x in F if not x & (1 << i)
                          and x ^ (1 << i) in F}, d)
               for i in range(d))


def wedges(F, d):
    out = set()
    for v in F:
        dirs = [1 << i for i in range(d) if v ^ (1 << i) in F]
        for a, b in itertools.combinations(dirs, 2):
            z = v ^ a ^ b
            if z not in F:
                out.add((a | b, z & (a | b)))
    return out


def punctures(F, d):
    out = []
    for inds in itertools.combinations(range(d), 3):
        m = sum(1 << i for i in inds)
        offsets = [sum(1 << i for i in S)
                   for k in range(1, 4)
                   for S in itertools.combinations(inds, k)]
        for z in range(1 << d):
            if z not in F and all(z ^ a in F for a in offsets):
                out.append((z, m))
    return out


def viable(F, r, d):
    return all(any((x ^ r) & (1 << i) == 0 for x in F) for i in range(d))


def pair_viable(F, r, d):
    return viable(F, r, d) and all(
        any((x ^ r) & ((1 << i) | (1 << j)) == 0 for x in F)
        for i, j in itertools.combinations(range(d), 2))


def direct(F, r):
    return r in F and all((x & y) | ((x | y) & r) in F
                          for x in F for y in F)


def regress():
    for d in range(1, 5):
        n = 0
        assignments = 0
        almost = 0
        for mask in range(1, 1 << (1 << d), 2):
            F = {x for x in range(1 << d) if mask >> x & 1}
            if not isometric(F, d):
                continue
            n += 1
            W = wedges(F, d)
            am = almost_median(F, d)
            P = punctures(F, d) if am else []
            almost += am
            for r in range(1 << d):
                assignments += 1
                oracle = direct(F, r)
                model = viable(F, r, d) and all(r & m != z for m, z in W)
                assert oracle == model, (d, F, r, W)
                if am:
                    narrow = pair_viable(F, r, d) and all(
                        ((r ^ z) & m).bit_count() >= 2 for z, m in P)
                    assert oracle == narrow, (d, F, r, P)
        print(f"d={d}: {n} isometric families, {assignments} ambient assignments,"
              f" {almost} almost-median families PASS")

    # A20-vertex counterexample to two *stronger* shortcuts, not to the full
    # puncture-plus-global-pair formula. Coordinate bits a,b,c,d,i,j = 1,2,4,8,16,32.
    A = {x | y for x in (0, 1, 5) for y in (0, 2, 10)}
    B = {0, 1, 5, 7, 15}
    C = {0, 2, 10, 11, 15}
    F = A | {x | 16 for x in B} | {x | 32 for x in C} | {63}
    P = punctures(F, 6)
    assert len(F) == 20 and isometric(F, 6) and almost_median(F, 6)
    assert set(P) == {(35, 41), (19, 22)}
    r = 60
    assert all(((r ^ z) & m).bit_count() >= 2 for z, m in P)
    assert (48, 48) in wedges(F, 6) and any(x & 48 == 48 for x in F)
    assert not pair_viable(F, r, 6)
    # Partial assignment (i=1,d=1,a=0) passes all its own unary/pair checks
    # and literal puncture subclauses, yet has no extension in F.
    mask, r = 25, 24
    assert not any(x & mask == r for x in F)
    for bits in (1, 8, 16, 1 | 8, 1 | 16, 8 | 16):
        assert any(x & bits == r & bits for x in F)
    for z, m in P:
        selected = mask & m
        assert ((~(r ^ z)) & selected).bit_count() < 2
    print("20-vertex strong-shortcut counterexample PASS")


def write_cnf(d, path, min_weight=None):
    N = 1 << d
    clauses = [[-1], list(range(1, N + 1))]
    next_var = N

    def v(x):
        return x + 1

    # Root is 0 without loss by Boolean translation. Weight K symmetry:
    # relabel a minimum-weight present vertex to (1<<K)-1.
    if min_weight is not None:
        assert 1 <= min_weight <= d
        clauses += [[-v(x)] for x in range(N) if x.bit_count() < min_weight]
        clauses += [[v((1 << min_weight) - 1)]]
    for i, j in itertools.combinations(range(d), 2):
        m = (1 << i) | (1 << j)
        clauses.append([v(x) for x in range(N) if x & m == 0])
    # Isometry iff every distinct pair of present vertices has a first
    # Hamming step toward the other (induction on distance).
    for x in range(N):
        for y in range(N):
            diff = x ^ y
            if diff.bit_count() >= 2:
                clauses.append([-v(x), -v(y)] + [
                    v(x ^ (1 << i)) for i in range(d) if diff >> i & 1])
    # Almost-median iff every coordinate-edge boundary is isometric.
    E = {}
    for i in range(d):
        b = 1 << i
        layer = [x for x in range(N) if x & b == 0]
        for x in layer:
            next_var += 1
            E[i, x] = next_var
            clauses.extend([[-next_var, v(x)], [-next_var, v(x | b)],
                            [next_var, -v(x), -v(x | b)]])
        for x in layer:
            for y in layer:
                diff = x ^ y
                if diff.bit_count() >= 2:
                    clauses.append([-E[i, x], -E[i, y]] + [
                        E[i, x ^ (1 << j)] for j in range(d) if diff >> j & 1])
    # Forbid every literal 7/8 face whose missing corner agrees with root
    # zero in at least two of the three free coordinates.
    for inds in itertools.combinations(range(d), 3):
        m = sum(1 << i for i in inds)
        offsets = [sum(1 << i for i in S)
                   for k in range(1, 4)
                   for S in itertools.combinations(inds, k)]
        for z in range(N):
            if (z & m).bit_count() <= 1:
                clauses.append([v(z)] + [-v(z ^ a) for a in offsets])
    with Path(path).open("w") as f:
        f.write(f"p cnf {next_var} {len(clauses)}\n")
        for cl in clauses:
            f.write(" ".join(map(str, cl)) + " 0\n")
    return next_var, len(clauses)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--sat", type=int)
    parser.add_argument("--min-weight", type=int)
    parser.add_argument("--cadical", default="cadical")
    parser.add_argument("--seconds", type=int, default=30)
    parser.add_argument("--cnf", type=Path)
    args = parser.parse_args()
    if args.sat is None:
        regress()
        return
    with tempfile.TemporaryDirectory() as td:
        path = args.cnf or Path(td) / "medico.cnf"
        nv, nc = write_cnf(args.sat, path, args.min_weight)
        run = subprocess.run([args.cadical, "-q", "-t", str(args.seconds),
                              str(path)], text=True, capture_output=True)
        print(f"d={args.sat}, min_weight={args.min_weight}, vars={nv},"
              f" clauses={nc}, exit={run.returncode}")
        print(run.stdout, end="")
        if run.stderr:
            print(run.stderr, end="")
        if run.returncode == 10:
            vals = [int(x) for line in run.stdout.splitlines()
                    if line.startswith("v ") for x in line.split()[1:]]
            F = {x - 1 for x in vals if 1 <= x <= 1 << args.sat}
            assert 0 not in F and pair_viable(F, 0, args.sat)
            assert isometric(F, args.sat) and almost_median(F, args.sat)
            assert all((z & m).bit_count() >= 2 for z, m in punctures(F, args.sat))
            print("COUNTEREXAMPLE:", sorted(F))
        elif run.returncode not in (0, 20):
            raise SystemExit(run.returncode)


if __name__ == "__main__":
    main()
