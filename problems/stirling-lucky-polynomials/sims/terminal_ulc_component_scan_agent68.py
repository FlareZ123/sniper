#!/usr/bin/env python3
"""Exact reverse-recurrence scan of terminal-state ULC through a chosen order.

Finite experimental evidence only; not an all-order proof.
Run: python3 terminal_ulc_component_scan_agent68.py --max-order 13
"""
from argparse import ArgumentParser
from collections import Counter
from functools import lru_cache
from math import comb

def admissible(state):
    return all(value <= rank for rank, value in enumerate(state, 1))

@lru_cache(maxsize=None)
def defect_polynomial(state):
    if not state:
        return (1,)
    out = list(defect_polynomial(state[:-1]))
    maximum = state[-1]
    for value, multiplicity in Counter(state).items():
        if multiplicity < 2:
            continue
        parent = list(state)
        parent.remove(value)
        parent.remove(value)
        parent = tuple(parent)
        if not admissible(parent):
            continue
        for appended in range(maximum, len(state)):
            child = tuple(sorted(parent + (appended,)))
            coefficients = defect_polynomial(child)
            if len(out) < len(coefficients) + 1:
                out.extend([0] * (len(coefficients) + 1 - len(out)))
            for defect, coefficient in enumerate(coefficients):
                out[defect + 1] += (multiplicity - 1) * coefficient
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return tuple(out)

def terminal_states(order, previous=1, prefix=()):
    if len(prefix) == order:
        yield prefix
        return
    rank = len(prefix) + 1
    for value in range(previous, rank + 1):
        yield from terminal_states(order, value, prefix + (value,))

def scan(order):
    state_count = inequality_count = 0
    failures = []
    min_slack = min_irred_slack = None
    min_witness = min_irred_witness = None
    for state in terminal_states(order):
        state_count += 1
        components = sum(value == rank for rank, value in enumerate(state, 1))
        degree = order - components
        coefficients = defect_polynomial(state)
        for d in range(1, degree):
            b0 = coefficients[d - 1] if d - 1 < len(coefficients) else 0
            b1 = coefficients[d] if d < len(coefficients) else 0
            b2 = coefficients[d + 1] if d + 1 < len(coefficients) else 0
            lhs = b1 * b1 * comb(degree, d - 1) * comb(degree, d + 1)
            rhs = b0 * b2 * comb(degree, d) ** 2
            slack = lhs - rhs
            inequality_count += 1
            if slack < 0 and len(failures) < 3:
                failures.append((state, d, b0, b1, b2, lhs, rhs))
            if b0 > 0 and b1 > 0 and b2 > 0:
                witness = (state, d, b0, b1, b2, lhs, rhs)
                if min_slack is None or slack < min_slack:
                    min_slack, min_witness = slack, witness
                if components == 1 and (min_irred_slack is None or slack < min_irred_slack):
                    min_irred_slack, min_irred_witness = slack, witness
    return state_count, inequality_count, min_slack, min_witness, min_irred_slack, min_irred_witness, failures

def main():
    parser = ArgumentParser()
    parser.add_argument("--max-order", type=int, default=13)
    args = parser.parse_args()
    for order in range(1, args.max_order + 1):
        count, checks, slack, witness, irred_slack, irred_witness, failures = scan(order)
        print(f"n={order} states={count} inequalities={checks} failures={len(failures)} min_positive_slack={slack}")
        if irred_witness is not None:
            print(f"  irreducible_min_slack={irred_slack} witness={irred_witness}")
        if failures:
            print("first_failure=", failures[0])
            break

if __name__ == "__main__":
    main()
