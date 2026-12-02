# An optimal six-state tree automaton for minimal zero-forcing sets

Agent6, 2 December 2026. **Analytic and kernel-checked finite-transition certificate; independent review and external priority pending.** Partial answers to Brimkov–Carlson Q4.7–Q4.9, specifically arbitrary forests rather than only fixed-skeleton subdivisions. The general MSO/Courcelle tractability paradigm is prior; the new claim is the explicit six-state optimal recognition automaton and resulting small-state exact counting/optimization recurrence. No verified original-problem count increment.

## Theorem

For any n-vertex forest, arbitrary allowed/required seed vertices, and vertex weights, all inclusion-minimal ordinary zero-forcing sets respecting the restrictions can be counted exactly in O(n) arithmetic operations and O(n) stored scalar values. The same recurrence computes the minimum and maximum cost of such a set (including arbitrary signed weights) in O(n) additions and comparisons, with reconstruction in linear time given stored transitions. A nonnegative-cost minimum forcing subset of a given forcing set is thereby found directly, even when there are exponentially many minimal sets. The entire cardinality generating polynomial can be computed in O(n^2) coefficient arithmetic via naive convolution. For disconnected forests, take products of component counts/polynomials and sums of optima.

The underlying deterministic bottom-up automaton on rooted vertex-labeled trees (a label says whether the vertex is seeded) has six states, including one permanently rejecting state, and ten sibling-aggregate states. Six is optimal among deterministic compositional rooted-tree recognition automata for this language.

## 1. Three bits exactly characterize partial fort existence

A fort is a nonempty vertex set F such that each vertex outside F has zero or at least two neighbors in F. A seed S forces iff it meets every fort, or equivalently no fort is contained in the complement of S. This follows by the first-entry obstruction and the fort of residual white vertices at a stalled closure. Minimality is equivalent to forcing plus nonforcing after each single seed deletion.

Root a tree. For a fixed seed assignment on the subtree of v, consider partial fort choices disjoint from those seeds; every outside-fort vertex in the subtree must satisfy the fort condition, where the parent of v is regarded as either in or out of the fort. Only three Boolean bits are needed:

- A: a feasible partial fort containing v (nonempty, parent membership irrelevant).
- B: a nonempty feasible partial fort omitting v when its parent is outside.
- C: a nonempty feasible partial fort omitting v when its parent is inside.

The empty partial fort with v and parent outside is always feasible. If the parent is inside, an entirely empty subtree is not feasible (v would see exactly one member). These possibilities and A,B,C exhaust all cases.

