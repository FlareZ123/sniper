#!/usr/bin/env python3
"""Necessary 13-label projection for a pure seven-cycle at a q=8 site.

The eighth residual leaf is retained explicitly. Secondary images are allowed
to repeat at that leaf, so the projection does not use the unsupported inference
that "outside the cycle" means "outside the whole residual row".
"""
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess


class CNF:
    def __init__(self):
        self.ids = {}
        self.clauses = []
        self.true = self.var(("true",))
        self.clauses.append((self.true,))

    def var(self, key):
        if key not in self.ids:
            self.ids[key] = len(self.ids) + 1
        return self.ids[key]

    def add(self, *literals):
        if self.true in literals:
            return
        clause = tuple(dict.fromkeys(x for x in literals if x != -self.true))
        if any(-x in clause for x in clause):
            return
        self.clauses.append(clause)

    def equivalent(self, left, right):
        self.add(-left, right)
        self.add(left, -right)

    def at_most(self, literals, limit):
        for subset in combinations(literals, limit + 1):
            self.add(*(-x for x in subset))

    def conjunction(self, *literals):
        if -self.true in literals:
            return -self.true
        xs = tuple(sorted(set(x for x in literals if x != self.true)))
        if not xs:
            return self.true
        if len(xs) == 1:
            return xs[0]
        result = self.var(("and", xs))
        for x in xs:
            self.add(-result, x)
        self.add(result, *(-x for x in xs))
        return result

    def disjunction(self, *literals):
        return -self.conjunction(*(-x for x in literals))

    def at_most_sequential(self, literals, limit):
        previous = [self.true] + [-self.true] * (limit + 1)
        for x in literals:
            current = [self.true]
            for j in range(1, limit + 2):
                both = self.conjunction(x, previous[j - 1])
                current.append(self.disjunction(previous[j], both))
            previous = current
        self.add(-previous[-1])

    def dimacs(self):
        head = f"p cnf {len(self.ids)} {len(self.clauses)}\n"
        body = "".join(" ".join(map(str, c)) + " 0\n" for c in self.clauses)
        return (head + body).encode()


# C7 rotations and S4 permutations of the external labels leave seven orbits
# of unordered site pairs: cycle/cycle distances 1,2,3; cycle/leaf7;
# cycle/external; leaf7/external; external/external.
REPRESENTATIVES = ((0, 1), (0, 2), (0, 3), (0, 7), (0, 9), (7, 9), (9, 10))


def verify_orbit_representatives():
    classes = set()
    for a, b in combinations([*range(8), *range(9, 13)], 2):
        pair = (a, b)
        if b < 7:
            distance = min((b - a) % 7, (a - b) % 7)
            classes.add(("cycle-cycle", distance))
        elif a < 7 and b == 7:
            classes.add(("cycle-leaf",))
        elif a < 7 and b >= 9:
            classes.add(("cycle-external",))
        elif a == 7 and b >= 9:
            classes.add(("leaf-external",))
        elif a >= 9 and b >= 9:
            classes.add(("external-external",))
        else:
            raise AssertionError(pair)
    expected = {
        ("cycle-cycle", 1), ("cycle-cycle", 2), ("cycle-cycle", 3),
        ("cycle-leaf",), ("cycle-external",),
        ("leaf-external",), ("external-external",),
    }
    assert classes == expected, classes
    assert len(REPRESENTATIVES) == len(expected)


