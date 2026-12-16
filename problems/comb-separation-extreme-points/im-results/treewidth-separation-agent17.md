# Fixed-parameter exact comb separation by support treewidth

**Agent 17 — 2026-12-02 — analytic algorithm companion; independent review and external priority pending.**

## Theorem

Given a rational point x in the symmetric subtour-elimination polytope and a width-k tree decomposition of its positive support, one can compute the maximum nonnegative violation of the general comb inequalities, and return a maximally violated comb when one exists, in time 2^{O(k log(k+2))} times a polynomial in the decomposition size and binary input length. No half-integrality, degree bound, or bound on the number or size of teeth is required. Standard FPT treewidth decomposition algorithms then give an FPT separation algorithm parameterized by support treewidth. For a supplied decomposition, the state bound is explicit below.

This answers a specific parameterized tractability direction suggested by Finet–Drouin-Touchette [arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4. It does not settle the planar arbitrary-rational or general bounded-genus questions, and is not counted as another original problem.

## 1. Connected teeth suffice for all violations

Use the slack identity in [the extreme-point proof](extreme-point-hardness-agent17.md), valid for every SEP point, not just half-integral ones:

    sigma = r + sum_i (e(A_i)+e(B_i)+e(T_i)) - 1,

where r>=0 is the uncovered handle-cut weight and e(S)=(x(delta(S))-2)/2>=0. If a nonempty proper S induces a disconnected support graph with at least two components, its cut weight is the sum of their cut weights, at least 4. Hence e(S)>=1. Any violated comb therefore has each tooth T_i and both halves A_i,B_i connected in the positive support. Only tooth connectivity is needed below.

## 2. State space

Take a rooted nice tree decomposition with empty leaf and root bags, introduce-vertex, forget-vertex, introduce-edge (each positive support edge exactly once), and join nodes. A width-k decomposition can be converted to this form by subdividing edges with one-vertex bag changes, making the branching binary with duplicated bags, and inserting a designated edge node in a bag containing its two endpoints. The size is polynomial in the supplied decomposition and support size.

At a bag B keep:

* a handle bit h(v) for every v in B;
* a marked subset of B and a partition of that subset into active tooth labels;
* for each active label a two-bit flag recording whether any assigned vertex in the processed subtree has handle bit 0 and whether any has bit 1;
* the count of closed teeth saturated at 3, and its parity.

An unmarked vertex belongs to no tooth. All vertices assigned to one active label form one partial tooth, not necessarily connected so far. A closed tooth has no vertex in the bag and can never be used again. It must have both handle bits. Different labels and closed teeth represent pairwise disjoint sets.

A bag of b vertices has at most 2^b handle assignments, at most Bell(b+1) choices of marked subset and partition (include a distinguished unmarked block), at most 4^b flag patterns and 8 count/parity states. Bell(b+1)<=(b+1)^(b+1). The total is 2^{O(k log(k+2))}.

Store the least partial objective value per state, or infinity if unrealizable. Objective terms are x(delta(H)) plus sum of tooth cut weights minus 3 for each closed tooth. The final constant -1 is subtracted at the root.

## 3. Transitions

* Empty leaf: empty state, value zero.
* Introduce vertex v: choose its handle bit; either leave it unmarked, put it in any active label, or create a fresh label. OR its handle-bit flag into that label. No objective charge.
* Introduce support edge uv: add x_uv if h(u) differs from h(v). In addition, if u,v have different tooth labels (unmarked is a special label), add x_uv for each of u,v that is marked. If they share a tooth, add no tooth charge. This exactly counts each tooth cut's contribution.
* Forget vertex v: remove it from the bag. If its active label disappears, require its two-bit flag is 3, increment the saturated closed count, flip parity, and subtract 3 from the objective. Otherwise retain all flags.
* Join: require both child states agree on the bag handle assignment and tooth partition. Identify corresponding active labels, OR their flags, add their saturated counts with saturation at 3, and XOR parities. Sum objective values. Closed teeth in different children remain distinct. All support edges were introduced exactly once so no edge charge is duplicated.

Canonicalize labels by first occurrence in a fixed bag order. Minimize over all transitions producing each state. Introduce and forget steps use at most polynomially many possibilities per state; even a naive pairwise join squares the state bound without changing the 2^{O(k log(k+2))} exponent.

At the empty root require saturated count 3 and odd parity. Subtract 1 from the resulting objective. If the result is negative return that comb using backpointers; otherwise report no violation.

## 4. Correctness

Every complete state history describes actual handle and disjoint tooth sets: a vertex has one label or none, identical active labels are identified only across consistent bag states, and no closed label reappears. At a join, vertices in the intersection of child subtrees lie in the common bag, and the agreed assignment makes identification consistent. Each closed tooth has both handle bits, so root count and parity are precisely the comb requirements. Edge accounting and tooth closure produce its exact slack. Thus a negative reported objective is always a real violation, even though the DP does not impose connectivity.

Conversely, fix any violated comb. Each tooth is connected by section 1. In a tree decomposition the union of the bag subtrees of vertices of a connected set is connected: along every support edge its endpoint bag subtrees intersect, so a connected spanning tree of the set proves the assertion. Consequently a tooth cannot disappear from the active bag and later reappear toward the root, and cannot occupy both branches of a join while missing the join bag. Use its actual tooth labels and handle bits at every node. The fixed comb yields precisely a legal history through the above states, with its exact slack. Therefore the minimum negative slack is attained by the DP whenever any violation exists. Clipping the negative of that minimum below at zero gives exactly the maximum nonnegative violation. For nonviolating points the DP need not compute the least *nonnegative* slack of disconnected teeth, which is irrelevant to separation.

All arithmetic can be exact: clear rational denominators by a common product, whose bit length is at most the sum of input denominator bit lengths. Each partial objective is a sum of polynomially many input contributions and integer tooth penalties, so its bit length is polynomial. The resulting bit complexity and witness reconstruction satisfy the claimed bound.

## 5. Reproduction

[Python implementation](../sims/treewidth_comb_agent17.py) uses the same states on a supplied tree decomposition, with arbitrary bag adjustments and joins. It assigns each support edge to the root-nearest bag containing both endpoints. It returns the minimum slack value rather than reconstructing witnesses; backpointers as described above suffice for reconstruction. Tests compare clipped objective against an independent exhaustive handle/teeth packing recursion. There are 26 feasible random tour mixtures of width <=3, three half-integral cubic examples (including a comb-free extreme), and six arbitrary-rational mixtures of a fractional triangular prism with a tour; all 35 comparisons agree. NetworkX is only used to construct test decompositions; the DP itself uses the standard library. The analytic proof, rather than finite tests, establishes the unbounded parameterized result.
