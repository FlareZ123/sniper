#!/usr/bin/env python3
"""Independent checks supporting Agent29's finite deficit-two review.

No optimization is used.  A coefficient DP independently counts the small
incidence domain; literal support-cover enumeration checks the weight formula
including exterior overlap and the strengthened compact certificate generator.
Run from any working directory. Inputs are resolved relative to this file;
reviewed dependency blobs and the fixed certificate digest are checked first.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
from math import prod
from pathlib import Path
from random import Random
import hashlib
import json

SIMS = Path(__file__).resolve().parent
PROBLEM = SIMS.parent
REVIEWED_INPUTS = {
    "finite-extension-six-agent18.py": "175361562db20affe778588ffaa1726a1f6255ef",
    "strong-s-certificate-agent18.py": "18b84faab00038849de6939332252004af896f0b",
}
CERTIFICATE_SHA256 = "14a562c12eb5921fbeb3e5326116133346ff6e49302b2ee58ff4f9bd60ad6b36"


def verify_input_pins():
    for name, expected in REVIEWED_INPUTS.items():
        data = (SIMS / name).read_bytes()
        header = b"blob " + str(len(data)).encode("ascii") + b"\0"
        actual = hashlib.sha1(header + data).hexdigest()
        assert actual == expected, (name, "reviewed input changed", expected, actual)


verify_input_pins()


def load(name, path):
    spec = spec_from_file_location(name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


finite = load("finite_candidate", SIMS / "finite-extension-six-agent18.py")
compact = load("compact_candidate", SIMS / "strong-s-certificate-agent18.py")


def independent_minimal_covers(supports, target):
    relevant = [x for x in supports if x & target]
    result = {}
    for k in range(1, target.bit_count() + 1):
        for selected in combinations(relevant, k):
            union = twice = 0
            for support in selected:
                twice |= union & support
                union |= support
            if union & target == target and all(x & target & ~twice for x in selected):
                result[selected] = 1
    return result


def compact_cover_audit():
    cases = [(), (3,), (3, 5), (3, 5, 9), (3, 5, 9, 17), (3, 5, 6)]
    checked = 0
    for edges in cases:
        supports = tuple(x for x in range(1, 32)
                         if x.bit_count() == 1 or
                         (x.bit_count() == 2 and x not in edges) or
                         (x.bit_count() == 3 and (31 ^ x) in edges))
        for target in range(1, 32):
            own = independent_minimal_covers(supports, target)
            assert own == compact.polynomial(supports, target), (edges, target)
            checked += 1
    print("PASS independently enumerated compact support polynomials:", checked)


def incidence_coefficient_count(s):
    pairs = finite.allowed(s)
    t = F(1, s)
    threshold = F(finite.U(s), s**s)
    gs = [g for g in range(s + 1)
          if 1 - 2*finite.E1H + finite.exp_interval(-2 + g*t)[0] <= threshold]
    gmax = max(gs)
    # Coefficient of u^s x^X y^Y z^Z in the product over allowed row types
    # of (1-u*x^i*y^j*z^k)^(-1).  The zero row is included explicitly.
    row_types = [(x, y, z) for x, y, z in product(range(s+1), range(s+1), range(gmax+1))
                 if x + y + z <= s and (x+z, y+z) in pairs]
    dp = [defaultdict(int) for _ in range(s+1)]
    dp[0][(0, 0, 0)] = 1
    for x, y, z in row_types:
        for count in range(1, s+1):
            for (a, b, c), multiplicity in list(dp[count-1].items()):
                aa, bb, cc = a+x, b+y, c+z
                if aa <= s and bb <= s and cc <= gmax:
                    dp[count][(aa, bb, cc)] += multiplicity
    total = 0
    for g in gs:
        for x0, y0, z0 in product(range(s-g+1), range(s-g+1), range(g+1)):
            if (x0, 0) in pairs and (0, y0) in pairs and (z0, z0) in pairs:
                total += dp[s][(s-g-x0, s-g-y0, g-z0)]
    expected = {6: 5008, 7: 16108, 8: 39302}[s]
    assert total == expected, (s, total, expected)
    print("PASS independent coefficient count:", s, total, "allowed total overlaps", gs)


def literal_weight(s, bases, A, D):
    lists = bases + [A, D]
    multiplicities = Counter(sum(1 << i for i, row in enumerate(lists) if c in row)
                             for c in set.union(*lists))
    target = (1 << len(lists)) - 1
    covers = independent_minimal_covers(tuple(sorted(multiplicities)), target)
    return sum((F(prod(multiplicities[x] for x in C), s**len(C)) for C in covers), F())


def weight_audit():
    rng = Random(29)
    total = 0
    for s in range(2, 6):
        bases = [set(range(i*s, (i+1)*s)) for i in range(s)]
        internal = set.union(*bases)
        palette = list(range(s*s + 2*s))
        cases = [(set(bases[0]), set(bases[0])),
                 (set(range(s*s, s*s+s)), set(range(s*s, s*s+s))),
                 (set(range(s*s, s*s+s)), set(range(s*s+s, s*s+2*s)))]
        cases += [(set(rng.sample(palette, s)), set(rng.sample(palette, s))) for _ in range(40)]
        for A, D in cases:
            rows = tuple((len(B & (A-D)), len(B & (D-A)), len(B & A & D)) for B in bases)
            ext = (len((A-D)-internal), len((D-A)-internal), len((A&D)-internal))
            own = literal_weight(s, bases, A, D) * s**s
            assert own == finite.weight_scaled(s, ext, rows), (s, ext, rows, own)
            total += 1
    print("PASS independent literal support-cover weight checks:", total)


def compact_integer_replay():
    cert_path = PROBLEM / "certs/finite-threshold-compact-agent29.json"
    certificate_bytes = cert_path.read_bytes()
    assert hashlib.sha256(certificate_bytes).hexdigest() == CERTIFICATE_SHA256
    certificates = json.loads(certificate_bytes)
    for edges in [(), (3,), (3, 5), (3, 5, 9), (3, 5, 9, 17), (3, 5, 6)]:
        name = "S:" + ",".join(map(str, edges))
        objective, equations, inequalities = compact.setup(edges)
        denominator, eq_multipliers, ineq_multipliers = certificates[name]
        assert type(denominator) is int and denominator > 0
        assert len({q for q, h in eq_multipliers}) == len(eq_multipliers)
        assert len({q for q, h in ineq_multipliers}) == len(ineq_multipliers)
        residual = dict(enumerate(denominator*c for c in objective))
        constant = 0
        for q, h in eq_multipliers:
            assert isinstance(q, int) and isinstance(h, int) and 0 <= q < len(equations)
            if q == 0:
                constant += h
            for column, coefficient in equations[q]:
                residual[column] -= h*coefficient
        for q, h in ineq_multipliers:
            assert isinstance(q, int) and isinstance(h, int) and h >= 0 and 0 <= q < len(inequalities)
            for column, coefficient in inequalities[q]:
                residual[column] -= h*coefficient
        lower = F(constant + sum(v for v in residual.values() if v < 0), denominator)
        assert lower >= F(451, 1000), (name, lower)
        print("PASS independent integer residual accumulation:", name, lower)


if __name__ == "__main__":
    compact_cover_audit()
    for s in (6, 7, 8):
        incidence_coefficient_count(s)
    weight_audit()
    compact_integer_replay()
