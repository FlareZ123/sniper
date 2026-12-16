#!/usr/bin/env python3
"""Independent exact reconstruction of the physical order-30 certificates.

No author verifier is imported. Forms are sparse dictionaries on semantic
variables; rank is checked over Q by integer row elimination, not modulo a
prime. The only imported mathematical data are the pinned literal sources.
Run with python3 -S. This verifies finite linear algebra; the accompanying
review supplies the graph/cut and real-number soundness arguments.
"""
from collections import Counter
from fractions import Fraction
from functools import reduce
from hashlib import sha256
from itertools import combinations, combinations_with_replacement
from math import gcd
from pathlib import Path
import argparse
import json
import re

HERE = Path(__file__).resolve().parent
CELLS = tuple(range(1, 16))
FULL = (1 << 15) - 1
CANON = tuple(("u", a) for a in CELLS) + tuple(("m", a) for a in CELLS) + tuple(
    ("w", a, b) for a, b in combinations(CELLS, 2))
# A different elimination ordering from the author checker.
COLUMNS = tuple(reversed(CANON))
ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def clean(f):
    return {v: c for v, c in f.items() if c}


def combine(terms):
    out = Counter()
    for scalar, form in terms:
        require(type(scalar) is int, "noninteger coefficient")
        for variable, coefficient in form.items():
            out[variable] += scalar * coefficient
    return clean(out)


def selected(code):
    return frozenset(a for a in CELLS if code & (1 << (a - 1)))


def encode(cells):
    return sum(1 << (a - 1) for a in cells)


def size_form(cells):
    return {("u", a): 1 for a in cells}


def mass_form(cells):
    return {("m", a): 1 for a in cells}


def cut_form(cells):
    return {("w", a, b): 1 for a, b in combinations(CELLS, 2)
            if (a in cells) != (b in cells)}


N = size_form(CELLS)
M = mass_form(CELLS)
STARS = tuple(frozenset(a for a in CELLS if a & (1 << i)) for i in range(4))
TIGHT = tuple(combine([(1, cut_form(s)), (-1, mass_form(s))]) for s in STARS)
MASS_EQUALITY = combine([(5, M), (-2, N)])
KNOWN = list(STARS)
KNOWN += [frozenset(CELLS) - STARS[i] - STARS[j] for i, j in combinations(range(4), 2)]
KNOWN += [STARS[i] | (STARS[j] & STARS[k]) for i in range(4)
          for j, k in combinations([q for q in range(4) if q != i], 2)]
HIGH = tuple(a for a in CELLS if a.bit_count() >= 3)
KNOWN += [frozenset(HIGH)]


def cut_row(kind, code):
    s = selected(code)
    require(kind in (0, 1, 2), "cut row kind")
    if kind == 2:
        return combine([(1, N), (-2, size_form(s))])
    return combine([(2, cut_form(s)), (-2, size_form(s) if kind == 0 else mass_form(s))])


def evaluate(form, values):
    return sum(c * values[v] for v, c in form.items())


