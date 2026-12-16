#!/usr/bin/env python3
"""Exact one-order scan of the unresolved small-order b>=7 dual-server frontier.

A reported bad_b value means only that the existing exact inequalities do not
certify the target at that parameter; it is not a counterexample.
"""
import json
import sys

import residual_witness_agent23 as residual


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: scan_b7_small_orders_agent23.py ORDER")
    n = int(sys.argv[1])
    if not 12 <= n <= 40:
        raise SystemExit("ORDER must be in 12..40")
    result = residual.scan(n, n)
    print("EXACT_FRONTIER_RESULT " + json.dumps(
        {"order": n, "uncertified_b_ge_7": result[n]},
        sort_keys=True,
    ), flush=True)


if __name__ == "__main__":
    main()
