#!/usr/bin/env python3
"""Add the dual-code no-weight-two condition to Agent 2's matching SAT patch."""
from __future__ import annotations
import argparse
from pathlib import Path
import matching_support_agent2 as base

ANCHOR = "if(s.save){ofstream f(cnf);"
DUAL_CODE_CUT = r"""
 // Dual-code obstruction. Let G generate ker(M^T), M=[Z,U].
 // Pair-sum edges are exactly equal columns of G. Collapse each matching
 // pair to one distinct G-column and leave unmatched vertices as singletons.
 // The collapsed G matrix has d=n-m distinct rows and rank n-8, so its
 // transpose kernel has dimension 8-m and contains every collapsed Z column.
 // No nonzero vector in that kernel can have weight two: that would make
 // two distinct collapsed G columns equal. Enforce this for all 15 nonzero
 // combinations of the four Z columns.
 struct DualTerm { int var; }; // var=0 denotes a constant-true term.
 int unmatched[17] = {};
 for (int i=0; i<c.n; ++i) {
   unmatched[i] = s.var();
   bool constant_incident = false;
   vector<int> at_least_one;
   at_least_one.push_back(unmatched[i]);
   for (const auto &edge : pair_edges) if (edge.i == i || edge.j == i) {
     if (edge.var == -1) constant_incident = true;
     else {
       s.clause({-unmatched[i], -edge.var});
       at_least_one.push_back(edge.var);
     }
   }
   if (constant_incident) s.clause({-unmatched[i]});
   else s.clause(at_least_one);
 }
 for (int a=1; a<16; ++a) {
   vector<DualTerm> terms;
   for (const auto &edge : pair_edges)
     if (__builtin_parity((unsigned)(edge.difference & a)))
       terms.push_back({edge.var == -1 ? 0 : edge.var});
   for (int i=0; i<c.n; ++i)
     if (__builtin_parity((unsigned)(ztype[i] & a)))
       terms.push_back({unmatched[i]});
   // Forbid exactly two true terms: if any two are true, at least one
   // additional term must be true. Constants are simplified explicitly.
   for (int p=0; p<(int)terms.size(); ++p)
     for (int q=p+1; q<(int)terms.size(); ++q) {
       vector<int> clause;
       if (terms[p].var) clause.push_back(-terms[p].var);
       if (terms[q].var) clause.push_back(-terms[q].var);
       bool already_true = false;
       for (int k=0; k<(int)terms.size(); ++k) if (k!=p && k!=q) {
         if (!terms[k].var) { already_true = true; break; }
         clause.push_back(terms[k].var);
       }
       if (!already_true) s.clause(clause);
     }
 }
"""

def patch(source: Path, output: Path) -> None:
    base.patch(source, output)
    text = output.read_text()
    if text.count(ANCHOR) != 1:
        raise SystemExit(f"expected exactly one SAT-save anchor, found {text.count(ANCHOR)}")
    output.write_text(text.replace(ANCHOR, DUAL_CODE_CUT + chr(10) + ANCHOR))

def main() -> None:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="command", required=True)
    sub.add_parser("selftest")
    p = sub.add_parser("patch")
    p.add_argument("--source", type=Path, required=True)
    p.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    if args.command == "selftest":
        import verify_dual_code_no_weight_two_agent2 as verify
        verify.selftest()
    else:
        patch(args.source, args.output)

if __name__ == "__main__":
    main()
