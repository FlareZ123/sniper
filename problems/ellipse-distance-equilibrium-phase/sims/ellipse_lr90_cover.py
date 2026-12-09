#!/usr/bin/env python3
"""Exact dyadic missing-range cover of the corrected Agent75 LR certificates.

The original A75 proof covers [0,18/1024] and [4845/32768,4864/32768].
The independent worklist here covers the *gap* between these intervals.
Neither a failed box nor successful finite point checks imply a sign.
All PASS leaves must come from the pinned continuum checker.
"""
import argparse
import hashlib
import json
import math
from fractions import Fraction
from pathlib import Path
import subprocess
import sys
import time

# Common denominator; family endpoint 33/256 = 4224/32768.
DEN = 32768
LOW, SWITCH, HIGH = 576, 4224, 4845
PINS = {
    "family": "0e9a541602aa5b959a25380c0362f61c28343317",
    "minor": "7aa3860d24302f1f70ff4a7e8e83de54922d93cb",
}
NAMES = {
    "family": "ellipse_likelihood75_family.cpp",
    "minor": "ellipse_likelihood75_minor.cpp",
}
FLAGS = ["-std=c++17", "-O3", "-ffp-contract=off", "-fno-fast-math", "-frounding-math"]

def git_blob(data):
    return hashlib.sha1(("blob %d\0" % len(data)).encode() + data).hexdigest()

def worklist():
    # 114 family slabs of width 1/1024. Ordinary chart width <= 16/32768.
    return ([("family", a, a+32) for a in range(LOW, SWITCH, 32)]
            + [("minor", a, min(a+16, HIGH)) for a in range(SWITCH, HIGH, 16)])

def groups(count):
    work = worklist()
    assert 1 <= count <= len(work)
    return [work[i::count] for i in range(count)]

def command(exe, mode, a, b, n):
    assert LOW <= a < b <= HIGH
    if mode == "family":
        assert b <= SWITCH
        lo, hi = a / DEN, b / DEN
        assert Fraction(lo) == Fraction(a, DEN)
        assert Fraction(hi) == Fraction(b, DEN)
        return [str(exe), str(n), lo.hex(), hi.hex(), "4", "2"]
    assert mode == "minor" and a >= SWITCH
    H = b / DEN
    L = Fraction(a, b)
    lo = float(L)
    if Fraction(lo) > L:
        lo = math.nextafter(lo, -math.inf)
    assert Fraction(H) == Fraction(b, DEN)
    assert Fraction(lo)*Fraction(H) <= Fraction(a, DEN)
    assert Fraction(lo) > 0
    return [str(exe), H.hex(), str(n), lo.hex(), "1", "4", "2", "16", "32"]

def run_group(group, count, directory, source_dir, timeout):
    directory.mkdir(parents=True, exist_ok=True)
    compiler = subprocess.check_output(["g++", "--version"], text=True).splitlines()[0]
    exes = {}
    manifest = {"denominator": DEN, "group": group, "groups": count,
                "pins": PINS, "compiler": compiler, "flags": FLAGS,
                "attempts": [], "leaves": []}
    filename = directory / ("group-%03d.json" % group)
    def save():
        filename.write_text(json.dumps(manifest, indent=2)+"\n")
    for mode in {mode for mode, _, _ in groups(count)[group]}:
        source = source_dir / NAMES[mode]
        assert git_blob(source.read_bytes()) == PINS[mode], source
        exe = (directory / mode).resolve()
        subprocess.run(["g++", *FLAGS, str(source), "-o", str(exe)], check=True)
        exes[mode] = exe
    def check(mode, a, b, n):
        args = command(exes[mode], mode, a, b, n)
        start = time.monotonic()
        try:
            p = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, timeout=timeout)
            rc, output = p.returncode, p.stdout
        except subprocess.TimeoutExpired as e:
            rc, output = 124, (e.stdout or b"").decode("utf-8", "replace")
        success = rc == 0 and any(line.startswith("PASS ") for line in output.splitlines())
        attempt = {"mode": mode, "a": a, "b": b, "n": n, "args": args[1:],
                   "returncode": rc, "pass": success, "seconds": time.monotonic()-start,
                   "output": output}
        manifest["attempts"].append(attempt)
        if success:
            manifest["leaves"].append(len(manifest["attempts"])-1)
        save()
        print(mode, a, b, n, "PASS" if success else "FAIL", round(attempt["seconds"], 2), flush=True)
        return success
    def solve(mode, a, b, depth=0):
        if check(mode, a, b, 256):
            return True
        if b-a > 1 and depth < 2:
            mid = (a+b)//2
            left = solve(mode, a, mid, depth+1)
            right = solve(mode, mid, b, depth+1)
            return left and right
        if check(mode, a, b, 512):
            return True
        if b-a > 1 and depth < 4:
            mid = (a+b)//2
            left = solve(mode, a, mid, depth+1)
            right = solve(mode, mid, b, depth+1)
            return left and right
        return False
    ok = True
    for mode, a, b in groups(count)[group]:
        ok = solve(mode, a, b) and ok
    manifest["all_group_slabs_pass"] = ok
    save()
    return ok

def validate(paths, count):
    expected = groups(count)
    seen = set()
    all_intervals = []
    issues = []
    for path in paths:
        d = json.loads(path.read_text())
        g = d["group"]
        assert d["groups"] == count and d["denominator"] == DEN
        assert d["pins"] == PINS and d["flags"] == FLAGS
        assert 0 <= g < count and g not in seen
        seen.add(g)
        intervals = []
        for i in d["leaves"]:
            a = d["attempts"][i]
            assert a["returncode"] == 0 and a["pass"] is True
            assert any(line.startswith("PASS ") for line in a["output"].splitlines())
            mode, lo, hi, n = a["mode"], a["a"], a["b"], a["n"]
            assert n in (256, 512)
            assert any(mode == m and x <= lo < hi <= y for m,x,y in expected[g])
            assert a["args"] == command(Path(mode), mode, lo, hi, n)[1:]
            intervals.append((lo, hi))
        all_intervals.extend(intervals)
    # Check every target interval by integer arithmetic, even if a group failed.
    right = LOW
    gaps = []
    for a,b in sorted(all_intervals):
        if a > right:
            gaps.append((right, a))
        right = max(right, b)
    if right < HIGH:
        gaps.append((right, HIGH))
    result = {"denominator": DEN, "required": [LOW,HIGH], "groups": count,
              "groups_seen": sorted(seen), "accepted_leaves": len(all_intervals),
              "gaps": gaps, "missing_groups": sorted(set(range(count))-seen),
              "pins": PINS, "complete": not gaps and len(seen)==count}
    print(json.dumps(result, indent=2))
    return result["complete"]

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--groups", type=int, default=24)
    parser.add_argument("--group", type=int)
    parser.add_argument("--output", type=Path, default=Path("lr-cover"))
    parser.add_argument("--source", type=Path, default=Path(__file__).parent)
    parser.add_argument("--timeout", type=int, default=300)
    parser.add_argument("--plan", action="store_true")
    parser.add_argument("--validate", type=Path)
    args = parser.parse_args()
    assert 1 <= args.groups <= 64
    if args.plan:
        print(json.dumps({"group": list(range(args.groups))}))
        return 0
    if args.validate:
        return 0 if validate(sorted(args.validate.glob("**/group-*.json")),args.groups) else 1
    assert args.group is not None and 0 <= args.group < args.groups
    return 0 if run_group(args.group,args.groups,args.output,args.source,args.timeout) else 1

if __name__ == "__main__":
    sys.exit(main())
