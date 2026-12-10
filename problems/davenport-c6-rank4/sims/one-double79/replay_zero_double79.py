#!/usr/bin/env python3
"""Replay A79's zero-double exclusion, with exact range and output checks.

All computations are deterministic and finite. The largest stage is the
relative-basis screen. Requires GNU C++17 and Python 3; no external data.
"""
import argparse
import concurrent.futures
import hashlib
import pathlib
import re
import subprocess

HERE = pathlib.Path(__file__).resolve().parent
P = argparse.ArgumentParser()
P.add_argument("--jobs", type=int, default=4)
P.add_argument("--out", type=pathlib.Path, default=pathlib.Path("zero79-replay"))
args = P.parse_args()
out = args.out.resolve()
out.mkdir(parents=True, exist_ok=True)
assert args.jobs >= 1

sources = {
    "basis": "BasisPairs79.cpp",
    "simple": "BasisSimpleAny79.cpp",
    "mixed": "BasisNonbasis79.cpp",
    "basisext": "BasisExtensionAny79.cpp",
    "planes": "ThreePlanes79.cpp",
    "abstract": "AbstractRows79.cpp",
    "rank3": "RankThreePairs79.cpp",
    "rank3ext": "RankThreeExtend79.cpp",
    "puncture": "PunctureZeroDouble79.cpp",
    "domains": "PairDomainsZero79.cpp",
    "meet": "MeetPairs79.cpp",
}
for name, src in sources.items():
    subprocess.run(["g++", "-O3", "-march=native", "-std=c++17",
                    str(HERE / src), "-o", str(out / name)], check=True)

def run(name, argv, target, logfile):
    p = subprocess.run([str(out / name), *map(str, argv)], check=True,
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    target.write_bytes(p.stdout)
    logfile.write_bytes(p.stderr)
    return p.stderr.decode()

def sha(path, expect):
    got = hashlib.sha256(path.read_bytes()).hexdigest()
    assert got == expect, (path, got, expect)

def census(name, types, expect_count, expect_live, digest):
    d = out / (name + "-ranges")
    d.mkdir(exist_ok=True)
    jobs = [(i, lo, lo + 104) for i in range(types)
            for lo in range(1, 625, 104)]
    def task(j):
        i, lo, hi = j
        return run(name, j, d / f"{i}_{lo}.surv", d / f"{i}_{lo}.log")
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as ex:
        logs = list(ex.map(task, jobs))
    count = sum(int(re.search(r"\bcanonical (\d+)", s)[1]) for s in logs)
    live = sum(int(re.search(r"\blive (\d+)", s)[1]) for s in logs)
    assert (count, live) == (expect_count, expect_live), (name, count, live)
    rows = []
    for i, lo, hi in jobs:
        rows.extend(tuple(map(int, line.split())) for line in
                    (d / f"{i}_{lo}.surv").read_text().splitlines())
    assert len(rows) == live
    rows.sort(key=lambda t: (t[0], t[2], t[3], t[4]))
    dest = out / (name + ".txt")
    dest.write_text("".join(" ".join(map(str, r)) + "\n" for r in rows))
    sha(dest, digest)
    print(name, "ranges", len(jobs), "canonical", count, "live", live, flush=True)
    return dest

b = census("basis", 68, 1219900068, 302,
           "ae7c57972bc0c182917d0c3d0a06cb3f85dd55eacf4a46399bd612e63b9c2b54")
s = run("simple", [b], out/"basis-check.labels", out/"basis-check.log")
assert "Z 741725 inconsistent 707174 allCzero 34551 nonzeroC 0" in s
m = census("mixed", 68, 333159203, 6543,
           "35a5e001af3469ff67ab98eafc491c8ec457bdad9199cf514f9c1ad8e70dad3b")
s = run("basisext", [m], out/"mixed-check.labels", out/"mixed-check.log")
assert "Z 1072847 rank 1072847 equations 8 C 8 rows 8 G1 0" in s
assert (out/"mixed-check.labels").stat().st_size == 0
s = run("planes", [], out/"planes.surv", out/"planes.log")
assert "triples 4022880 G2 4502 G3 0" in s
d = out/"abstract-cases"
d.mkdir(exist_ok=True)
for p, n in [("223", 45), ("233", 1170), ("333", 14202)]:
    s = run("abstract", list(p), d/(p+".surv"), d/(p+".log"))
    assert f"G4 {n} ranks" in s
    assert len((d/(p+".surv")).read_text().splitlines()) == n
r = census("rank3", 16, 274801515, 53187,
           "3da87d2299aa4b711a6332e44607b45eda9440d326c0839534d768d8351e9c94")
lab = out/"rank3.labels"
s = run("rank3ext", [r, d, -1, 1], lab, out/"rank3ext.log")
assert "totalZ 2338393 Z 2338393" in s and "centered 35671 labels 19529" in s
sha(lab, "66f929d8273bc75e8e928755f922501b8b6a8e5445e7f2ede45dbba3fb343cb8")
dom = out/"punctured.txt"
s = run("puncture", [lab], dom, out/"puncture.log")
assert "raw 19529 canonical 710" in s and "lowrank orbit instances 0" in s
sha(dom, "526f94f35058f49f485af8a88f91724841c1c2eb64417ad064fefb2e3d2c44f5")
pair = out/"pairdomains.txt"
s = run("domains", [dom, 0, 710], pair, out/"pairdomains.log")
assert "cases 710 domain 14345 interp 14345 tests 25403 typepass 25401" in s
sha(pair, "da2edf53087578d90693331cc746683eeaa1ee143c0759e9587ea93c0622f0ad")
ranges = [(0, 178), (178, 356), (356, 534), (534, 710)]
def meet(j):
    lo, hi = j
    s = run("meet", [pair, lo, hi], out/f"meet-{lo}.log", out/f"meet-{lo}.summary")
    return int(re.search(r"\bjoins (\d+)", s)[1]), int(re.search(r"\bterminal (\d+)", s)[1])
with concurrent.futures.ThreadPoolExecutor(args.jobs) as ex:
    counts = list(ex.map(meet, ranges))
assert sum(x for x, y in counts) == 21568694
assert sum(y for x, y in counts) == 0
print("PASS: all 710 zero-double cases excluded; 21568694 compatible joins, zero survivors")
