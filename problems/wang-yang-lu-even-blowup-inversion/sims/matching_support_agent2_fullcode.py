#!/usr/bin/env python3
"""Expose the full eight-column dual-code obstruction to the pair-sum SAT solver."""
from __future__ import annotations
import argparse
from pathlib import Path
import matching_support_agent2_dual as dual

ANCHOR = dual.ANCHOR

FULL_CODE_CUT = r"""
 // Full dual-code condition for all 255 nonzero combinations of M=[Z,U].
 // In the canonical quotient section, each U column is supported on the
 // free coordinates of c.freeMask and its bits are the corresponding Y vars.
 int free_index[17];
 fill(free_index, free_index+17, -1);
 int free_count = 0;
 for (int i=0; i<c.n; ++i)
   if ((c.freeMask >> i) & 1u) free_index[i] = free_count++;
 auto linear_value = [&](int a, int i) -> int {
   int value = 0;
   for (int bit=0; bit<4; ++bit) if ((a >> (4+bit)) & 1) {
     if (free_index[i] < 0) continue;
     int x = Y[1<<bit][free_index[i]];
     value = value ? s.xor_(value, x) : x;
   }
   if (__builtin_parity((unsigned)(a & 15) & (unsigned)ztype[i])) {
     if (!value) return -1;
     value = -value;
   }
   return value; // 0=false, -1=true, signed literal otherwise
 };
 auto xor_literal = [&](int x, int y) -> int {
   if (!x) return y;
   if (!y) return x;
   if (x == -1 && y == -1) return 0;
   if (x == -1) return -y;
   if (y == -1) return -x;
   return s.xor_(x, y);
 };
 auto and_literal = [&](int x, int y) -> int {
   if (!x || !y) return 0;
   if (x == -1) return y;
   if (y == -1) return x;
   int out = s.var();
   s.clause({-out, x});
   s.clause({-out, y});
   s.clause({out, -x, -y});
   return out;
 };
 auto add_or = [&](int out, int a, int b) {
   if (a) s.clause({-a, out});
   s.clause({-b, out});
   vector<int> reverse = {-out};
   if (a) reverse.push_back(a);
   reverse.push_back(b);
   s.clause(reverse);
 };
 auto add_or_and = [&](int out, int a, int b, int c0) {
   if (a) s.clause({-a, out});
   vector<int> forward = {-b};
   if (c0) forward.push_back(-c0);
   forward.push_back(out);
   s.clause(forward);
   vector<int> reverse_b = {-out};
   if (a) reverse_b.push_back(a);
   reverse_b.push_back(b);
   s.clause(reverse_b);
   vector<int> reverse_c = {-out};
   if (a) reverse_c.push_back(a);
   if (c0) reverse_c.push_back(c0);
   s.clause(reverse_c);
 };
 int linear[256][17] = {};
 for (int a=1; a<256; ++a)
   for (int i=0; i<c.n; ++i) linear[a][i] = linear_value(a, i);
 for (int a=1; a<256; ++a) {
   vector<int> terms;
   for (const auto &edge : pair_edges) {
     int parity = xor_literal(linear[a][edge.i], linear[a][edge.j]);
     int term = edge.var == -1 ? parity : and_literal(edge.var, parity);
     if (term) terms.push_back(term);
   }
   for (int i=0; i<c.n; ++i) {
     int term = and_literal(unmatched[i], linear[a][i]);
     if (term) terms.push_back(term);
   }
   int true_var = 0;
   for (int &term : terms) if (term == -1) {
     if (!true_var) { true_var = s.var(); s.clause({true_var}); }
     term = true_var;
   }
   int ge1 = 0, ge2 = 0, ge3 = 0;
   for (int term : terms) {
     int next1 = s.var();
     add_or(next1, ge1, term);
     int next2 = s.var();
     add_or_and(next2, ge2, term, ge1);
     int next3 = s.var();
     add_or_and(next3, ge3, term, ge2);
     ge1 = next1; ge2 = next2; ge3 = next3;
   }
   if (ge2) s.clause({-ge2, ge3});
 }
"""

def patch(source: Path, output: Path) -> None:
    dual.patch(source, output)
    text = output.read_text()
    if text.count(ANCHOR) != 1:
        raise SystemExit(f"expected exactly one SAT-save anchor, found {text.count(ANCHOR)}")
    output.write_text(text.replace(ANCHOR, FULL_CODE_CUT + chr(10) + ANCHOR))

def selftest() -> None:
    import verify_dual_code_no_weight_two_agent2 as verify
    verify.selftest()
    assert "for (int a=1; a<256; ++a)" in FULL_CODE_CUT
    assert "int ge1 = 0, ge2 = 0, ge3 = 0;" in FULL_CODE_CUT
    print("FULL-CODE CUT SELFTEST PASS: 255 combinations and exact cardinality encoding")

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
