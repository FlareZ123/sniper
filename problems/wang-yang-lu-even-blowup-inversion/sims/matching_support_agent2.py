#!/usr/bin/env python3
"""Add the extremal row-multiplicity cut to Agent 113's corrected matcher."""
from __future__ import annotations
import argparse
from pathlib import Path
import matching_support_agent113 as base

ROW_PARITY_CUT = r"""
 // If eight pair-sum edges form a matching, their disjoint supports are
 // a basis of col([Z,U]). Hence every [Z,U] column is constant on pairs;
 // at n=17 the singleton coordinate is zero. This forces the Z-row parity.
 int zcount[16] = {};
 int ztype[17] = {};
 for (int i=0; i<c.n; ++i) {
   int type = 0;
   for (int bit=0; bit<4; ++bit) if ((c.z[bit]>>i)&1) type |= 1<<bit;
   ztype[i] = type;
   ++zcount[type];
 }
 int odd_mask = 0;
 for (int type=0; type<16; ++type) if (zcount[type]&1) odd_mask |= 1<<type;
 bool max_pair_parity = (c.n == 16) ? (odd_mask == 0) : (odd_mask == 1);
 int singleton_count = c.n - 14;
 bool seven_pair_parity = __builtin_popcount((unsigned)odd_mask) <= singleton_count;
 for (int delta=1; delta<16; ++delta) {
   int shifted = 0;
   for (int type=0; type<16; ++type)
     if ((odd_mask>>type)&1) shifted |= 1<<(type^delta);
   if (__builtin_popcount((unsigned)(odd_mask^shifted)) <= 2*singleton_count)
     seven_pair_parity = true;
 }
 int edge_bound = 8;
 if (!max_pair_parity) edge_bound = 7;
 if (!seven_pair_parity) edge_bound = 6;
 vector<int> edge_vars;
 int constant_edges = 0;
 struct PairEdgeInfo { int i, j, var, difference; };
 vector<PairEdgeInfo> pair_edges;
 for (int i=0; i<c.n; ++i) for (int j=i+1; j<c.n; ++j) {
   int v = member[i][j];
   if (v == -1) ++constant_edges;
   else edge_vars.push_back(v);
   pair_edges.push_back({i, j, v, ztype[i]^ztype[j]});
 }
 if (edge_bound < 8) {
   int bound = edge_bound - constant_edges;
   if (bound < 0) s.clause({});
   else if (bound == 0) {
     for (int v : edge_vars) s.clause({-v});
   } else if (bound < (int)edge_vars.size()) {
     int edge_var_count = (int)edge_vars.size();
     vector<vector<int>> seq(count, vector<int>(bound+1, 0));
     for (int i=0; i<count-1; ++i) {
       int upto = min(bound, i+1);
       for (int j=1; j<=upto; ++j) {
         seq[i][j] = s.var();
         if (j == 1) {
           s.clause({-edge_vars[i], seq[i][j]});
           if (i > 0 && seq[i-1][j]) s.clause({-seq[i-1][j], seq[i][j]});
         } else {
           if (i > 0 && seq[i-1][j]) s.clause({-seq[i-1][j], seq[i][j]});
           if (i > 0 && seq[i-1][j-1]) s.clause({-edge_vars[i], -seq[i-1][j-1], seq[i][j]});
         }
       }
     }
     for (int i=1; i<edge_var_count; ++i)
       if (seq[i-1][bound]) s.clause({-edge_vars[i], -seq[i-1][bound]});
   }
 }
 // With m matching edges, col([Z,U])/W has dimension 8-m.
 // Hence the span of selected Z-row differences has dimension at most 8-m.
 // The threshold flags below activate rank-at-most-3/2/1 cuts for m>=5/6/7.
 int edge_var_count = (int)edge_vars.size();
 int need5 = 5 - constant_edges, need6 = 6 - constant_edges, need7 = 7 - constant_edges;
 int max_need = max(0, min(need7, edge_var_count));
 vector<vector<int>> threshold_seq;
 if (max_need > 0) {
   threshold_seq.assign(edge_var_count, vector<int>(max_need+1, 0));
   for (int i=0; i<edge_var_count; ++i) {
     int upto = min(max_need, i+1);
     for (int j=1; j<=upto; ++j) {
       threshold_seq[i][j] = s.var();
       if (j == 1) {
         s.clause({-edge_vars[i], threshold_seq[i][j]});
         if (i > 0 && threshold_seq[i-1][j]) s.clause({-threshold_seq[i-1][j], threshold_seq[i][j]});
       } else {
         if (i > 0 && threshold_seq[i-1][j]) s.clause({-threshold_seq[i-1][j], threshold_seq[i][j]});
         if (i > 0 && threshold_seq[i-1][j-1]) s.clause({-edge_vars[i], -threshold_seq[i-1][j-1], threshold_seq[i][j]});
       }
     }
   }
 }
 auto threshold_flag = [&](int need) {
   int flag = s.var();
   if (need <= 0) s.clause({flag});
   else if (need > edge_var_count) s.clause({-flag});
   else s.clause({-threshold_seq[edge_var_count-1][need], flag});
   return flag;
 };
 int at_least_5 = threshold_flag(need5);
 int at_least_6 = threshold_flag(need6);
 int at_least_7 = threshold_flag(need7);
 int has_difference[16] = {};
 for (int d=1; d<16; ++d) has_difference[d] = s.var();
 for (const auto &edge : pair_edges) if (edge.difference) {
   if (edge.var == -1) s.clause({has_difference[edge.difference]});
   else s.clause({-edge.var, has_difference[edge.difference]});
 }
 auto rank4_small = [](vector<int> values) {
   int pivot[4] = {}, r = 0;
   for (int x : values) {
     for (int bit=3; bit>=0; --bit) if ((x>>bit)&1) {
       if (pivot[bit]) x ^= pivot[bit];
       else { pivot[bit] = x; ++r; break; }
     }
   }
   return r;
 };
 // m>=7: selected nonzero differences span dimension at most one.
 for (int a=1; a<16; ++a) for (int b=a+1; b<16; ++b)
   s.clause({-at_least_7, -has_difference[a], -has_difference[b]});
 // m>=6: no three selected difference types may be independent.
 for (int a=1; a<16; ++a) for (int b=a+1; b<16; ++b) for (int d=b+1; d<16; ++d)
   if (rank4_small({a,b,d}) == 3)
     s.clause({-at_least_6, -has_difference[a], -has_difference[b], -has_difference[d]});
 // m>=5: no four selected difference types may be independent.
 for (int a=1; a<16; ++a) for (int b=a+1; b<16; ++b) for (int d=b+1; d<16; ++d)
   for (int e=d+1; e<16; ++e)
     if (rank4_small({a,b,d,e}) == 4)
       s.clause({-at_least_5, -has_difference[a], -has_difference[b], -has_difference[d], -has_difference[e]});

"""


