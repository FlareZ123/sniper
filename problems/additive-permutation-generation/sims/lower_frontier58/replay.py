"""Exact certificate replay. SMT only proposes lemmas; Lean and RUP check them."""
import argparse
import concurrent.futures as cf
import json
import pathlib
import re
import subprocess
import sys

from frontier_model import build_near, CASES

BASE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(BASE.parent / "three_gap58"))
from theory import cert, genlean, Z3
from rup import CNF


def thin(C, lemmas):
    z = Z3()
    raw = "\n".join(
        ["(set-option :produce-unsat-cores true)", "(set-option :timeout 60000)"]
        + [f"(declare-const u{i} Bool)" for i in range(len(C.atoms))]
        + [f"(declare-const {name} Bool)" for name in C.props]
        + ["(assert " + C.fmt(formula) + ")" for formula in C.base]
        + [
            f"(assert (! {C.fmt(formula)} :named thm_{i}))"
            for i, formula in enumerate(lemmas)
        ]
        + ["(check-sat)"]
    )
    status = z.eval(raw)
    if status != "unsat":
        raise RuntimeError("Boolean core " + status)
    core = sorted(
        set(map(int, re.findall(r"\bthm_(\d+)\b", z.eval("(get-unsat-core)"))))
    )
    z.close()
    answer = [lemmas[i] for i in core]
    z = Z3()
    if z.eval(C.sat_raw(answer)) != "unsat":
        raise RuntimeError("Thinned Boolean core is not UNSAT")
    z.close()
    print(f"theory lemmas {len(lemmas)} -> {len(answer)}", flush=True)
    return answer


def check_arithmetic(lean_file, lean, expected):
    """Kernel-check each arithmetic tautology separately.

    Boolean validity is checked independently by the RUP-only LRAT verifier.
    Splitting avoids one oversized monolithic Lean elaboration.
    """
    source = lean_file.read_text()
    marker = "theorem boolean_unsat"
    if marker not in source:
        raise RuntimeError("Generated Lean file lacks boolean_unsat marker")
    header = source[: source.index(marker)]
    start = source.find("theorem arith0 ")
    end = source.find("theorem contradiction ")
    if start < 0 or end < 0 or end < start:
        raise RuntimeError("Generated Lean file lacks arithmetic proof block")
    body = source[start:end]
    declarations = re.findall(
        r"^theorem arith\d+ .*?(?=^theorem arith\d+ |\Z)",
        body,
        flags=re.M | re.S,
    )
    if "".join(declarations) != body or len(declarations) != expected:
        raise RuntimeError(
            f"Arithmetic declaration parse mismatch: {len(declarations)} != {expected}"
        )
    names = [
        re.match(r"theorem (arith\d+) ", declaration)[1]
        for declaration in declarations
    ]
    if names != [f"arith{i}" for i in range(expected)]:
        raise RuntimeError("Arithmetic theorem names are not consecutive")
    namespace_match = re.search(r"^namespace (\w+)\s*$", header, re.M)
    if not namespace_match:
        raise RuntimeError("Could not identify generated Lean namespace")
    namespace = namespace_match.group(1)
    chunks = lean_file.parent / (lean_file.stem + "-chunks")
    chunks.mkdir(exist_ok=True)
    jobs = []
    for i in range(0, expected, 24):
        part = chunks / f"part{i // 24:03}.lean"
        selected = declarations[i : i + 24]
        part.write_text(
            header
            + "".join(selected)
            + "".join(f"#print axioms {name}\n" for name in names[i : i + 24])
            + "end "
            + namespace
            + "\n"
        )
        jobs.append((part, len(selected)))

    def check(job):
        part, count = job
        result = subprocess.run(
            [lean, str(part)], capture_output=True, text=True, timeout=300
        )
        log = result.stdout + result.stderr
        part.with_suffix(".log").write_text(log)
        axioms = re.findall(r"depends on axioms: \[(.*?)\]", log, re.S)
        no_axioms = log.count("does not depend on any axioms")
        allowed = {"propext", "Classical.choice", "Quot.sound"}
        good = all(set(x.strip() for x in item.split(",")) <= allowed for item in axioms)
        if (
            result.returncode
            or not good
            or len(axioms) + no_axioms != count
            or "sorryAx" in log
            or "error:" in log
        ):
            raise RuntimeError(f"{part.name} arithmetic replay failed: {log[-4000:]}")
        print(f"{part.name} PASS {count}", flush=True)
        return count

    with cf.ThreadPoolExecutor(max_workers=2) as pool:
        checked = sum(pool.map(check, jobs))
    if checked != expected:
        raise RuntimeError(f"Only {checked} of {expected} arithmetic proofs checked")
    print("ALL ARITHMETIC PASS", checked, flush=True)


def run(shape, output, lean, cadical):
    case, choice = CASES[shape]
    model = build_near(case, 0, den=6, choice=choice)
    indices = json.loads((BASE / "cores.json").read_text())[shape]
    if len(indices) != len(set(indices)) or not all(
        0 <= i < len(model.constraints) for i in indices
    ):
        raise RuntimeError("Invalid or duplicate core indices")

    z = Z3()
    if z.eval(model.script(timeout=60000, inds=indices)) != "unsat":
        raise RuntimeError("Pinned unflattened integer core is not UNSAT")
    z.close()

    data = model.certificate_input(indices)
    (output / (shape + "-input.json")).write_text(json.dumps(data))
    C, lemmas = cert(data)
    lemmas = thin(C, lemmas)
    cnf = CNF(C, lemmas)
    lrat = cnf.solve(cadical)
    _, additions = cnf.replay(lrat, False)
    (output / (shape + ".cnf")).write_text(cnf.dimacs())
    (output / (shape + ".lrat")).write_text(lrat)
    obj = {
        "ints": C.ints,
        "props": C.props,
        "atoms": [[[key, int(value)] for key, value in atom] for atom in C.atoms],
        "base": C.base,
        "lemmas": lemmas,
    }
    (output / (shape + ".json")).write_text(
        json.dumps(obj, separators=(",", ":"))
    )
    lean_file = output / (shape + ".lean")
    lean_file.write_text(genlean(C, lemmas, "b" + shape))
    check_arithmetic(lean_file, lean, len(lemmas))
    print(
        f"{shape} PASS core={len(indices)} atoms={len(C.atoms)} "
        f"theory={len(lemmas)} CNF={len(cnf.clauses)} RUP={additions}",
        flush=True,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--shape", choices=sorted(CASES), required=True)
    parser.add_argument("--out", required=True)
    parser.add_argument("--lean", default="lean")
    parser.add_argument("--cadical", default="cadical")
    args = parser.parse_args()
    output = pathlib.Path(args.out).resolve()
    output.mkdir(parents=True, exist_ok=True)
    run(args.shape, output, args.lean, args.cadical)
