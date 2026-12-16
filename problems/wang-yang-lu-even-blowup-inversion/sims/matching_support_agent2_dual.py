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
 // The collapsed images of all four Z columns span a space of dimension
 // at most 8-m. This includes singleton classes, unlike the pair-only cut.
 int present[16] = {};
 for (int t=1; t<16; ++t) {
   vector<int> sources;
   bool fixed_true = false;
   for (const auto &edge : pair_edges) {
     int type = ztype[edge.i] ^ ztype[edge.j];
     if (type != t) continue;
     if (edge.var == -1) fixed_true = true;
     else if (edge.var > 0) sources.push_back(edge.var);
   }
   for (int i=0; i<c.n; ++i) if (ztype[i] == t) {
     if (unmatched[i] == -1) fixed_true = true;
     else if (unmatched[i] > 0) sources.push_back(unmatched[i]);
   }
   if (fixed_true) present[t] = -1;
   else if (!sources.empty()) {
     present[t] = s.var();
     vector<int> reverse_clause = {-present[t]};
     for (int x : sources) {
       s.clause({-x, present[t]});
       reverse_clause.push_back(x);
     }
     s.clause(reverse_clause);
   }
 }
 vector<int> variable_edges;
 int fixed_edges = 0;
 for (const auto &edge : pair_edges) {
   if (edge.var == -1) ++fixed_edges;
   else if (edge.var > 0) variable_edges.push_back(edge.var);
 }
 vector<vector<int>> seen(variable_edges.size()+1, vector<int>(9, 0));
 for (int i=1; i<=(int)variable_edges.size(); ++i) {
   for (int j=1; j<=8; ++j) {
     seen[i][j] = s.var();
     if (seen[i-1][j]) s.clause({-seen[i-1][j], seen[i][j]});
     if (j==1) s.clause({-variable_edges[i-1], seen[i][j]});
     else if (seen[i-1][j-1])
       s.clause({-variable_edges[i-1], -seen[i-1][j-1], seen[i][j]});
   }
 }
 int ge[9] = {};
 for (int k=5; k<=8; ++k) {
   int need = k - fixed_edges;
   if (need <= 0) ge[k] = -1;
   else if (need > (int)variable_edges.size()) ge[k] = 0;
   else ge[k] = seen[variable_edges.size()][need];
 }
 auto rank4 = [](vector<int> values) {
   int pivot[4] = {};
   int r = 0;
   for (int x : values) {
     for (int b=3; b>=0; --b) if ((x>>b)&1) {
       if (pivot[b]) x ^= pivot[b];
       else { pivot[b] = x; ++r; break; }
     }
   }
   return r;
 };
 auto add_rank_clause = [&](const vector<int> &types, int threshold) {
   if (rank4(types) != (int)types.size() || ge[threshold] == 0) return;
   vector<int> clause;
   if (ge[threshold] > 0) clause.push_back(-ge[threshold]);
   for (int t : types) {
     if (present[t] == 0) return;
     if (present[t] > 0) clause.push_back(-present[t]);
   }
   s.clause(clause);
 };
 for (int k=5; k<=8; ++k) {
   int need = 9-k; // m>=k implies rank(collapsed Z)<=8-k.
   vector<int> types;
   auto enumerate = [&](auto &&self, int first) -> void {
     if ((int)types.size() == need) {
       add_rank_clause(types, k);
       return;
     }
     int remaining = need - (int)types.size();
     for (int t=first; t<=16-remaining; ++t) {
       types.push_back(t);
       self(self, t+1);
       types.pop_back();
     }
   };
   enumerate(enumerate, 1);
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
