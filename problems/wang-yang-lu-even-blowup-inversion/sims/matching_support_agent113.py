#!/usr/bin/env python3
"""Inject the polarity-correct exact pair-sum matching obstruction into A142.

For a minimum-rank symmetric B, the graph ij iff e_i+e_j is in col(B)
is a matching. In B=Z U^T + U Z^T + Z C Z^T, col(B)=span(Z,U); modulo
col(Z), pair membership is q(e_i+e_j) in span(q(U)).

The Tseitin variable e_l is exactly [Y[l] == target]. In particular the
matching literal for a target bit 1 is +Y, and for a target bit 0 is -Y.
"""
from __future__ import annotations

import argparse
from pathlib import Path

ANCHOR = "if(s.save){ofstream f(cnf);"

INJECTION = r"""
 // Exact support-matching cut: the pair-sum edges in col(B)=span(Z,U)
 // cannot share a vertex for a minimum-rank backward matrix.
 // Y[l] is q(U*l), and c.qmap sends a vector to its quotient modulo col(Z).
 int member[17][17] = {};
 for (int i=0; i<c.n; ++i) for (int j=i+1; j<c.n; ++j) {
   int target = c.qmap[(1u<<i) ^ (1u<<j)];
   if (target == 0) { member[i][j] = -1; continue; } // always in span(Z)
   int m = s.var(); member[i][j] = m;
   vector<int> some;
   some.push_back(-m);
   for (int l=1; l<16; ++l) {
     int e = s.var();
     some.push_back(e);
     vector<int> all_match;
     all_match.push_back(e);
     for (int bit=0; bit<c.D; ++bit) {
       // Literal true precisely when Y[l][bit] equals target[bit].
       int match = ((target>>bit)&1) ? Y[l][bit] : -Y[l][bit];
       s.clause({-e, match});       // equality indicator implies every bit matches
       all_match.push_back(-match); // otherwise this bit witnesses mismatch
     }
     s.clause(all_match);           // all bits match implies equality indicator
     s.clause({-e, m});             // equality implies membership
   }
   s.clause(some);                  // membership implies one of the 15 nonzero labels
 }
 // For every triple i<j<k, the edges ij and ik may not both be in col(B).
 // If one pair-sum is already in col(Z), its membership is constant true.
 for (int i=0; i<c.n; ++i) for (int j=i+1; j<c.n; ++j)
   for (int k=j+1; k<c.n; ++k) {
     int a = member[i][j], b = member[i][k];
     if (a == -1 && b == -1) s.clause({});
     else if (a == -1) s.clause({-b});
     else if (b == -1) s.clause({-a});
     else s.clause({-a,-b});
   }
"""


def matching_literal(target_bit: int, variable: int) -> int:
    """Signed SAT literal true exactly when variable equals target_bit."""
    return variable if target_bit else -variable


def indicator_cnf_holds(target: int, y: int, e: int, width: int = 4) -> bool:
    """Evaluate the emitted e iff (y == target) clauses on a truth assignment."""
    matches = [bool((y >> bit) & 1) == bool((target >> bit) & 1)
               for bit in range(width)]
    return all((not bool(e)) or match for match in matches) and \
        (bool(e) or any(not match for match in matches))


def selftest() -> None:
    for target in range(16):
        for y in range(16):
            for e in (0, 1):
                assert indicator_cnf_holds(target, y, e) == (bool(e) == (y == target)), (target, y, e)
                for bit in range(4):
                    lit = matching_literal((target >> bit) & 1, 1)
                    truth = bool((y >> bit) & 1) if lit > 0 else not bool((y >> bit) & 1)
                    assert truth == (((target >> bit) & 1) == ((y >> bit) & 1))
    print("SELFTEST PASS: 256 target/Y pairs x 2 indicator values; exact Tseitin polarity")


def patch(source: Path, output: Path) -> None:
    text = source.read_text()
    if text.count(ANCHOR) != 1:
        raise SystemExit(f"expected exactly one SAT-save anchor, found {text.count(ANCHOR)}")
    output.write_text(text.replace(ANCHOR, INJECTION + "\n" + ANCHOR))
    print("injected polarity-correct exact pair-sum matching cuts into", output)


def main() -> None:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="command", required=True)
    sub.add_parser("selftest")
    p = sub.add_parser("patch")
    p.add_argument("--source", type=Path, required=True)
    p.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    if args.command == "selftest":
        selftest()
    else:
        patch(args.source, args.output)


if __name__ == "__main__":
    main()
