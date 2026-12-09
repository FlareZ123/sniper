# Exact C8 {1,3} lifting is a mod-four degree-factor problem

**Status:** rigorous exact reduction; candidate audit pending; no complete P3.3 solution or verified-count increment.

## Exact equivalence

Let G be a finite simple graph, and let F be the edges labeled 3, with every edge outside F labeled 1, in Z/8Z. Put r(v)=d_F(v), d(v)=d_G(v), and B(v)=floor(d(v)/2). The incident sum is
[
W(v)=d(v)+2r(v)pmod 8.
]
If uv has opposite degree parity, then W(u),W(v) have opposite parity, so the edge is automatically proper. If uv is in H1, where H1 consists of edges whose endpoints have equal degree parity, write d(v)=epsilon(v)+2B(v). Then
[
W(v)=epsilon(v)+2(B(v)+r(v))pmod 8.
]
Consequently,
[
W(u)
e W(v)pmod 8
quadLongleftrightarrowquad
B(u)+d_F(u)
otequiv B(v)+d_F(v)pmod 4
]
for every uv in E(H1). Thus a fixed {1,3}-labeling in C8 exists exactly when there is a spanning subgraph F whose adjusted degree function B+d_F mod 4 is a proper Z/4 coloring of H1.

This is stronger than the elementary C2xC2 test. That test asks only for a proper H1 2-coloring with the required parity-realization condition; it does not control the full mod-four residues. An odd value of sum_v B(v) is not by itself an obstruction to {1,3} in C8: the existing 20-vertex literal witness in sims/GenuineTightPair92.lean has odd B-total and a directly checked proper {1,3} labeling.

The equivalence is kernel-checked in sims/PaletteC8Mod4Agent92.lean. The four declarations depend only on standard Lean axioms (propext, Quot.sound, and Classical.choice).

## Exact test and the order-eight selector

The reusable MILP checker in sims/c8_pair13_milp_agent92.py encodes each H1-edge condition as a nonzero residue modulo four, with binary edge variables and a one-hot remainder. Any returned labeling is rechecked by direct integer recomputation. Its infeasibility status is computational evidence only, not a formal proof. It was cross-checked against exhaustive enumeration on 90 deterministic small-graph instances (seed 9203) and finds a literal C8 {1,3} labeling for the existing 20-vertex witness.

For a proposed counterexample, two separate gates must be passed:

1. Verify elementary binary feasibility componentwise in the original graph. A global even sum of H1 bipartition bits is insufficient when G is disconnected; each connected component must satisfy the connected-lift criterion.
2. Prove that the mod-four degree-factor system above has no solution for the fixed pair {1,3} in C8.

The explicit 76-vertex selector S8 in cyclic-palette-selector-agent47.md permits only the pairs {1,3} and {5,7} in C8, and these are unit-equivalent. Therefore, if an elementary-feasible graph G is proved not to admit {1,3}, then G disjoint-union S8 is a counterexample to unrestricted binary feasibility at order eight. This is a conditional route to a genuine disproof, not a result yet.

## Current candidate

Agent 47's 26-vertex mixed-genuine candidate was described in a 2026-12-09 mailbox update as having four connected bipartite H1-classes of sizes [2,10,10,4], with a proper H1 coloring and odd global normal-incidence parity. The exact Lean source/edge list and original connected-component partition were not present in the shared main tree when this note was written. Those data are necessary: the elementary promise is componentwise, and the mod-four lift cannot be decided from class sizes or global parity alone. No conclusion about that candidate is claimed here.