def reconstruct(source, prior):
    text = source.decode()
    dictionary = json.loads(re.search(r"def cutDict : Array Nat := #(\[[^\n]+\])", text)[1])
    preorder = json.loads(re.search(r"def preorder : List Int := (\[[^\n]+\])", text)[1])
    packed = re.findall(r'"([A-Za-z0-9+/]+)"', text.split("def packedRows : List String := [")[1].split("\n]")[0])
    require(len(packed) == 49, "49 source leaves")
    cursor = iter(preorder)
    paths = {}
    branches = 0

    def tree(path):
        nonlocal branches
        token = next(cursor)
        if token < 0:
            leaf = -token - 1
            require(leaf not in paths and 0 <= leaf < 49, "unique leaf")
            paths[leaf] = path
        else:
            require(0 < token < FULL, "proper split")
            branches += 1
            tree(path + [selected(token)])
            tree(path + [selected(FULL - token)])
    tree([])
    require(next(cursor, None) is None and set(paths) == set(range(49)) and branches == 48,
            "complete cut/complement decision tree")
    require(len(prior) == 13 and len({x[0] for x in prior}) == 13, "prior case uniqueness")
    prior = {x[0]: x[1:] for x in prior}
    faces = {}
    strict = []
    excluded = []
    inequalities = 0
    for leaf, word in enumerate(packed):
        require(len(word) >= 12 and len(word) % 4 == 0, "packed row length")
        numbers = [64 * ALPHABET.index(word[j]) + ALPHABET.index(word[j+1])
                   for j in range(0, len(word), 2)]
        denominator, bound = numbers[:2]
        equality_weights = numbers[2:6]
        terms = [(index % 3, dictionary[index // 3], weight)
                 for index, weight in zip(numbers[6::2], numbers[7::2])]
        def admissible(code):
            return 0 < code < FULL and any(selected(code) <= s for s in KNOWN + paths[leaf])
        require(denominator > 0 and 5*bound >= 4*denominator, "source objective")
        require(all(weight > 0 and admissible(code) for kind, code, weight in terms), "source row admissibility")
        rows = [cut_row(kind, code) for kind, code, weight in terms]
        slack = combine([(2*denominator, M), (-bound, N)] +
                        [(-weight, row) for row, (_, _, weight) in zip(rows, terms)] +
                        [(2*w, row) for w, row in zip(equality_weights, TIGHT)])
        require(all(c >= 0 for c in slack.values()), "source coefficient inequality")
        inequalities += len(CANON)
        if 5*bound > 4*denominator:
            strict.append(leaf)
            require(leaf not in prior, "strict leaf unexpectedly retained")
            continue
        kind, *certificates = prior[leaf]
        raw = list(TIGHT) + rows + [MASS_EQUALITY]
        zero_variables = set(slack)
        face = raw + [{v: 1} for v in CANON if v in zero_variables]
        require(kind in ("empty", "divisible") and len(certificates) == (1 if kind == "empty" else 2), "prior target coverage")
        for sign, (den, positive, equalities) in zip((1, -1), certificates):
            require(type(den) is int and den > 0, "prior denominator")
            require(all(type(w) is int and w > 0 and admissible(s) for t, s, w in positive), "prior positive rows")
            require(all(0 <= j < len(raw) and type(w) is int for j, w in equalities), "prior equality index")
            target = combine([(-1, N)]) if kind == "empty" else combine([(15*sign, {("u", 1): 1}), (-2*sign, N)])
            positive_rows = [cut_row(t, s) for t, s, w in positive]
            remainder = combine([(den, target)] + [(-w, r) for (t, s, w), r in zip(positive, positive_rows)] +
                                [(-w, raw[j]) for j, w in equalities])
            require(all(v in zero_variables or c >= 0 for v, c in remainder.items()), "prior Farkas coefficients")
            if kind == "divisible":
                # Both target signs vanish. Every positive row and live positive
                # residual coordinate therefore vanishes separately.
                face += positive_rows
                face += [{v: 1} for v in CANON if v not in zero_variables and remainder.get(v, 0) > 0]
        if kind == "empty":
            excluded.append(leaf)
        else:
            faces[leaf] = face
    require(len(strict) == 36 and sorted(excluded) == [32,33,34,35,36,37,38,39,42], "equality exclusions")
    require(sorted(faces) == [41,44,46,48], "four equality faces")
    return faces, {"source_branches": branches, "source_leaves": 49,
                   "source_coefficient_checks": inequalities, "strict_leaves": len(strict),
                   "prior_excluded_leaves": excluded}


def indexed_combination(rows, terms):
    require(all(type(j) is int and 0 <= j < len(rows) and type(w) is int for j, w in terms), "linear combination index")
    return combine((w, rows[j]) for j, w in terms)


def rational_rank(forms):
    """Integer elimination, dividing only exact common row factors."""
    matrix = [[f.get(v, 0) for v in COLUMNS] for f in forms]
    rank = 0
    for column in range(len(COLUMNS)):
        candidates = [i for i in range(rank, len(matrix)) if matrix[i][column]]
        if not candidates:
            continue
        pivot = min(candidates, key=lambda i: abs(matrix[i][column]))
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        a = matrix[rank][column]
        for i in range(rank+1, len(matrix)):
            b = matrix[i][column]
            if not b:
                continue
            divisor = gcd(a, b)
            new = [(a//divisor)*x - (b//divisor)*y for x, y in zip(matrix[i], matrix[rank])]
            common = reduce(gcd, new, 0)
            matrix[i] = [x//common for x in new] if common else new
        rank += 1
    return rank


def physical(face, high):
    sizes = {a: 4 if a.bit_count() == 1 else 2 if a.bit_count() == 2 else high.count(a) for a in CELLS}
    require(sum(sizes.values()) == 30, "physical order")
    nonempty = [a for a in CELLS if sizes[a]]
    rows = []
    for bits in range(1, 1 << len(nonempty)):
        cells = [a for j, a in enumerate(nonempty) if bits & (1 << j)]
        if sum(sizes[a] for a in cells) <= 15:
            rows.extend([cut_row(0, encode(cells)), cut_row(1, encode(cells))])
    equations = list(face) + [{("u", a): 1} for a in CELLS]
    rhs = [0]*len(face) + [sizes[a] for a in CELLS]
    for v in CANON:
        if v[0] == "m" and sizes[v[1]] == 0 or v[0] == "w" and (sizes[v[1]] == 0 or sizes[v[2]] == 0):
            equations.append({v: 1}); rhs.append(0)
    return rows, equations, rhs, sizes


def dual(certificate, rows, equations, rhs, target=None, value=0):
    denominator = certificate["denominator"]
    require(type(denominator) is int and denominator > 0, "positive denominator")
    require(all(w > 0 for j, w in certificate["inequalities"]), "positive cut multipliers")
    lhs = combine([(1, indexed_combination(rows, certificate["inequalities"])),
                   (1, indexed_combination(equations, certificate["equalities"]))])
    constant = sum(w*rhs[j] for j, w in certificate["equalities"])
    if target is None:
        require(constant > 0 and all(c <= 0 for c in lhs.values()), "physical infeasibility certificate")
    else:
        difference = combine([(denominator, target), (-1, lhs)])
        require(constant == denominator*value and all(c >= 0 for c in difference.values()), "physical coordinate bound")


def verify(base):
    source = (base/"formal/CheegerFourSharpDirector.lean").read_bytes()
    prior_bytes = (base/"sims/cheeger-equality-duals-agent57.json").read_bytes()
    certificate_bytes = (base/"sims/equality-quotient-order30-director.json").read_bytes()
    require(sha256(source).hexdigest() == "b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14", "frozen source")
    require(sha256(certificate_bytes).hexdigest() == "096e895ba7e574040c573f820ab91b17b1615eb5c55c473f801dcf4446dc20d2", "frozen new certificate")
    data = json.loads(certificate_bytes)
    require(data["source_sha256"] == sha256(source).hexdigest() and data["prior_duals_sha256"] == sha256(prior_bytes).hexdigest(), "input linkage")
    faces, report = reconstruct(source, json.loads(prior_bytes))
    shape_count = 0
    require([r["leaf"] for r in data["shape"]] == sorted(faces), "shape leaves")
    for block in data["shape"]:
        targets = [(str(a), combine([(15, {("u", a): 1}), (-(2 if a.bit_count() == 1 else 1), N)]))
                   for a in CELLS if a.bit_count() <= 2]
        targets.append(("high", combine([(15, size_form(HIGH)), (-1, N)])))
        require(len(block["certificates"]) == len(targets), "shape target coverage")
        for cert, (name, target) in zip(block["certificates"], targets):
            require(cert["target"] == name and type(cert["denominator"]) is int and cert["denominator"] > 0, "shape label")
            require(indexed_combination(faces[block["leaf"]], cert["equalities"]) == combine([(cert["denominator"], target)]), "shape identity")
            shape_count += 1
    expected = [(leaf, high) for leaf in sorted(faces) for high in combinations_with_replacement(HIGH, 2)]
    require([(r["leaf"], tuple(r["high"])) for r in data["cases"]] == expected, "all 60 physical cases")
    exclusions = 0
    ranks = []
    free = [("w", 9, 15), ("w", 10, 15), ("w", 12, 15)]
    for case in data["cases"]:
        rows, equations, rhs, sizes = physical(faces[case["leaf"]], case["high"])
        if case["kind"] == "excluded":
            dual(case["certificate"], rows, equations, rhs)
            exclusions += 1
            continue
        require(case["kind"] == "quotient" and case["high"] == [15,15] and case["leaf"] in (41,46,48), "quotient survivor")
        require([(tuple(c["variable"]), c["sign"]) for c in case["certificates"]] ==
                [((2,v[1],v[2]), s) for v in free for s in (1,-1)], "six signed bounds")
        for c, (v, sign) in zip(case["certificates"], [(v,s) for v in free for s in (1,-1)]):
            dual(c["certificate"], rows, equations, rhs, {v:sign}, 2*sign)
        rank = rational_rank(equations + [{v:1} for v in free])
        require(rank == 135, "rank over Q")
        ranks.append([case["leaf"], rank])
        values = {}
        for v in CANON:
            if v[0] == "u": values[v] = sizes[v[1]]
            elif v[0] == "m": values[v] = 12 if v[1] == 15 else 0
            else:
                a, b = v[1:]
                values[v] = 2 if (a.bit_count() == 1 and b.bit_count() == 2 and a & b == a) or (a.bit_count() == 2 and b == 15) else 0
        require(all(evaluate(e, values) == b for e,b in zip(equations, rhs)), "unique vector equations")
        require(all(evaluate(r, values) >= 0 for r in rows), "unique vector union cuts")
    require(exclusions == 57 and len(ranks) == 3, "physical totals")
    report.update(shape_identities=shape_count, physical_cases=len(expected), physical_exclusions=exclusions,
                  signed_bounds=18, rational_ranks=ranks,
                  source_sha256=sha256(source).hexdigest(), prior_sha256=sha256(prior_bytes).hexdigest(),
                  certificate_sha256=sha256(certificate_bytes).hexdigest())
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", type=Path, default=HERE.parent)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    report = verify(args.base)
    print("PASS", json.dumps(report, sort_keys=True))
    if args.output:
        args.output.write_text(json.dumps(report, indent=2, sort_keys=True)+"\n")
