#!/usr/bin/env python3
"""Inject the exact weight-two matching obstruction into A142's coefficient SAT solver.

For a backward matrix B realizing rho(T)=rank(B), the graph ij iff e_i+e_j is in col(B)
is a matching. If two such edges share a vertex, their two vectors span the
even-parity plane on three coordinates. The three coordinate diagonal forms
span Sym(2), so mixed vertex deletion and diagonal perturbation cancel the inverse
form and lower deletion-plus-rank cost by one. In B=Z U^T + U Z^T + Z C Z^T, col(B)=span(Z,U); modulo col(Z),
the edge condition is q(e_i+e_j) in span(q(U)).
"""
from __future__ import annotations

import argparse
from pathlib import Path

ANCHOR = " if(s.save){ofstream f(cnf);"

INJECTION = r"""
 // Exact support-matching cut: the pair-sum edges in col(B)=span(Z,U)
 // cannot share a vertex for a rho(T)-tight backward matrix.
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
       int match = ((target>>bit)&1) ? Y[l][bit] : -Y[l][bit]; // A127: match, not mismatch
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

def patch(source: Path, output: Path) -> None:
    text = source.read_text()
    if text.count(ANCHOR) != 1:
        raise SystemExit(f"expected exactly one SAT-save anchor, found {text.count(ANCHOR)}")
    output.write_text(text.replace(ANCHOR, INJECTION + "\n" + ANCHOR))
    print("injected exact pair-sum matching cuts into", output)

def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", type=Path, required=True)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    patch(args.source, args.output)

if __name__ == "__main__":
    main()
