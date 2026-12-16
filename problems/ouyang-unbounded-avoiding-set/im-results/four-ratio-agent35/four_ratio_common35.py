"""Frozen inputs and exact arithmetic shared by the Agent35 CI scripts."""
import hashlib
import itertools
import json
import math
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
SHARDS, CAP = 64, 10_000_000
ORDERS = list(range(54, 67)) + [70, 71]
PINS = {
    "four_ratio_edge35.cpp": "6a8f20faf113e9631d85935f93c8680826df90900e7b93505c7239f28aacb11e",
    "four_ratio35_remaining_cases.json": "83e2f33c124a0e196fee19d19987e82cdb34af284991d779dc20a3d212993489",
    "four_ratio35_remaining_cases.tsv": "7f8e45822f04d18289a880e711f8e4b2560b7e3ad1dfa3bbeee1e025ee31dfe2",
    "four_ratio35_54_pilot.log": "8225101adcb461a66aa6e7ce0dd292e5f9a9416399bd6ea57db0fc50e2313f66",
}
LINE = re.compile(r"(\d+) (\d+) (\d+) (\d+) (\d+) result=(SAT|UNSAT|UNKNOWN) nodes=(\d+) required_edges=(\d+) secs=([0-9.eE+-]+)")
BALANCED = tuple(v for v in itertools.product((-1, 0, 1), repeat=4) if sum(v) == 0)
assert len(BALANCED) == 19


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def inputs():
    for name, digest in PINS.items():
        assert sha(HERE/name) == digest, ("input digest", name)
    manifest = json.loads((HERE/"four_ratio35_remaining_cases.json").read_text())
    cases = manifest["cases"]
    assert len(cases) == 1229
    assert [r["order"] for r in manifest["orders"]] == ORDERS
    for i, row in enumerate(cases):
        assert row["id"] == i and row["surplus"] == row["order"]**2//729+1
    text = "".join(" ".join(map(str, [r["order"], *r["targets"]]))+"\n" for r in cases)
    assert text == (HERE/"four_ratio35_remaining_cases.tsv").read_text()
    assert cases[0] == dict(id=0, order=54, targets=[0,1,4,11], surplus=5)
    return manifest


def parse_case(text, case, cap=CAP):
    lines = text.splitlines()
    assert lines, (case["id"], "empty solver output")
    match = LINE.fullmatch(lines[0])
    assert match, (case["id"], "malformed solver line", lines[0])
    v = match.groups()
    assert int(v[0]) == case["order"] and list(map(int,v[1:5])) == case["targets"]
    result, nodes, required = v[5], int(v[6]), int(v[7])
    assert required == 4*(case["surplus"]+1)
    assert nodes >= 1
    assert nodes <= cap if result != "UNKNOWN" else nodes == cap+1
    if result != "SAT":
        assert len(lines) == 1, (case["id"], "extra solver output")
    return dict(id=case["id"], order=case["order"], targets=case["targets"],
                surplus=case["surplus"], result=result, nodes=nodes,
                required_edges=required, solver_seconds=float(v[8]), line=lines[0])


def middle_labels(s, n):
    return {b for a,b in itertools.permutations(s,2)
            if (c := (3*b-2*a)%n) in s and c not in (a,b)}


def coverage(manifest):
    """Rebuild all anchored central sets and their full affine orbits."""
    expected, reports = [], []
    for stored in manifest["orders"]:
        n = stored["order"]
        remaining = {(0,)+tail for tail in itertools.combinations(range(1,n),3)
                     if len({sum(a*b for a,b in zip(c,(0,)+tail))%n for c in BALANCED}) == 19}
        raw = len(remaining)
        units = [u for u in range(n) if math.gcd(u,n) == 1]
        order3, middles, hard = set(), set(), set()
        while remaining:
            s = min(remaining)
            orbit = {tuple(sorted(u*(t-a)%n for t in s)) for u in units for a in s}
            assert orbit <= remaining
            remaining.difference_update(orbit)
            if any(3*(a-b)%n == 0 for a,b in itertools.combinations(s,2)):
                order3.add(s)
            elif middle_labels(s,n):
                middles.add(s)
            else:
                hard.add(s)
        d = n*n//729+1
        assert d >= 5 and 129*d <= 13*n and 11*d+6 > n
        assert stored == dict(order=n, delta=d, central_sets=raw,
                              order3_orbits=[list(s) for s in sorted(order3)],
                              middle_orbits=[list(s) for s in sorted(middles)],
                              hard_orbits=len(hard))
        expected += [dict(order=n, targets=list(s), surplus=d) for s in sorted(hard)]
        reports.append(dict(order=n, surplus=d, central_sets=raw,
                            order3_excluded=len(order3), middle_excluded=len(middles),
                            hard_cases=len(hard)))
    for i, row in enumerate(expected):
        row["id"] = i
    assert expected == manifest["cases"]
    return reports
