#!/usr/bin/env python3
"""Strengthen Agent 110's four-primary retained-rank relaxation with additive traces.

The base relaxation assigns abstract equality colours to unordered eigenvalue
pairs. In an actual graph, each such trace is the sum of two distinct integer
adjacency eigenvalues. This wrapper replaces every abstract pair colour t_{a,b}
by lambda_a + lambda_b, with unbounded integer lambda_1,...,lambda_d constrained
only to be pairwise distinct.

This is a necessary-condition strengthening, not a graph construction. UNSAT
excludes the selected retained-rank class only conditional on the analytic
coverage and soundness of the base relaxation. SAT is only a model of necessary
conditions, not a counterexample. The principal eigenvalue is omitted because
nonzero Fourier blocks cannot contain it in a connected graph.
"""
import argparse
import hashlib
import re
import time

import four_marked_rank110 as base


def strengthen(smt: str, d: int) -> str:
    lines = []
    for line in smt.splitlines():
        # The base model's pair-colour variables are replaced by actual sums.
        if line.startswith("(set-logic "):
            continue
        if re.match(r"\(declare-fun t\d+_\d+ \(\)", line):
            continue
        line = line.replace("(_ BitVec 5)", "Int")
        line = re.sub(
            r"\bt(\d+)_(\d+)\b",
            lambda m: f"(+ lam_{m.group(1)} lam_{m.group(2)})",
            line,
        )
        lines.append(line)

    declarations = [f"(declare-fun lam_{i} () Int)" for i in range(1, d + 1)]
    distinct = "(assert (distinct " + " ".join(
        f"lam_{i}" for i in range(1, d + 1)
    ) + "))"
    strengthened = "\n".join(declarations + [distinct] + lines) + "\n"

    if re.search(r"\bt\d+_\d+\b", strengthened):
        raise RuntimeError("unreplaced abstract pair-trace variable")
    if "(_ BitVec 5)" in strengthened:
        raise RuntimeError("unexpected remaining 5-bit trace sort")
    return strengthened


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("d", type=int)
    parser.add_argument("ranks", help="four positive retained ranks, e.g. 1122")
    parser.add_argument("--timeout", type=int, default=360000)
    parser.add_argument("--dump")
    parser.add_argument("--model", action="store_true")
    args = parser.parse_args()

    e = tuple(map(int, args.ranks))
    if args.d not in (4, 5, 6) or len(e) != 4 or any(x not in (1, 2, 3) for x in e):
        raise SystemExit("expected d in {4,5,6} and four retained ranks in {1,2,3}")

    started = time.monotonic()
    smt, cells, _ = base.build(e, args.d, timeout=args.timeout)
    smt = strengthen(smt, args.d)
    digest = hashlib.sha256(smt.encode()).hexdigest()
    print(f"d={args.d} ranks={args.ranks} cells={cells} bytes={len(smt)} sha256={digest}", flush=True)

    if args.dump:
        with open(args.dump, "w", encoding="utf-8") as handle:
            handle.write(smt)

    output, version = base.solve(smt)
    status = output.splitlines()[0].strip() if output else "no-output"
    print(f"status={status} z3={version} elapsed={time.monotonic()-started:.3f}s", flush=True)
    if status == "sat" and args.model:
        model_output, _ = base.solve(smt.replace("(check-sat)", "(check-sat)\n(get-model)"))
        print(model_output, flush=True)
    elif status not in ("sat", "unsat", "unknown"):
        print(output, flush=True)


if __name__ == "__main__":
    main()