def build(site_pair):
    cnf = CNF()
    true, false = cnf.true, -cnf.true
    residual = range(8)       # seven-cycle 0..6 plus eighth residual leaf 7
    vertices = range(13)      # site y=8 and at most four external targets 9..12
    y = 8

    def edge(i, j):
        if i == j:
            return false
        if (i == y and j < 8) or (j == y and i < 8):
            return true
        return cnf.var(("E", *sorted((i, j))))

    def image(i, j, k):
        if len({i, j, k}) < 3:
            return false
        return cnf.var(("F", *sorted((i, j)), k))

    def regular(i, j):
        if i == j or (i == y and j < 8):
            return false
        if j == y and i < 7:
            return true
        if i not in site_pair:
            return edge(i, j)
        return cnf.var(("Q", i, j))

    def same_group(i, j, k):
        if len({i, j, k}) < 3:
            return false
        return cnf.var(("G", i, *sorted((j, k))))

    def residual_flag(i, j):
        return cnf.conjunction(edge(i, j), -regular(i, j))

    # Symmetric host edges; regular incidence implies an edge; image flags
    # require the source edge and each edge has at most two image endpoints.
    for i, j in combinations(vertices, 2):
        e = edge(i, j)
        cnf.add(-regular(i, j), e)
        cnf.add(-regular(j, i), e)
        images = [image(i, j, k) for k in vertices if k not in (i, j)]
        cnf.at_most(images, 2)
        for f in images:
            cnf.add(-f, e)

    # Regular five-groups: membership, tournament orientation, equivalence,
    # group size at most five, and at most two incoming group flags per member.
    for i in vertices:
        neighbors = [j for j in vertices if j != i]
        for j, k in combinations(neighbors, 2):
            g = same_group(i, j, k)
            f = image(i, j, k)
            h = image(i, k, j)
            cnf.add(-g, regular(i, j))
            cnf.add(-g, regular(i, k))
            cnf.add(-g, f, h)
            cnf.add(-g, -f, -h)
            cnf.add(-regular(i, j), -f, g)
            cnf.add(-regular(i, k), -h, g)
        for j, k, a in combinations(neighbors, 3):
            x = same_group(i, j, k)
            z = same_group(i, j, a)
            w = same_group(i, k, a)
            cnf.add(-x, -z, w)
            cnf.add(-x, -w, z)
            cnf.add(-z, -w, x)
        for j in neighbors:
            others = [k for k in neighbors if k != j]
            cnf.at_most([same_group(i, j, k) for k in others], 4)
            for triple in combinations(others, 3):
                cnf.add(*[-same_group(i, j, k) for k in triple],
                        *[-image(i, k, j) for k in triple])

    # The y-row consists of exactly eight residual leaves. Each residual edge
    # has exactly two images; the total number of external image slots is <=4.
    for i in residual:
        images = [image(y, i, j) for j in vertices if j not in (i, y)]
        for j in range(len(images)):
            cnf.add(*[f for k, f in enumerate(images) if k != j])
    cnf.at_most_sequential(
        [image(y, i, j) for i in residual for j in range(9, 13)], 4
    )

    # Necessary residual-conflict constraints at y and the two other sites.
    for site in (y, *site_pair):
        others = [j for j in vertices if j != site]
        rr = {j: residual_flag(site, j) for j in others}
        conflicts = {}
        for j, k in combinations(others, 2):
            z = conflicts[j, k] = cnf.var(("conflict", site, j, k))
            f = image(site, j, k)
            h = image(site, k, j)
            cnf.add(-f, z)
            cnf.add(-h, z)
            cnf.add(-z, f, h)
        # alpha(residual conflict graph)<=2 and K5-free.
        for triple in combinations(others, 3):
            cnf.add(*[-rr[j] for j in triple],
                    *[conflicts[j, k] for j, k in combinations(triple, 2)])
        for five in combinations(others, 5):
            cnf.add(*[-rr[j] for j in five],
                    *[-conflicts[j, k] for j, k in combinations(five, 2)])
        cnf.at_most_sequential(list(rr.values()), 8)

    # A58 seven-cycle normal form. All indices below are modulo seven.
    for i in range(7):
        successor = (i + 1) % 7
        predecessor = (i - 1) % 7
        forward = (i + 2) % 7
        back = (i - 2) % 7

        # f(y,i)={i+2,z_i}; the other three cycle targets are excluded.
        cnf.add(image(y, i, forward))
        cnf.add(-image(y, i, predecessor))
        cnf.add(-image(y, i, successor))
        cnf.add(-image(y, i, back))

        # f(i,i-1)={y,i+1}; f(i,i+1)={y,i+2};
        # f(i,i+2)={i-1,z_i}.
        cnf.add(image(i, predecessor, y))
        cnf.add(image(i, predecessor, successor))
        cnf.add(image(i, successor, y))
        cnf.add(image(i, successor, forward))
        cnf.add(image(i, forward, predecessor))

        for j in vertices:
            if j in (i, y):
                continue
            if j in (predecessor, successor, forward):
                cnf.add(same_group(i, y, j))
            elif j != back:
                cnf.equivalent(same_group(i, y, j), image(y, i, j))
            if j not in (i, predecessor, successor, forward, back):
                cnf.equivalent(image(i, forward, j), image(y, i, j))
                # If j=z_i, f(i,z_i)={i-1,i+1}.
                cnf.add(-image(y, i, j), image(i, j, predecessor))
                cnf.add(-image(y, i, j), image(i, j, successor))

        # A58: if i+2 is saturated, z_i is outside the seven-cycle.
        if forward not in site_pair:
            for j in range(7):
                if j != forward:
                    cnf.add(-image(y, i, j))

        # A cycle leaf has no unmatched tag into y from any other row.
        for j in vertices:
            if j in (i, y):
                continue
            cnf.add(-image(i, j, y), -regular(i, j), regular(j, i))

    return cnf