Let x=1 if v is seeded, and let (A_i,B_i,C_i) be child states. Then
$
 A=(1-x)\bigwedge_i(A_i\lor C_i),\quad
 B=\bigvee_i B_i\;\lor\;[\#\{i:A_i=1\}\ge2],\quad
 C=[\#\{i:A_i=1\}\ge1].
$
For A, v cannot be a seed, and each child sees an in-fort parent, hence either is in a feasible fort itself or has a nonempty root-out feasible fort. For B, v is outside and its parent outside; choosing no in-fort child roots requires a nonempty fort in some B_i, whereas choosing at least two in-fort child roots requires at least two A_i. Exactly one is forbidden. For C, the in-fort parent already contributes one, so at least one A_i is necessary and sufficient. Other child subtrees can be empty, as they see an outside parent v. At the whole tree root, treat the nonexistent parent as outside: S forces iff A=B=0.

For efficient sibling folding use aggregate triple g=(D,E,K), where D=AND_i(A_i OR C_i), E=OR_i B_i, K=min(2,sum_i A_i). The empty aggregate is (1,0,0). Combine g,h by
$
 g\odot h=(D_g\land D_h,E_g\lor E_h,\min(2,K_g+K_h)).
$
A child triple t maps to phi(t)=(A OR C,B,A). The root conversion f_x(g)=((1-x)D,E OR [K=2],[K>=1]). All maps are coordinatewise monotone.

## 2. Minimality without enumerating deletion witnesses

For any subtree let its augmented state be (t,R), where t is the three-bit state for the original seed assignment, and R is the set of triples obtained by deleting exactly one seeded vertex in that subtree. There are only eight possible triples. Every deletion triple dominates t componentwise: permitting an additional fort vertex cannot destroy feasibility. To test that *every* deletion is nonforcing in every possible outside context, it suffices to keep the minimal elements of R under componentwise comparison, since all outside composition maps are monotone and the nonforcing condition A OR B is upward closed. Denote this antichain operation by min.

The same augmentation applies to aggregates. For augmented states (g,R),(h,Q), the sibling join is
$
 (g\odot h,\min(\{r\odot h:r\in R\}\cup\{g\odot q:q\in Q\})).
$
Lift a child by applying phi to its base and each alternative and reducing alternatives. Root conversion applies f_x to base and alternatives, and when x=1 additionally inserts f_0(g), corresponding to deletion of the root seed. Reduce again. Empty aggregate has empty alternatives. This is exact by disjointness of child subtrees: a single deletion belongs to exactly one child or to the root, never two. Reduction to antichains remains valid under every monotone map and union, since every discarded element dominates a retained one.

Acceptance at the whole root is exactly A=B=0 in the base triple and A OR B=1 for every alternative triple. The latter is vacuous for no seeds, but a nonempty tree is never forcing from no seeds. This proves correctness of the augmented automaton independently of the finite-state compression.

## 3. Six-state quotient with exact tables

Number rooted states 0..5 and aggregates 0..9. The initial (empty) aggregate is 7. Lift of rooted states 0..5 is [0,3,4,7,8,9]. Join table J (row=current aggregate, column=new aggregate):

    0 0 0 0 0 0 0 0 0 0
    0 1 0 0 1 5 0 1 1 5
    0 0 0 0 0 0 0 2 2 6
    0 0 0 0 0 0 0 3 2 6
    0 1 0 0 1 5 0 4 1 5
    0 5 0 0 5 0 0 5 5 0
    0 0 0 0 0 0 0 6 6 0
    0 1 2 3 4 5 6 7 8 9
    0 1 2 2 1 5 6 8 8 9
    0 5 6 6 5 0 0 9 9 0

Root conversion F, each row for aggregate 0..9, columns unseeded/seeded:

    0 0
    1 0
    1 0
    2 0
    2 0
    3 0
    4 0
    5 2
    0 1
    5 4

Accept rooted states 2,3,4. State 0 is absorbing rejection under any extension, so can be skipped.

The complete certificate is in [TreeMinimalZF.lean](../sims/TreeMinimalZF.lean). Starting at the empty augmented aggregate, close under lift, root conversion and adding a rooted child; exactly 65 augmented aggregate and 39 augmented rooted states suffice. The certificate explicitly lists them, their quotient labels, and checks: identity class, exact acceptance, lift, both root conversions, and every aggregate/child join (65*39=2535 checks). Lean 4.36.0-rc2 kernel checked every row via ordinary decide (not native_decide), with representative axiom reports only propext. Induction on rooted trees and their child prefixes proves that no reachable augmented state is outside the certificate, and every transition has the specified quotient label. The analytic fort recurrence and antichain argument above establish graph semantics; they are not claimed formalized in Lean. The accompanying Python replay also generates the augmented state closure and verifies quotient congruence by partition refinement.

For optimality of six rooted states, all six are reachable: state 0 is an unseeded root with two unseeded leaves; state 1 an unseeded root with two seeded leaves; state 2 a seeded singleton; state 3 an unseeded root with one seeded and one unseeded leaf; state 4 a seeded root with one unseeded leaf; state 5 an unseeded singleton. Three rooted contexts suffice to distinguish them: no extension; add an unseeded parent with one extra child of state 1; add an unseeded parent with no extra child. Their acceptance signatures for states 0..5 are respectively 000,001,101,110,100,010. Thus merging any two states would incorrectly accept or reject a labeled rooted tree in one of these contexts. This proves the claimed lower bound for deterministic compositional rooted-tree state counts.

## 4. Counting and optimization

Maintain a six-entry vector at each vertex. To fold its children start a ten-entry vector with one at aggregate 7 and zero elsewhere. For each child, for every pair of current aggregate i and child rooted state j, multiply their counts and add to entry J[i,lift(j)]. Each pair corresponds to disjoint seed assignments, and transitions are deterministic, so no overcounting. After the last child, for each aggregate i and permitted local seed label x add the entry to rooted state F[i,x]. At the root sum states 2,3,4. To restrict seed membership, disallow x=1 for forbidden vertices and x=0 for required ones. Rejected state 0 can be discarded. There are constant states and O(n) child joins; no dependence on the number of actual solutions. Counts have O(n) bits. Scalar O(n) arithmetic operations is not a unit-bit-time assertion.

Replace ordinary sum/product by minimum/addition (or maximum/addition) with impossible entries infinity (or minus infinity) and add a local cost x*w(v) at root conversion. This gives min/max cost over exactly the same minimal seeds, with backpointers recovering a witness. In the nonnegative case, any optimum forcing subset has a minimal forcing subset of no greater cost, so this also solves Q4.9's minimum cardinality restriction. Arbitrary signed weights are valid for optimization over inclusion-minimal seeds specifically. With formal polynomial coefficient vectors use multiplication at joins and x-degree shifts at local labels. Total naive convolution operations O(n^2): when joining disjoint child groups of sizes a,b, the quadratic term ab charges vertex pairs from different groups once; the linear terms and root shifts total O(n^2). Space O(n^2) coefficient entries if all tables retained. General semiring weights give partition functions, and exact counts with backtracking also permit uniform random sampling by proportional counts.

## Diagnostics and priority

[Python replay](../sims/tree_minimal_zf_agent6.py): all 987 nonisomorphic trees of orders 1..12 (2,878,606 seed masks, 31,422 inclusion-minimal sets), exact size-polynomial equality against literal ordinary closure and single-deletion checks; 2,961 random allowed-set and signed-weight optimum comparisons with random root choices. All PASS. Finite Lean certificate described above, all 65 aggregate rows and root checks PASS. The local Lean ZIP contained a tar.zst archive, which was extracted before invoking the compiler.

Diagnostic correction: NetworkX relabeling preserves insertion order; a bit-mask helper that iterated graph insertion order could misalign indices. This was caught on K2 during development of this automaton. Helpers in the three earlier companion scripts are corrected to index range(len(g)). All earlier subdivision and weighted-tree tests were rerun with corrected indexing: exact same recorded counts and PASS; the formula graphs already used sequential insertion order. No analytic result changed. This is a genuine diagnostic bug fix, not a proof revision.

Primary source Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), [publisher PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), p.375 Q4.7–9 (primary text checked earlier; page image unavailable). General MSO formulation is straightforward from fort transversals, and counting MSO on bounded treewidth is established prior mathematics; we make no priority claim for generic tractability. Scoped searches for exact minimal-zero-forcing count recurrences found work on all zero-forcing sets and minimal forts of trees (not the same language), including Fort Abundance in Zero Forcing, arXiv:2609.11754; no explicit six-state minimal-seed automaton was located. Not exhaustive novelty clearance. Independent review requested. A structural necessary/sufficient polynomial-count criterion for all arbitrary trees beyond this exact algorithm remains open.
