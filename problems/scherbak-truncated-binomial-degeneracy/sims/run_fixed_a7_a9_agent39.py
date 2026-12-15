#!/usr/bin/env python3
"""Independent exact replay of the finite a=7,8,9 rank-three residual.

Adapts the two separately written A94/A39 modular implementations to
b<7a and c<5(a+b-1). Each chosen prime is checked across every p-adic
residue class by the generator and independently reconstructed verifier.
"""
from pathlib import Path
import hashlib
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
SOURCES = {
    "a4_sieve_agent94.cpp": "5ad3827748c753d4298293234b67b85fd7b2bde0",
    "verify_a4_sieve_agent94.cpp": "5531420a4477725e9e644e954352ae3c07d7a63d",
}
EXPECTED = {
    7: {"pairs": 5781, "sha256": "f49f29f44b5c2a1a3a28f4d249c93f7092bd4a321325473188badea974edae63",
        "attempts": 7960, "maxp": 277, "maxtries": 8, "ordinary": 25629, "lift": 1400, "removed": 5000},
    8: {"pairs": 7614, "sha256": "838956d1b7c5fc6107ac9c274cec6589e92da89c87e74030d1820c659fef472b",
        "attempts": 10778, "maxp": 311, "maxtries": 9, "ordinary": 36161, "lift": 810, "removed": 4380},
    9: {"pairs": 9699, "sha256": "9feeb74216bc7e9efe5c27b06e554368860503ffe9ae97512751588334ef57ea",
        "attempts": 13555, "maxp": 359, "maxtries": 10, "ordinary": 46708, "lift": 2641, "removed": 8452},
}


def blob_sha(data: bytes) -> str:
    return hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()


def pairs(a):
    for b in range(a + 1, 7 * a):
        for c in range(b + 1, 5 * (a + b - 1)):
            yield b, c


def adapt(source, a):
    data = (HERE / source).read_bytes()
    assert blob_sha(data) == SOURCES[source], f"pinned source changed: {source}"
    text = data.decode()
    text = text.replace("const int a=4;", f"const int a={a};")
    text = text.replace(
        "for(int c=b+1;c<9*b&&c*(b-a)<5*b*(b-1);c++)",
        "for(int c=b+1;c<5*(a+b-1);c++)",
    )
    if source == "a4_sieve_agent94.cpp":
        old = "int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):99,maxp=argc>3?atoi(argv[3]):2000;assert(5<=lo&&lo<=hi&&hi<=99&&maxp<=2000);"
        new = f"int lo=argc>1?atoi(argv[1]):{a+1},hi=argc>2?atoi(argv[2]):{7*a-1},maxp=argc>3?atoi(argv[3]):2000;assert({a+1}<=lo&&lo<=hi&&hi<={7*a-1}&&maxp<=2000);"
    else:
        old = "int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):99;assert(5<=lo&&lo<=hi&&hi<=99);"
        new = f"int lo=argc>1?atoi(argv[1]):{a+1},hi=argc>2?atoi(argv[2]):{7*a-1};assert({a+1}<=lo&&lo<=hi&&hi<={7*a-1});"
        text = text.replace("if(lo==5&&hi==99)assert(rows==21351);", "")
    assert old in text, f"unmatched source adapter for {source}"
    text = text.replace(old, new)
    assert f"const int a={a};" in text
    assert "c<9*b&&c*(b-a)<5*b*(b-1)" not in text
    assert "c<5*(a+b-1)" in text
    return text


def run_one(a):
    expected = list(pairs(a))
    spec = EXPECTED[a]
    assert len(expected) == spec["pairs"]
    assert max(c for _, c in expected) < 2000
    with tempfile.TemporaryDirectory(prefix=f"scherbak-a{a}-") as tmp:
        tmp = Path(tmp)
        for key, source in (("gen", "a4_sieve_agent94.cpp"),
                            ("verify", "verify_a4_sieve_agent94.cpp")):
            cpp = tmp / f"{key}.cpp"
            cpp.write_text(adapt(source, a))
            subprocess.run(
                ["g++", "-O3", "-Wall", "-Wextra", "-Werror",
                 "-std=c++17", str(cpp), "-o", str(tmp / key)],
                check=True,
            )
        lo, hi = a + 1, 7 * a - 1
        csv = tmp / f"a{a}.csv"
        log = tmp / f"a{a}.generator.log"
        with csv.open("wb") as out, log.open("wb") as err:
            subprocess.run([str(tmp / "gen"), str(lo), str(hi), "2000"],
                           stdout=out, stderr=err, check=True)
        rows = [line.split(",") for line in csv.read_text().splitlines()]
        assert len(rows) == len(expected), (a, len(rows), len(expected))
        for (b, c), row in zip(expected, rows):
            assert len(row) == 4 and tuple(map(int, row[:2])) == (b, c), (a, b, c, row)
            p, attempts = map(int, row[2:])
            assert p > c and p <= 2000 and attempts >= 1
        with csv.open("rb") as data:
            verified = subprocess.run(
                [str(tmp / "verify"), str(lo), str(hi)],
                stdin=data, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                check=True,
            )
        digest = hashlib.sha256(csv.read_bytes()).hexdigest()
        summary_line = log.read_text().splitlines()[-1]
        summary = re.fullmatch(
            r"TOTAL closed=(\d+) missed=(\d+) attempts=(\d+) maxp=(\d+) maxtries=(\d+)",
            summary_line,
        )
        assert summary, (a, summary_line)
        closed, missed, attempts, maxp, maxtries = map(int, summary.groups())
        assert (closed, missed, attempts, maxp, maxtries) == (
            spec["pairs"], 0, spec["attempts"], spec["maxp"], spec["maxtries"]
        ), (a, closed, missed, attempts, maxp, maxtries)
        verify_line = verified.stdout.decode().strip()
        checked = re.fullmatch(
            r"PASS rows=(\d+) ordinary residues=(\d+) negative lift rows=(\d+) removed multiplicities=(\d+) maxp=(\d+)",
            verify_line,
        )
        assert checked, (a, verify_line)
        vrows, ordinary, lift, removed, verified_maxp = map(int, checked.groups())
        assert (vrows, ordinary, lift, removed, verified_maxp) == (
            spec["pairs"], spec["ordinary"], spec["lift"], spec["removed"], spec["maxp"]
        ), (a, vrows, ordinary, lift, removed, verified_maxp)
        assert digest == spec["sha256"], (a, digest, spec["sha256"])
        print(f"a={a}: pairs={len(expected)} sha256={digest}", flush=True)
        print(summary_line, flush=True)
        print(verify_line, flush=True)


def main():
    for a in (7, 8, 9):
        run_one(a)
    print("PASS: 23,094 exact index pairs independently verified", flush=True)


if __name__ == "__main__":
    main()
