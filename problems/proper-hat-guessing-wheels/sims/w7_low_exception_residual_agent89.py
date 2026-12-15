#!/usr/bin/env python3
"""Reproduce the ten unresolved 14-incidence W7 triple-pattern cases.

The previous exhaustive 76-case run (49455319370) produced 66 independently
Lean-checked UNSAT LRAT certificates and ten 35-second timeouts. This driver
isolates precisely those ten cases; it does not silently expand the target set.
"""
import argparse
from w7_low_exception_triples_agent89 import bit, cases, name, N
from w7_triple_patterns_agent89 import make, verify

HARD = (
    "000-003-006",
    "000-003-012",
    "000-003-024",
    "001-002-006",
    "001-002-012",
    "001-002-024",
    "001-002-048",
    "001-002-065",
    "001-002-068",
    "001-002-096",
)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--list", action="store_true")
    parser.add_argument("case", nargs="?")
    parser.add_argument("cnf", nargs="?")
    parser.add_argument("--verify", nargs=2, metavar=("LOG", "JSON"))
    args = parser.parse_args()

    catalog = {name(t): t for t in cases()}
    assert len(catalog) == 76, f"expected 76 orbit representatives, got {len(catalog)}"
    assert len(set(HARD)) == 10
    assert set(HARD) <= catalog.keys(), "residual case absent from complete orbit catalogue"

    if args.list:
        for case in HARD:
            print(case)
        return

    if args.case not in HARD:
        raise SystemExit(f"case must be one of the ten recorded residuals: {args.case}")
    pattern = catalog[args.case]
    exceptions = tuple({i for i in range(N) if bit(mask, i)} for mask in pattern)
    sizes = tuple(sorted(len(e) for e in exceptions))
    assert sizes in ((0, 2, 2), (1, 1, 2)), (args.case, sizes)

    formula = make(exceptions)
    if args.cnf:
        formula.write(args.cnf)
    print(args.case, [sorted(e) for e in exceptions],
          len(formula.ids), len(formula.clauses))
    if args.verify:
        verify(formula, exceptions, *args.verify)

if __name__ == "__main__":
    main()
