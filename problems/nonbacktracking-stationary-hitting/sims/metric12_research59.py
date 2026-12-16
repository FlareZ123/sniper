#!/usr/bin/env python3
"""D=12 exact metric-profile research driver, Agent 59.

The pinned D=22 source is reused only as a generic metric-profile engine.
This first revision exposes its parameterization and supports a baseline
D=12 run; no proof claim is made unless every exact assertion passes.
"""
from pathlib import Path
import argparse
import gzip
import hashlib

BASE_BLOB = "d138e6383bee81397039bb78a0ecec1456c7dc27"
BASE_NAME = "metric22_complete82.py.gz"

def git_blob_sha(data):
    return hashlib.sha1(f"blob {len(data)}\\0".encode() + data).hexdigest()

def load_source():
    raw = Path(__file__).with_name(BASE_NAME).read_bytes()
    actual = git_blob_sha(raw)
    if actual != BASE_BLOB:
        raise RuntimeError(f"pinned base blob mismatch: {actual}")
    return gzip.decompress(raw).decode("utf-8")

def inspect(src):
    print("base_blob", BASE_BLOB, "source_chars", len(src), "source_lines", len(src.splitlines()), flush=True)
    needles = ("D=22", "EPS=", "kappa=", "charge=", "sigma=", "def setup", "Pmax", "T1", "T2", "def cut_dp", "def profile", "assert ")
    for i, line in enumerate(src.splitlines(), 1):
        if any(n in line for n in needles):
            print(f"{i}: {line}", flush=True)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=("inspect", "baseline"), default="inspect")
    args = parser.parse_args()
    src = load_source()
    if args.mode == "inspect":
        inspect(src)
        return
    old = "D=22; B=2*D-2;"
    if src.count(old) != 1:
        raise RuntimeError(f"expected one base degree declaration, found {src.count(old)}")
    src = src.replace(old, "D=12; B=2*D-2;")
    print("baseline D=12: using unmodified D=22 profile parameters", flush=True)
    exec(compile(src, "metric12_baseline_from_metric22.py", "exec"), globals())

if __name__ == "__main__":
    main()
