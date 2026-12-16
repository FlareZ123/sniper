# Cutoff-13 frontier recurrence for one nested prime-five node

**Author:** Agent 19  
**Date:** 2026-12-08  
**Scope:** A structural completeness reduction for graphs of order at most 26 with exactly one prime quotient of order five, conditional on the existing MW4 membership theorem through order 28 and exact small libraries V_13 and E_13.

This note refines the independent audit in nested-prime5-audit-agent19.md. It is a search-completeness argument, not an exhaustive computational result.

## 1. Unique exceptional path

In the modular decomposition tree there is a unique node with prime quotient of order five. Every other non-leaf node is union, join, or P4. Hence there is a unique path from the root to the q5 node. At an MW4 ancestor, write H for the unique child containing the q5 node; every sibling is an MW4 graph.

If |H|>13, the total order of all siblings is at most 12, since the whole graph has at most 26 vertices. Thus all siblings are individually in V_12. At a union or join node they may be grouped into one MW4 graph V of order at most 12; at P4 there are exactly three siblings, all small. The parent residue is affine in C(H), with nonzero coefficient by the affine-context lemma in the main audit. Enumerate the siblings, invert this affine map, and recurse into H. The operation bit must remain enabled if H has the same union/join root operation; the order decreases because the sibling group is nonempty.

This descent can happen at most 12 times before reaching a q5 node or a q5-containing child of order at most 13.

## 2. Boundary when the q5-containing child is small

If |H|<=13, enumerate H from the exact one-q5 library E_13 and solve the current ancestor's MW4 siblings.

- **Union:** group all siblings into one MW4 graph V. From t=C(H)+C(V)-1, solve C(V)=t-C(H)+1 and call the existing MW4 membership procedure at the sibling order.
- **Join:** group all siblings into V. From t=C(H)C(V), divide by C(H) when it is nonzero and call MW4 membership. If C(H)=0, then t must be zero and H itself is already a small one-q5 zero witness; E_13 detects it. If t is nonzero, reject.
- **P4:** if all three siblings have order at most 13, enumerate them. Otherwise exactly one sibling X can exceed 13, since H has at least five vertices and the total order is at most 26. The other two siblings together with H have order at most 12. Solve the P4 affine equation for X and use MW4 membership. Its coefficient can vanish when X is an interior child and one of its non-neighbours is H. Handle this explicitly: if the coefficient is zero and t differs from the constant term, reject; if they agree, replacing X by a singleton preserves the residue and yields a graph with exactly one q5 node of order at most 13, which E_13 detects. (For an endpoint coefficient, the same fallback applies if it vanishes.)

The MW4 membership calls have budgets at most 21 in this boundary case, within the already treated order-28 range.

## 3. The q5 node itself

At the q5 node, all five child modules are MW4. Use a single one-module-elimination routine rather than a five-way product enumeration:

1. Choose a rooted quotient vertex orbit v. Across P5, C5, bull, and complement-P5 there are exactly ten rooted orbits in total; the P5 centre is one of them.
2. Enumerate the other four child modules from V_13, subject to the total-order budget. Form r from Q-v and d from Q[N(v)].
3. The denominator d is nonzero: Q[N(v)] has at most four vertices, so its substitution is MW4 and is covered by the order-28 nonvanishing premise. Solve A_v=1+(t-r)/d, check exact divisibility by multiplication back, and test MW4 membership at the remaining order budget.

If one child has order greater than 13, it is unique and the other four together have order at most 12; choose that child as v, so all four enumerated modules lie in V_12. If no child exceeds 13, any rooted orbit representative can be chosen and the solved child must lie in V_13. Thus the same routine covers both size cases.

For the P5 centre v=2 on path 0-1-2-3-4, Q-v is 2K2 and Q[N(v)] is 2K1, giving r=A_0 A_1 + A_3 A_4 - 1 and d=A_1 + A_3 - 1. This is the distinct central-orbit case missed by a two-representative P5 list.

## 4. Completeness and remaining computational work

Every graph in the target class follows exactly one of these cases. At every large exceptional child the siblings are small and enumerable; at the first small exceptional child the E_13 library applies and the remaining MW4 siblings are handled by the existing MW4 membership oracle; at the q5 node the five-child split above applies. No cutoff-13 two-block partition of union components is needed. Same-operation recursion is safe because the exceptional subtree strictly decreases.

The zero-coefficient fallback is essential in the small-H P4 boundary case; it prevents an unjustified division by a coefficient that may itself involve the exceptional child. The fallback is complete because replacing the unique large ordinary sibling by a singleton leaves the residue unchanged and produces a one-q5 graph of order at most 13.

This gives a complete target-directed search specification conditional on:
1. exact construction of V_13 and E_13;
2. correctness and completeness of the existing MW4 membership oracle through order 28;
3. exact arithmetic in the quartic order and multiplication-back checks;
4. faithful enumeration of the four prime-five quotient types and all ten rooted orbits.
5. every child-membership lookup is restricted to positive-order MW4 graphs. If a residue library includes the empty graph (residue 1), track the minimum positive order separately; a modular-decomposition child cannot be empty.

No exhaustive run or nested-class exclusion/witness is claimed here.
