#!/usr/bin/env python3
"""Replay two complete fixed-support C2/two-default exclusions.

Only the two literal eight-mask families are used; no support census is rerun.
Requires Python 3 and a C++17 g++ compiler. Errors and timeouts are failures.
"""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
import c2_patterns_agent101 as generator


HERE = Path(__file__).resolve().parent
LEDGER = json.loads((HERE / "two_supports_d2_certificate_agent101.json").read_text())


def run(argv, *, stdin=None, stdout=None, timeout=1800):
    result = subprocess.run(argv, stdin=stdin, stdout=stdout,
                            stderr=subprocess.PIPE, timeout=timeout, check=True)
    lines = result.stderr.decode().splitlines()
    if lines:
        print(lines[-1], flush=True)
    return result


def check(path):
    raw = path.read_bytes()
    actual = {"lines": len(raw.splitlines()), "sha256": hashlib.sha256(raw).hexdigest()}
    assert actual == LEDGER[path.name], (path.name, actual, LEDGER[path.name])


def main():
    families = {record["support_index"]: tuple(record["support_masks"])
                for record in LEDGER["families"]}
    assert tuple(families) == (322, 327)
    with tempfile.TemporaryDirectory(prefix="wiesner-two-supports-d2-") as name:
        tmp = Path(name)
        source = tmp / "two_supports_d2_complete_input.txt"
        first = tmp / "two_supports_d2_stage1_survivors.txt"
        second_input = tmp / "two_supports_d2_stage2_input.txt"
        second = tmp / "two_supports_d2_stage2_results.txt"
        with source.open("w") as out:
            for index, support in families.items():
                count = 0
                for u in sorted(generator.patterns(support)):
                    if sum(row == (1,) * 8 for row in u) != 2:
                        continue
                    generator.check(support, u)
                    fields = (index, *support, *(v for row in u for v in row))
                    out.write(" ".join(map(str, fields)) + "\n")
                    count += 1
                record = next(r for r in LEDGER["families"] if r["support_index"] == index)
                assert count == record["complete_patterns"]
        check(source)
        for stem in ("c2_default_bound_agent101", "c2_marked_row_bound_agent101"):
            run(["g++", "-O3", "-std=c++17", str(HERE / (stem + ".cpp")),
                 "-o", str(tmp / stem)], timeout=120)
        with source.open("rb") as inp, first.open("wb") as out:
            run([str(tmp / "c2_default_bound_agent101")], stdin=inp, stdout=out)
        check(first)
        with second_input.open("w") as out:
            for line in first.read_text().splitlines():
                fields = list(map(int, line.split()))
                assert len(fields) == 90 and fields[0] in families and fields[1] <= 12
                out.write(" ".join(map(str, (fields[0], *families[fields[0]], *fields[2:]))) + "\n")
        check(second_input)
        with second_input.open("rb") as inp, second.open("wb") as out:
            run([str(tmp / "c2_marked_row_bound_agent101"), "--all-targets"],
                stdin=inp, stdout=out)
        check(second)
        rows = [list(map(int, line.split())) for line in second.read_text().splitlines()]
        assert all(len(row) == 91 and row[0] in families for row in rows)
        for record in LEDGER["families"]:
            selected = [row for row in rows if row[0] == record["support_index"]]
            assert len(selected) == record["stage1_survivors"]
            assert sum(row[1] <= 12 for row in selected) == record["surviving_patterns"] == 0
        print(json.dumps({
            "status": "PASS", "support_indices": list(families),
            "scope": "M309 C2 exactly two defaults for the two stated literal families",
            "complete_patterns": LEDGER[source.name]["lines"],
            "stage1_survivors": len(rows), "stage2_excluded": len(rows),
            "surviving_patterns": 0,
        }, sort_keys=True))


if __name__ == "__main__":
    main()
