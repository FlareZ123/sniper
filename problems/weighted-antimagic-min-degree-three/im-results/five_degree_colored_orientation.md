# Arbitrary colored residue pairs at constrained degree five

> The later [degree-four theorem](four_degree_colored_orientation.md) lowers the constrained degree threshold from five to four through neutral maximum-cut repairs. The shorter locally maximal-cut proof below remains valid.

Agent 145, 14 December 2026. Author-level supporting theorem for the
weighted-antimagic minimum-degree-three investigation. This result solves a
residue-allocation subproblem. It does not by itself give a weighted-antimagic
labeling theorem or settle the original conjecture.

## The theorem and the stronger structural hypothesis

Let K be a finite loopless multigraph with t edges. Give each edge a prescribed
sum c(e) in F_3, and let c_i count the edges with target i. A pool of 2t distinct
integer labels has balanced residue counts r_0,r_1,r_2, meaning that each two
counts differ by at most one. Assume the necessary total congruence

    sum_i i*c_i = sum_j j*r_j  (mod 3).

Let S be a set of constrained vertices, and give every vertex an arbitrary
base residue z_v.

**Theorem 1 (bipartite supporting subgraph).** Suppose K has a bipartite
spanning subgraph L such that every vertex of S has degree at least three in
L. Then the physical labels can be partitioned into pairs and placed at the
two endpoints of the edges of K so that every edge has its prescribed sum
and every vertex in S has nonzero final residue.

**Corollary 2 (constrained degree five).** The conclusion of Theorem 1 holds
whenever every vertex of S has degree at least five in K.

The graph K itself may be nonbipartite, all three target classes may occur,
S may equal the entire vertex set, and no unconstrained root is required.
Only the vertices of S require the degree-five hypothesis. Degrees count
parallel edges, and parallel pairs are permitted as cycles of length two.

## 1. Balanced quotas remain usable on a subgraph

The balanced-pool result in `balanced-residue-pairs-agent145.md` supplies the
maximal mixed quotas

    X = min_i(r_(2i)+c_i),
    x_i = (2c_i+X-r_(2i))/3.

Indices of residues are read modulo three. These quotas are integers in
[0,c_i]. Any choice of exactly x_i edges of target class i may receive mixed
endpoint residues (2i+1,2i-1); the other edges receive equal residues (2i,2i).
The resulting endpoint residue counts are precisely r_0,r_1,r_2.

The quotas satisfy 3x_i >= 2c_i-1 for every i, and 3x_a >= 2c_a for at least
one class a. Consequently, for any integers 0 <= e_i <= c_i,

    3 sum_i min(x_i,e_i) >= 2 sum_i e_i-2.             (1)

Indeed the summand for class a has no rounding loss and each of the other
two has loss at most one. Crucially, e_i may count only a subset of the edges
of class i. The quotas in (1) are still computed from all of K, not from L.

For A subset S, let e_i(A) count the distinct edges of L of target class i
incident with at least one vertex of A. Since the L-degree sum on A is at
least 3|A| and an edge is counted at most twice in that sum,

    2 sum_i e_i(A) >= 3|A|.

Together with (1), this gives

    3 sum_i min(x_i,e_i(A)) >= 3|A|-2.

The left side is divisible by three. Therefore

    sum_i min(x_i,e_i(A)) >= |A|  for every A subset S. (2)

## 2. A bipartite owner graph

Use the finite flow network with capacity one from the source to each vertex
of S, large-capacity arcs from a vertex to each incident L-edge node, capacity
one from an edge node to its target-class node, and capacity x_i from class i
to the sink. For a source-side subset A of S, the minimum further cut cost
through each class is min(x_i,e_i(A)). Thus every source-sink cut has capacity
at least

    |S|-|A| + sum_i min(x_i,e_i(A)) >= |S|.

The source cut has capacity |S|. Integral max-flow therefore assigns one
incident edge of L to every vertex of S, with no edge assigned twice and no
more than x_i chosen edges of class i. Call each assigned vertex the owner
of its selected edge, and let B be the selected edge set.

Every S vertex owns exactly one edge of B; vertices outside S own none.
If a connected component C of B contains s constrained and r unconstrained
vertices, it has exactly s edges. Connectedness gives

    s >= s+r-1,

