#!/usr/bin/env python3
"""Replay the exact one-repeated-primary, five-thin-coordinate marked-rank cases.

Each run checks one member of the finite covering family from
marked_rank_general85.py.  UNSAT is a necessary-condition exclusion only;
the analytic graph-to-model reduction remains a separate proof obligation.
"""
import argparse
import hashlib
import sys
import time

import marked_rank_general85 as model


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("b", type=int, help="number of retained positive p-order ranks")
    parser.add_argument("d", type=int, help="maximum graph grade")
    parser.add_argument("axes", help="six-character top-axis pattern")
    parser.add_argument("--timeout", type=int, default=600000, help="Z3 timeout in milliseconds")
    args = parser.parse_args()

    if args.b not in (1, 2, 3) or args.d not in range(4, 8):
        parser.error("require b in {1,2,3} and d in {4,5,6,7}")
    allowed = {"?" * 6} if args.b in (1, 2) else {"C" + "?" * 5, "S" + "?" * 5}
    if args.axes not in allowed:
        parser.error("axis pattern is not one of the retained-rank covering cases")
    if args.timeout <= 0:
        parser.error("timeout must be positive")

    started = time.monotonic()
    smt, names = model.build(args.b, args.d, args.axes, args.timeout, r=5)
    digest = hashlib.sha256(smt.encode("utf-8")).hexdigest()
    raw = model.solve(smt).strip()
    status = raw.splitlines()[0] if raw else ""
    print(
        f"case b={args.b} d={args.d} axes={args.axes} status={status} "
        f"smt_bytes={len(smt)} sha256={digest} "
        f"elapsed_seconds={time.monotonic() - started:.3f}",
        flush=True,
    )
    if status == "sat":
        print("SAT assignment for retained rank variables:")
        print(model.solve(smt + "(get-value (" + " ".join(names) + "))\n"), flush=True)
    if status != "unsat":
        print(raw, flush=True)
        sys.exit(1)


if __name__ == "__main__":
    main()
