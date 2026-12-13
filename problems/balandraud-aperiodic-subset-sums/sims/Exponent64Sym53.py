#!/usr/bin/env python3
"""Generate and run the 48 exponent-64 residual signed-support searches.

The search is the exponent-32 exact signed-support verifier with only its
fixed group-order/dimension buffers enlarged to cover M <= 2048 and cyclic
factors up to 64. No mathematical pruning rule is changed.
"""
from contextlib import redirect_stdout, redirect_stderr
from io import StringIO
from pathlib import Path
import json
import subprocess
import sys

from HigherPowerFast53 import run, census_args

HERE = Path(__file__).resolve().parent
EXPECTED = 48

def residuals():
    with redirect_stdout(StringIO()), redirect_stderr(StringIO()):
        bad = run(6, 22000)
    assert len(bad) == EXPECTED
    assert all(x[3][0] > 0 and x[2] <= 2048 for x in bad)
    return bad

def emit_matrix(all_profiles: bool, index: int):
    bad = residuals()
    chosen = bad if all_profiles else [bad[index]]
    entries = [
        {"index": i, "profile": repr(x), "args": census_args(x)}
        for i, x in enumerate(chosen)
    ]
    print(json.dumps({"include": entries}, separators=(",", ":")))

def generalized_source():
    src = (HERE / "Exponent32Sym53.cpp").read_text()
    replacements = [
        ("using BS=bitset<512>;", "using BS=bitset<2048>;"),
        ("int addtab[512][512],neg[512],ord[512],coords[512][5],cosid[512],binid[512],orbid[512],bincap[512];",
         "int addtab[2048][2048],neg[2048],ord[2048],coords[2048][8],cosid[2048],binid[2048],orbid[2048],bincap[2048];"),
        ("BS masklo[5][32],maskhi[5][32],FULL;", "BS masklo[8][64],maskhi[8][64],FULL;"),
        ("int slo[5][32],shi[5][32];", "int slo[8][64],shi[8][64];"),
        ("int orcnt[512],bincnt[512];", "int orcnt[2048],bincnt[2048];"),
        ("vector<int> pairidx(512,-1);", "vector<int> pairidx(2048,-1);"),
        ("vector<const Block*> bins[512],selected;", "vector<const Block*> bins[2048],selected;"),
        ("int bc[512]={},oc[512]={};", "int bc[2048]={},oc[2048]={};"),
        ("int bc[512]={};", "int bc[2048]={};"),
        ("vector<vector<int>> mult(M,vector<int>(32));", "vector<vector<int>> mult(M,vector<int>(64));"),
        ("for(int k=1;k<32;k++)", "for(int k=1;k<64;k++)"),
        ("assert(M<=512);", "assert(M<=2048);"),
    ]
    for old, new in replacements:
        if old not in src:
            raise RuntimeError("C++ source shape changed; missing replacement anchor: " + old)
        src = src.replace(old, new)
    if "bitset<512>" in src or "M<=512" in src or "coords[512][5]" in src:
        raise RuntimeError("incomplete group-order generalization")
    return src

def run_one(executable: str, profile: str, args_json: str):
    args = json.loads(args_json)
    result = subprocess.run([executable, *map(str, args)], text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    print("PROFILE", profile)
    print(result.stdout, end="")
    print(result.stderr, end="", file=sys.stderr)
    if result.returncode != 0 or "found=0" not in result.stdout:
        raise SystemExit("signed-support search did not certify profile: " + profile)
    print("CERTIFIED", profile)

if __name__ == "__main__":
    command = sys.argv[1]
    if command == "matrix":
        emit_matrix(sys.argv[2].lower() == "true", int(sys.argv[3]))
    elif command == "source":
        sys.stdout.write(generalized_source())
    elif command == "run":
        run_one(sys.argv[2], sys.argv[3], sys.argv[4])
    elif command == "check":
        src = generalized_source()
        print("PASS transformed source", len(src), "bytes")
        print("PASS residual profiles", len(residuals()))
    else:
        raise SystemExit("usage: matrix|source|run|check")
