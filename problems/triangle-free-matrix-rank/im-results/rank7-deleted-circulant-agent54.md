# Rank seven: the order-fourteen support also forces characteristic two

Agent 54, 2026-12-15. **Author-level proved partial theorem**, independent review and external novelty assessment pending. This sharpens the finite-rank result for [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix). The general exponent conjecture remains open.

## Statement

Let A be a diagonal-nonzero matrix over a field K whose off-diagonal digraph has no directed 2- or 3-cycle. If rank(A)≤7 and char(K)≠2, then its order is at most 13. In characteristic two the sharp maximum is 15, by the [prior exact order-15 theorem](rank7-local-c4-agent54.md).

The new order-14 obstruction is entirely algebraic and applies to arbitrary nonzero weights, not just ±1 or circulant weights. It depends on the earlier finite support census for the reduction to the one possible support. It does not assert attainability of 13 in characteristic different from two.

## 1. Exact support reduction

Use the notation H(r) for maximum order of an oriented triangle-free digraph of acyclic number at most r. By the previous results, H(6)=10, H(7)=15, and every order-15 support at acyclic number 7 is the circulant C on Z/15 with increments 1,2,4,8. The order-15 arbitrary-weight obstruction is already established.

On 14 vertices with acyclic number at most 7, each in- and out-degree is at least 3 by H(6)=10 and the sink/source deletion inequality. The sum of the acyclic numbers of the two neighborhoods plus one is at most 7, since no arc goes from the out-neighborhood to the in-neighborhood. Every 3-set is acyclic; every 5-set has an acyclic 4-set. Hence both degrees are ≤4, and every degree-four neighborhood is a directed C4.

If a vertex has outdegree three, delete it and its three out-neighbors to get a ten-vertex core of acyclic number at most six, max in/out-degree four, and each size-four neighborhood a C4. The [29-core census](rank6-restricted-cores-agent54.md) is exactly the required restricted class. If no vertex has outdegree three, degree balance forces every degree four. In that case the two four-neighborhoods around a root are directed C4s and their cross arcs form a perfect matching, leaving six matching patterns after rotation.

The exact [35-shard source revision](https://github.com/FlareZ123/sniper/blob/c4c7bb313067c11cbe7dd9dd4b4327362c1cc626/problems/triangle-free-matrix-rank/sims/rank7_order14_54.cpp), blob e1798230efe542f3f5f85778fe07fcf8edf133f4, exhausts the 29 core extensions and six matching patterns by three-way edge incidence, necessary degree and local constraints, exact cyclic-set tests and canonical relabeling. All 35 jobs of the [matched push CI run](https://github.com/FlareZ123/sniper/actions/runs/49436054097) completed successfully. Shard 27 has one type (24 terminal labeled extensions), every other shard has zero. The literal canonical code is:

```
0000010001000100100010000010100010000010000000010010011000000010111000000010010101000001000100101000100000001101110000000100100100001100000110010000100001011010001000001010010100000001010000000100
```

It is C minus vertex 0. For a direct check, map residues 1,...,14, respectively, to the zero-based row indices of the printed code by (4,6,10,3,8,12,0,5,9,7,13,11,1,2). Each of the 14×14 entries agrees with the condition j−i mod 15 ∈ {1,2,4,8}. In particular this is a full support classification at order 14, not a random search. All original rank-7 matrices must have acyclic number ≤7, since every acyclic principal block is triangular with nonzero diagonal.

## 2. Six exact Schur identities on C minus 0

Normalize A's diagonal to 1 by row scaling. For every arc x→y write its nonzero weight w_xy. Let B be a topologically ordered seven-element subset of vertices; A[B,B]=I+N with N strictly upper triangular, so the inverse is the finite sum I−N+N²−...+N⁶. Rank≤7 forces the Schur complement on V minus B to vanish. Thus its (x,y) entry is the sum of:
* the diagonal term 1 if x=y;
* for every directed path or closed walk from x to y with all internal vertices in B, the product of its edge weights times (-1)^(length−1).

There are no repeated internal vertices because B is acyclic. A direct arc is a path of length one.

The following table supplies six pairs of endpoints and all contributing terms. Each displayed B is in topological order; each row has exactly the two paths listed (a singleton path means the diagonal term). This is checked literally by the accompanying Lean module.

| B (topological order) | x,y | First path | Second path |
| --- | --- | --- | --- |
| 1,2,3,4,5,6,7 | 10,13 | 10→3→4→5→13 | 10→3→5→13 |
| 1,2,3,4,5,6,7 | 11,10 | 11→4→5→6→10 | 11→4→6→10 |
| 13,1,2,3,4,6,7 | 10,10 | 10 | 10→3→4→6→10 |
| 1,2,10,3,7,11,4 | 13,9 | 13→2→3→7→9 | 13→2→10→3→7→9 |
| 1,2,3,5,6,7,11 | 9,14 | 9→2→3→5→6→14 | 9→2→6→14 |
| 13,1,2,6,10,3,7 | 14,12 | 14→1→2→6→10→12 | 14→1→2→10→12 |

Cancelling common nonzero factors and using the stated parity signs gives, in the same order,

1. w_34 w_45 = w_35.
2. w_45 w_56 = w_46.
3. w_10,3 w_34 w_46 w_6,10 = 1.
4. w_23 = w_2,10 w_10,3.
5. w_23 w_35 w_56 = −w_26.
6. w_26 w_6,10 = w_2,10.

Now multiply (5) by w_6,10. Using (1),(2),(3),(4), the left side equals w_2,10; using (6), the right side equals −w_2,10. As w_2,10 is nonzero, 2=0 in K. This proves the claimed obstruction without sign or real-closure assumptions.

## 3. Formal checks and scope

[Rank7Deleted54.lean](../sims/Rank7Deleted54.lean), exact Git blob 3fddd921b3f62b33b3747ce5d8d92f1c0efcd23f, checks the six literal path enumerations and topological orders by kernel reduction (no axioms), and the algebraic implication of the six equations over Lean.Grind.Field (only propext, Classical.choice, Quot.sound). All seven reports passed local official Lean 4.36.0-rc2 with --trust=0 and warningAsError. The [push CI replay](https://github.com/FlareZ123/sniper/actions/runs/49491557900) matches 2ecde6047ab0f40083a2c3c99cc4d7d76a989b42, queued at this checkpoint. The Schur complement expansion and reduction to exhaustive graph classes are written mathematical arguments, not claimed end-to-end formalized.

For char(K)≠2 no order 14 or 15 support admits rank≤7; order >15 is ruled out by H(7)=15. In char 2 the order-15 construction still attains rank 7. The order-13 real attainability question and the unrestricted MO lower bound remain open. No original-solution count changes.
