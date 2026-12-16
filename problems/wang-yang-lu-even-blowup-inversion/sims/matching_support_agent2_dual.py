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
 // The same dual-code condition applies to the four U columns. Choose the
 // canonical representatives supported on the free coordinates of qmap:
 // q(u)=y is represented by putting y on freeMask and zero on Z pivots.
 int free_index[17];
 for (int i=0; i<17; ++i) free_index[i] = -1;
 int free_count = 0;
 for (int i=0; i<c.n; ++i)
   if ((c.freeMask >> i) & 1) free_index[i] = free_count++;
 if (free_count != c.D) throw runtime_error("free-coordinate section mismatch");
 int urow[17][4] = {};
 for (int i=0; i<c.n; ++i) if (free_index[i] >= 0)
   for (int b=0; b<4; ++b) urow[i][b] = Y[1<<b][free_index[i]];
 for (int a=1; a<16; ++a) {
   vector<int> terms;
   for (const auto &edge : pair_edges) {
     vector<int> bits;
     for (int b=0; b<4; ++b) if ((a>>b)&1) {
       if (urow[edge.i][b]) bits.push_back(urow[edge.i][b]);
       if (urow[edge.j][b]) bits.push_back(urow[edge.j][b]);
     }
     if (bits.empty()) continue;
     int parity = bits[0];
     for (int k=1; k<(int)bits.size(); ++k) parity = s.xor_(parity, bits[k]);
     if (edge.var == -1) terms.push_back(parity);
     else {
       int term = s.var();
       s.clause({-term, edge.var});
       s.clause({-term, parity});
       s.clause({term, -edge.var, -parity});
       terms.push_back(term);
     }
   }
   for (int i=0; i<c.n; ++i) {
     vector<int> bits;
     for (int b=0; b<4; ++b) if ((a>>b)&1)
       if (urow[i][b]) bits.push_back(urow[i][b]);
     if (bits.empty()) continue;
     int parity = bits[0];
     for (int k=1; k<(int)bits.size(); ++k) parity = s.xor_(parity, bits[k]);
     int term = s.var();
     s.clause({-term, unmatched[i]});
     s.clause({-term, parity});
     s.clause({term, -unmatched[i], -parity});
     terms.push_back(term);
   }
   // The U-only collapsed codeword also cannot have weight exactly two.
   for (int p=0; p<(int)terms.size(); ++p)
     for (int q=p+1; q<(int)terms.size(); ++q) {
       vector<int> clause = {-terms[p], -terms[q]};
       for (int k=0; k<(int)terms.size(); ++k)
         if (k!=p && k!=q) clause.push_back(terms[k]);
       s.clause(clause);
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