so r <= 1. If r=1, C is a tree with one unconstrained root. If r=0, C is
unicyclic. As B is a subgraph of the bipartite graph L, the unique cycle in
the second case has even length. Isolated unconstrained vertices are harmless
rooted trees; there are no isolated constrained vertices in B.

Extend B arbitrarily to a mixed set M containing exactly x_i edges of every
class i. This is possible because B used at most x_i of the c_i edges of
that class. The additional edges need not belong to L.

## 3. Signs for every base assignment

Start with baseline

    b_v = z_v + sum_(e incident v) 2c(e).

A mixed edge contributes +1 at one endpoint and -1 at the other, in addition
to that baseline. Fix these opposite signs arbitrarily on M minus B and
absorb their contributions into the bases. Equal-pair edges need no further
choice. It remains to sign the components of B for arbitrary effective bases.

For a rooted tree, process vertices toward its unconstrained root. At each
constrained vertex, its last unassigned parent edge gives two distinct choices
of contribution. At most one makes the final residue zero, so a permissible
choice always exists. No condition is imposed on the root.

For an even unicyclic component, first process attached trees toward the
cycle by the same rule. Write successive cycle-edge signs as s_i in {1,-1},
with opposite contributions at the two ends of each edge. At the ith cycle
vertex the required condition has the form

    b_i+s_i-s_(i-1) != 0  in F_3.

At a zero base a sign change is required. If the number of zero bases is
even, change signs exactly at those vertices; this closes consistently around
the cycle and every nonzero-base vertex keeps its nonzero base. If the number
of zero bases is odd, at least one vertex has nonzero base because the cycle
length is even. Change also at one such vertex. There are now evenly many
changes, and the initial sign can be chosen so that the extra change has the
permitted direction at that one nonzero-base vertex. The other nonzero-base
vertices have no change. All cycle conditions therefore hold.

The quota equations supply exactly r_j endpoint slots of residue j. Assign
the actual distinct labels of that residue bijectively to those slots. This
realizes the prescribed edge sums and all required nonzero vertex residues,
proving Theorem 1. The empty set S is immediate from the balanced-pool result.

## 4. A locally maximum cut proves the degree-five corollary

Choose a cut of K for which no single-vertex flip increases the number of
crossing edges. Such a cut exists: start with any partition and repeatedly
perform an improving flip. Each flip strictly increases the integer number
of crossing edges, which is bounded by t.

Let L consist of the crossing edges, retaining all vertices of K. If a vertex
v had fewer crossing than noncrossing incident edges, flipping v would
increase the cut, contrary to its local maximality. Hence

    d_L(v) >= ceil(d_K(v)/2).

For every constrained vertex with d_K(v) >= 5, this gives d_L(v) >= 3. The
graph L is bipartite by its construction, so Theorem 1 applies. This proves
Corollary 2.

The argument requires only a locally maximum cut, not an algorithm for a
globally maximum cut. It consists of a finite sequence of improving flips,
one integral flow, and explicit tree/cycle signing.

## 5. Scope of the advance

This establishes an unrestricted colored residue-allocation theorem at
constrained degree five, improving the direct degree-six two-owner argument.
It also applies below that threshold whenever an appropriate bipartite
supporting subgraph L is available. The previously established rooted
three-cut theorem supplies a different sufficient condition at degree three.

The present result does not settle the arbitrary-colored degree-three or
degree-four problem. A locally maximum cut of a degree-four graph guarantees
only two crossing edges at a vertex, which is insufficient for the estimate
used in (2). This observation is a limitation of this proof, not a
counterexample to either lower-degree assertion.

Nor does this residue theorem separate equal-residue vertex sums numerically,
control an exceptional leaf, or furnish a complete labeling of an arbitrary
graph of minimum degree three. Its arguments are analytic. No end-to-end
Lean formalization or independent persistent-identity review is asserted.

The only reused arithmetic input is the balanced-pool quota formula in
`balanced-residue-pairs-agent145.md`. The extension is the observation that
the full-graph quotas support the one-owner flow inside a bipartite subgraph,
together with the locally maximum cut reduction from degree five.
