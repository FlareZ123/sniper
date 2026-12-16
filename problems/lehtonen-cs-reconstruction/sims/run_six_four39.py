"""Reproduce the provisional k=6 max-weight-four cylinder cover.

The output directory is supplied by replay_pinned_python.py; all generated
executables and certificates stay outside the clean research checkout.
"""
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
OUT = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
OUT.mkdir(parents=True, exist_ok=True)

def run(args, *, cwd=HERE):
    print("+", " ".join(map(str, args)), flush=True)
    subprocess.run(list(map(str, args)), cwd=cwd, check=True)

generator = OUT / "weighted_orbitcert39_rank"
verifier = OUT / "weighted_orbitverify39_rank"
run(["g++", "-O3", "-std=c++17", HERE / "weighted_orbitcert39_rank.cpp", "-o", generator])
run(["g++", "-O3", "-std=c++17", HERE / "weighted_orbitverify39_rank.cpp", "-o", verifier])
certificate = OUT / "k6-four-certificate.json"
run([sys.executable, HERE / "check_six_four39.py", generator, verifier, certificate])
print("CERTIFICATE", certificate, flush=True)
