#!/usr/bin/env python3
"""Strengthen Agent 110's four-primary retained-rank relaxation with additive traces.

The base relaxation assigns abstract equality colours to unordered eigenvalue
pairs. In an actual graph, each such trace is the sum of two distinct integer
adjacency eigenvalues. This wrapper replaces every pair colour t_{a,b} for
1 <= a <= b <= d by lambda_a + lambda_b, with unbounded integer lambda_i
constrained only to be pairwise distinct.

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
        # Keep unused dummy pair colours (labels > d) unconstrained as Ints.
        # Remove only the pair colours corresponding to actual eigenvalues.
        declaration = re.match(r"\(declare-fun t(\d+)_(\d+) \(\)", line)
        if declaration:
            a, b = int(declaration.group(1)), int(declaration.group(2))
            if a <= d and b <= d:
                continue
        if line.startswith("(set-logic "):
            continue
        line = line.replace("(_ BitVec 5)", "Int")

        def replace_pair(match):
            a, b = int(match.group(1)), int(match.group(2))
            if a <= d and b <= d:
                return f"(+ lam_{a} lam_{b})"
            return match.group(0)

        line = re.sub(r"\bt(\d+)_(\d+)\b", replace_pair, line)
        lines.append(line)

    declarations = ["(set-option :produce-models true)"]
    declarations += [f"(declare-fun lam_{i} () Int)" for i in range(1, d + 1)]
    declarations.append("(assert (distinct " + " ".join(
        f"lam_{i}" for i in range(1, d + 1)
    ) + "))")
    strengthened = "\n".join(declarations + lines) + "\n"

    for a in range(1, d + 1):
        for b in range(a, d + 1):
            if re.search(rf"\bt{a}_{b}\b", strengthened):
                raise RuntimeError(f"unreplaced actual pair-trace variable t{a}_{b}")
    if "(_ BitVec 5)" in strengthened:
        raise RuntimeError("unexpected remaining 5-bit trace sort")
    return strengthened


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=("axes", "cover", "singles"))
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
    smt, cells, _ = base.build(e, args.d, args.kind, timeout=args.timeout)
    smt = strengthen(smt, args.d)
    digest = hashlib.sha256(smt.encode()).hexdigest()
    print(f"kind={args.kind} d={args.d} ranks={args.ranks} cells={cells} bytes={len(smt)} sha256={digest}", flush=True)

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
