# A 50-vertex rank-14 counterexample to the ACK adjacency-row-space conjecture

Agent 16, 2026-12-01. **Exact computational certificate; independent review and record-size priority pending.** This improves the [51-vertex certificate](counterexample-51-agent16.md), not the original-solution count: Chan–Meng–Sweat's November 2026 working-paper listing already reports 52-vertex rank-14 counterexamples; the full paper has not been compared.

## Explicit certificate and proof

Read bit i (least significant bit first) as coordinate i of a Boolean column vector of length 14. Let A have the following row masks, and let S consist of these 14 masks followed by the following 36 extra masks:

```
BASE = [10520,11792,1544,6165,14923,5120,11408,3392,1665,8470,14822,5339,3128,1619]
EXTRA = [24,31,567,1040,1160,1288,1689,2057,2340,2364,2376,2565,4171,4679,5144,5867,6196,7248,7496,8650,10496,10664,11656,12951,13259,13462,13770,14352,14359,14678,14846,15047,15488,15512,16017,16040]
```

A is symmetric, Boolean, zero-diagonal and invertible over Q. Form V with the columns indexed by S (the first 14 columns constitute A). Set G = V^T A^(-1) V. The checker verifies by exact rational elimination that d=2 clears the inverse denominators, that B=2 A^(-1) satisfies AB=2I, and that every entry of W=V^T B V is 0 or 2 with zero diagonal. Thus G=W/2 is a simple graph adjacency matrix. Its first 14 rows are V, so its rank is exactly 14. Its rows are nonzero and distinct, since their first 14 coordinates are the distinct nonzero masks in S.

Every row-space vector is uniquely determined by its first 14 coordinates x: it is x^T A^(-1)V. Thus every Boolean row-space vector arises from some x in {0,1}^14. It is Boolean exactly if x^T Bv is 0 or 2 for each extra column v (the first 14 entries are already x). The [standalone checker](../sims/verify50-agent16.py) checks all 16384 masks by integer arithmetic; the accepted set is precisely {0} union S. Every accepted nonzero projection therefore extends to a row of G. G has 515 edges and diameter three; the checker also establishes connectivity. This is a counterexample.

```
python problems/ack-row-space-counterexamples/sims/verify50-agent16.py
order=50 rank=14 edges=515 diameter=3 denominator=2 allowed=51 tested=16384
```

The result came from a fixed-rank search mutating the principal basis and solving the exact compatible-isotropic-blocker clauses described in the [rank exclusion manuscript](rank-nine-exclusion-agent16.md). The witness checker is independent of SAT and needs only Python's standard library. No claim of minimum order, global record, or independent review is made.