EXPECTED_CNF = {
    (0, 1): "41934807c9a67a0b97a5d5cc16cb911a359307fd0baecbf321344b39bf2c88cd",
    (0, 2): "23699d223cb2093f7bbaccfc170c4d1aab6a0b7d88f0a80777bd620821d18b89",
    (0, 3): "bf69efec94182ae9476a916c59a9e09554044d3a8b95cb62e69361b13b48892a",
    (0, 7): "1baf2cb63266d0bc270da634f7712e5709421c3fcff2a7f10dc899362d323b94",
    (0, 9): "54afcbbc6a6f3ab6da9158838b89e288d90bbd81da830f4c8800e717a256e545",
    (7, 9): "ad2138c32d24e4935fce2a7e5ce08e322f49bbbb1b6d4f44c9ba3f7fc746e105",
    (9, 10): "2e3a6785b43217c3a78c77059a222503af8a90428d079be674f575aa3ae65089",
}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--cadical", default="cadical")
    parser.add_argument("--lean", default="lean")
    parser.add_argument("--checker", default="problems/edge-mapping-exclusive-ps/sims/Mask594LRAT33.lean")
    parser.add_argument("--root", default="cycle7-projection1-out")
    parser.add_argument("--timeout", type=int, default=120)
    args = parser.parse_args()

    verify_orbit_representatives()
    root = Path(args.root)
    root.mkdir(parents=True, exist_ok=True)
    manifest = []

    for site_pair in REPRESENTATIVES:
        cnf = build(site_pair)
        name = "sites-" + "-".join(map(str, site_pair))
        cnf_path = root / (name + ".cnf")
        lrat_path = root / (name + ".lrat")
        cnf_path.write_bytes(cnf.dimacs())
        cnf_sha = hashlib.sha256(cnf_path.read_bytes()).hexdigest()
        assert cnf_sha == EXPECTED_CNF[site_pair], (site_pair, cnf_sha)

        solve = subprocess.run(
            [args.cadical, "--quiet", "--lrat", "--no-binary", "-t",
             str(args.timeout), str(cnf_path), str(lrat_path)],
            capture_output=True, text=True,
        )
        assert solve.returncode == 20, (
            site_pair, solve.returncode, solve.stdout, solve.stderr
        )

        check = subprocess.run(
            [args.lean, "--trust=0", "--error=hasSorry",
             "-DwarningAsError=true", "--run", args.checker,
             str(cnf_path), str(lrat_path)],
            capture_output=True, text=True,
        )
        assert check.returncode == 0, (site_pair, check.stdout, check.stderr)
        output = check.stdout.strip()
        match = re.search(r"(\d+) steps", output)
        assert match, output

        row = {
            "site_pair": list(site_pair),
            "variables": len(cnf.ids),
            "clauses": len(cnf.clauses),
            "cnf_sha256": cnf_sha,
            "lrat_sha256": hashlib.sha256(lrat_path.read_bytes()).hexdigest(),
            "lean_checker": output,
            "lrat_steps": int(match.group(1)),
            "status": "UNSAT",
        }
        manifest.append(row)
        print(f"{site_pair}: {output}; CNF {cnf_sha}", flush=True)

    (root / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print("PASS: all seven C7 x S4 site-pair orbits refuted and Lean-checked", flush=True)


if __name__ == "__main__":
    main()
