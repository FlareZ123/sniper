#!/usr/bin/env python3
"""Reproduce the Agent 81 order-19 low-domination CEGAR/LRAT certificates."""
import argparse
import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROFILE = HERE / "trace_profiles81.py"
BASEGEN = HERE / "trace_tree81.py"
CEGAR_CPP = HERE / "trace_tree_cegar81.cpp"
REBUILDER = HERE / "rebuild_tree81.py"
CHECKER = HERE.parent / "CheckNGCNF53.lean"
CONFIG = HERE / "order19-low-trace-agent81.json"


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def run_logged(args, log, expected=None, cwd=None):
    with open(log, "wb") as out:
        p = subprocess.run(args, cwd=cwd, stdout=out, stderr=subprocess.STDOUT)
    if expected is not None and p.returncode != expected:
        raise RuntimeError(f"{args[0]} returned {p.returncode}, expected {expected}; see {log}")
    return p.returncode


def replay(name, case, outroot):
    outdir = outroot / name
    outdir.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=f"replay-{name}-") as td:
        work = Path(td)
        profiles = work / "profiles.json"
        base = work / "base.cnf"
        witness = work / "witnesses.txt"
        final = work / "final.cnf"
        rebuilt = work / "final-rebuilt.cnf"
        proof = work / "proof.lratb"
        profile_log = work / "profile-generator.log"
        base_log = work / "base-generator.log"
        cegar_log = work / "cegar.log"
        rebuild_log = work / "witness-rebuild.log"
        cadical_log = work / "cadical.log"
        lean_log = work / "lean.log"

        with open(profiles, "wb") as f, open(profile_log, "wb") as err:
            subprocess.run(
                [sys.executable, str(PROFILE), str(case["d"]), *map(str, case["shape"])],
                cwd=HERE, check=True, stdout=f, stderr=err
            )
        if len(json.loads(profiles.read_text(encoding="utf-8"))) != case["profile_count"]:
            raise RuntimeError(f"{name}: profile count mismatch")

        run_logged(
            [sys.executable, str(BASEGEN), str(case["d"]), str(base),
             *map(str, case["shape"]), "--profiles", str(profiles)],
            base_log, expected=0, cwd=HERE
        )
        if sha256(base) != case["base_sha256"]:
            raise RuntimeError(f"{name}: base CNF SHA-256 mismatch")

        lean = Path(shutil.which("lean")).resolve()
        lib = lean.parents[1] / "lib"
        solver = work / "trace_tree_cegar81"
        run_logged(
            ["g++", "-O3", "-std=c++17", str(CEGAR_CPP),
             str(lib / "lean" / "libcadical.a"), str(lib / "libc++.a"),
             str(lib / "libc++abi.a"), "-o", str(solver)],
            work / "compile.log", expected=0, cwd=HERE
        )
        run_logged(
            [str(solver), str(case["d"]), str(base), str(witness), str(final), "512"],
            cegar_log, expected=0, cwd=HERE
        )
        witness_count = len(witness.read_text(encoding="ascii").splitlines())
        if witness_count == 0:
            raise RuntimeError(f"{name}: CEGAR produced no witnesses")

        run_logged(
            [sys.executable, str(REBUILDER), str(case["d"]), str(base), str(witness), str(rebuilt)],
            rebuild_log, expected=0, cwd=HERE
        )
        if sha256(final) != sha256(rebuilt):
            raise RuntimeError(f"{name}: independent witness rebuild differs from CEGAR CNF")
        header = final.open(encoding="ascii").readline().split()
        if int(header[2]) <= 0 or int(header[3]) <= 0:
            raise RuntimeError(f"{name}: malformed final CNF header")

        run_logged(
            ["cadical", "--lrat", "--binary", str(final), str(proof)],
            cadical_log, expected=20, cwd=HERE
        )
        proof_hash = sha256(proof)
        run_logged(
            ["lean", "--run", str(CHECKER), str(final), str(proof)],
            lean_log, expected=0, cwd=HERE
        )
        lean_output = lean_log.read_text(encoding="utf-8")
        if "Lean LRAT.check = true" not in lean_output:
            raise RuntimeError(f"{name}: Lean did not accept the LRAT proof")

        for src, dst in (
            (profiles, "profiles.json"), (base, "base.cnf"), (witness, "witnesses.txt"),
            (final, "final.cnf"), (proof, "proof.lratb"),
            (profile_log, "profile-generator.log"), (base_log, "base-generator.log"),
            (work / "compile.log", "compile.log"), (cegar_log, "cegar.log"),
            (rebuild_log, "witness-rebuild.log"), (cadical_log, "cadical.log"),
            (lean_log, "lean.log")
        ):
            shutil.copy2(src, outdir / dst)

        summary = {
            "case": name,
            "profile_count": case["profile_count"],
            "witness_count": witness_count,
            "base_sha256": sha256(base),
            "final_sha256": sha256(final),
            "proof_sha256": proof_hash,
            "variables": int(header[2]),
            "clauses": int(header[3]),
            "lean": "true",
            "lean_output": lean_output.strip().splitlines()[-2:],
        }
        (outdir / "verified.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
        print(json.dumps(summary, sort_keys=True))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--case", default="all")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()
    config = json.loads(CONFIG.read_text(encoding="utf-8"))
    names = list(config["cases"]) if args.case == "all" else [args.case]
    outroot = Path(args.output).resolve()
    outroot.mkdir(parents=True, exist_ok=True)
    for name in names:
        if name not in config["cases"]:
            raise RuntimeError(f"unknown case {name}")
        replay(name, config["cases"][name], outroot)


if __name__ == "__main__":
    main()
