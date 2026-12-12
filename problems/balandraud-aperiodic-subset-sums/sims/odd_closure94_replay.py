#!/usr/bin/env python3
"""Replay the exact mixed-odd closure certificates with assertions enabled.

Run from the repository checkout through scripts/replay_pinned_python.py.
The caller pins this wrapper and every C++/Python dependency by Git blob.
"""
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent


def run(command, *, timeout=600):
    result = subprocess.run(
        [str(x) for x in command],
        cwd=HERE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        timeout=timeout,
        check=False,
    )
    if result.returncode:
        print("COMMAND FAILED:", " ".join(map(str, command)), file=sys.stderr)
        print(result.stdout, file=sys.stderr)
        print(result.stderr, file=sys.stderr)
        raise SystemExit(result.returncode)
    return result


def compile_cpp(source, output):
    result = run(["g++", "-std=c++17", "-O3", source, "-o", output])
    if result.stdout or result.stderr:
        print(result.stdout, end="")
        print(result.stderr, end="")


with tempfile.TemporaryDirectory(prefix="odd-closure94-") as tmp:
    tmp = Path(tmp)

    closure = tmp / "odd_small_closure94"
    compile_cpp("odd_small_closure94.cpp", closure)
    closure_run = run([closure])
    closure_file = tmp / "closure-rows.txt"
    closure_file.write_text(closure_run.stdout, encoding="utf-8")
    asym_run = run([sys.executable, "odd_small_asym94.py", closure_file])
    assert "rows 2747 split bad 0" in asym_run.stdout
    assert "residual0" in closure_run.stderr
    assert "nonfaith residual0" in closure_run.stderr
    print("CLOSURE:", closure_run.stderr.strip())
    print("ASYMMETRIC SPLIT:", asym_run.stdout.strip())

    endrun = tmp / "odd_small_endrun94"
    compile_cpp("odd_small_endrun94.cpp", endrun)
    endrun_run = run([endrun])
    assert endrun_run.stdout.strip()
    assert all("aperbad0" in line for line in endrun_run.stdout.splitlines())
    print("ENDPOINT RUN CENSUS:")
    print(endrun_run.stdout.strip())

    tiny = tmp / "odd_small_tiny94"
    compile_cpp("odd_small_tiny94.cpp", tiny)
    tiny_run = run([tiny])
    assert tiny_run.stdout.strip()
    assert all("bad0" in line for line in tiny_run.stdout.splitlines())
    print("TINY ODD-ORDER CENSUS:")
    print(tiny_run.stdout.strip())

print("PASS: all pinned mixed-odd closure certificates replayed")