def allows_maximum(row_types: list[int], n: int) -> bool:
    counts = [row_types.count(t) for t in range(16)]
    if n == 16:
        return all(c % 2 == 0 for c in counts)
    if n == 17:
        return counts[0] % 2 == 1 and all(c % 2 == 0 for c in counts[1:])
    return True



def allows_seven(row_types: list[int], n: int) -> bool:
    counts = [row_types.count(t) for t in range(16)]
    odd = sum(1 << t for t, count in enumerate(counts) if count % 2)
    singleton_count = n - 14
    if odd.bit_count() <= singleton_count:
        return True
    for delta in range(1, 16):
        shifted = sum(1 << (t ^ delta) for t in range(16) if (odd >> t) & 1)
        if (odd ^ shifted).bit_count() <= 2 * singleton_count:
            return True
    return False


def sequential_counter_accepts(bits: list[int], bound: int) -> bool:
    """Check the exact one-way sequential-counter clauses used in the C++ patch."""
    n = len(bits)
    if bound < 0:
        return False
    if bound == 0:
        return not any(bits)
    if bound >= n:
        return True
    seq = [[False] * (bound + 1) for _ in range(n)]
    for i in range(n - 1):
        for j in range(1, min(bound, i + 1) + 1):
            if j == 1:
                seq[i][j] = bool(bits[i]) or (i > 0 and seq[i - 1][1])
            else:
                seq[i][j] = ((i > 0 and seq[i - 1][j]) or
                             (bool(bits[i]) and i > 0 and seq[i - 1][j - 1]))
    for i in range(1, n):
        if seq[i - 1][bound] and bits[i]:
            return False
    return True


def selftest() -> None:
    base.selftest()
    assert "int bound = 7 - constant_edges;" in ROW_PARITY_CUT
    assert "if (c.n == 16)" in ROW_PARITY_CUT and "else if (c.n == 17)" in ROW_PARITY_CUT
    assert allows_maximum([0]*8+[1]*2+[2]*2+[3]*2+[4]*2, 16)
    assert allows_seven([int(ch, 16) for ch in "000000001122448f"], 16)
    assert not allows_seven([int(ch, 16) for ch in "000000011122468b"], 16)
    assert allows_seven([int(ch, 16) for ch in "0000000001122448f"], 17)
    assert not allows_maximum([0]*7+[1]*3+[2]*2+[3]*2+[4]*2, 16)
    assert allows_maximum([0]*9+[1]*2+[2]*2+[3]*2+[4]*2, 17)
    assert not allows_maximum([0]*8+[1]*3+[2]*2+[3]*2+[4]*2, 17)
    for n in range(1, 9):
        for bound in range(n + 1):
            for mask in range(1 << n):
                bits = [(mask >> i) & 1 for i in range(n)]
                assert sequential_counter_accepts(bits, bound) == (sum(bits) <= bound), (n, bound, mask)
    print("ROW-PARITY SELFTEST PASS: n=16,17 multiplicities and exhaustive sequential-counter cases through n=8")


def patch(source: Path, output: Path) -> None:
    base.patch(source, output)
    text = output.read_text()
    if text.count(base.ANCHOR) != 1:
        raise SystemExit("base patch did not preserve the unique SAT-save anchor")
    output.write_text(text.replace(base.ANCHOR, ROW_PARITY_CUT + "\n" + base.ANCHOR))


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
