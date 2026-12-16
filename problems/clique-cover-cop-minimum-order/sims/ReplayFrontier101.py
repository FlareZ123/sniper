#!/usr/bin/env python3
"""Regenerate selected TSV cases and check LRAT proofs without storing the traces.

Use Linux, Python 3.12, CaDiCaL 2.1.2 and the compiled StreamLRAT38
checker. Unpack the two generator archives for d-prefixed cases.
Example in sims: python3 ReplayFrontier101.py k332 k443
"""
import argparse
import csv
import hashlib
import os
from pathlib import Path
import re
import select
import shlex
import subprocess as sp
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parent
RECEIPT = ROOT.parent / "im-results" / "frontier101.tsv"
SUPPORTED = {"mask_hitting38.py", "full_strength101.py", "oriented101.py",
             "frontier101.py", "Pivot101.py", "Tight101.py", "Double101.py"}


def require(test, message):
    if not test:
        raise RuntimeError(message)


def verify(row, checker, solver, generate_only):
    name = row["case"]
    args = shlex.split(row["generator_args"])
    require(args[0] in SUPPORTED, f"{name}: unknown generator")
    with tempfile.TemporaryDirectory(prefix="frontier101-") as work:
        cnf = Path(work) / "input.cnf"
        fifo = Path(work) / "proof.lrat"
        sp.run([sys.executable, ROOT / args[0], *args[1:], cnf], check=True, cwd=ROOT)
        with cnf.open("rb") as f:
            require(hashlib.file_digest(f, "sha256").hexdigest() == row["sha256_cnf"],
                    f"{name}: different input bytes")
        with cnf.open("r") as f:
            require(f.readline().split() == ["p", "cnf", row["vars"], row["clauses"]],
                    f"{name}: different dimensions")
        if generate_only:
            print(name, "matching input only", flush=True)
            return
        os.mkfifo(fifo)
        digest = hashlib.sha256()
        fd = os.open(fifo, os.O_RDONLY | os.O_NONBLOCK)
        try:
            with sp.Popen([checker, cnf, "/dev/stdin"], stdin=sp.PIPE,
                          stdout=sp.PIPE) as lean, sp.Popen(
                    [solver, "--lrat", "--no-binary", cnf, fifo],
                    stdout=sp.DEVNULL) as sat:
                try:
                    # Nonblocking FIFO also handles an early solver failure.
                    # Hash the complete proof even if Lean stops at the empty clause.
                    send = True
                    while True:
                        if not select.select([fd], [], [], .25)[0] and sat.poll() is None:
                            continue
                        try:
                            part = os.read(fd, 262144)
                        except BlockingIOError:
                            continue
                        if not part:
                            if sat.poll() is not None:
                                break
                            time.sleep(.02)
                            continue
                        digest.update(part)
                        if send:
                            try:
                                lean.stdin.write(part)
                            except BrokenPipeError:
                                send = False
                    try:
                        lean.stdin.close()
                    except BrokenPipeError:
                        pass
                    output = lean.stdout.read().decode().strip()
                    require(sat.wait() == 20, f"{name}: solver did not prove UNSAT")
                    require(lean.wait() == 0, f"{name}: checker rejected the trace")
                finally:
                    for proc in (sat, lean):
                        if proc.poll() is None:
                            proc.kill()
        finally:
            os.close(fd)
        require(digest.hexdigest() == row["sha256_lrat"], f"{name}: different proof bytes")
        expected = (row["clauses"], row["checked_actions"], row["bytes_read"])
        match = re.fullmatch(r"Lean proof-carrying RUP checker: UNSAT; clauses=(\d+) "
                             r"actions=(\d+) bytesRead=(\d+)", output)
        require(match and match.groups() == expected, f"{name}: unexpected report {output!r}")
        print(name, "verified", output, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("cases", nargs="*")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--inputs-only", action="store_true")
    parser.add_argument("--receipt", type=Path, default=RECEIPT)
    parser.add_argument("--checker", default=ROOT / "check", type=Path)
    parser.add_argument("--solver", default="cadical")
    args = parser.parse_args()
    with args.receipt.open() as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    data = {r["case"]: r for r in rows}
    require(rows and len(data) == len(rows), "empty receipt or duplicate case")
    if args.all == bool(args.cases) or any(k not in data for k in args.cases):
        parser.error("select --all or one or more case names from " + ", ".join(data))
    for k in data if args.all else args.cases:
        verify(data[k], args.checker.resolve(), args.solver, args.inputs_only)


if __name__ == "__main__":
    main()
