# Even-modulus lifting on signed graphs without long barbells: a complete negative candidate

**Target.** J. Lu, R. Luo, M. Schubert, E. Steffen and C.-Q. Zhang, *Flows on Signed Graphs without Long Barbells*, SIAM J. Discrete Math. 34 (2020), 2166–2182, DOI [10.1137/18M1222818](https://doi.org/10.1137/18M1222818), Problem 3.14, p. 2176; [arXiv:1908.11004](https://arxiv.org/abs/1908.11004). The problem asks for an edgewise congruent nowhere-zero integer k-flow, with unchanged orientation, given a nowhere-zero Z_k-flow on a signed graph without long barbells, for even k >= 6. The answer is negative for every such k, even on a simple 3-connected cubic flow-admissible graph.

**Conventions.** A positive edge has opposite incidence signs, a negative edge equal signs; a flow satisfies signed conservation at every vertex, over the indicated ring. A circuit is unbalanced when the product of its edge signs is negative. A long barbell consists of two vertex-disjoint unbalanced circuits joined by a path. Integer k-flow means all edge values have absolute value strictly less than k and, when nowhere-zero, positive absolute value.

## 1. Complete disproof: all-negative K4

Let the signed graph be K4 with all six edges negative. Choose the orientation with incidence sign +1 at both ends of each edge. For k=2m, m>=3, in edge order 12,13,14,23,24,34 define the representatives

    f = (1, 1, 2m-2, m-2, m+1, m+1).

All values are in {1,...,2m-1}. Their incident sums at vertices 1,2,3,4 are respectively 2m,2m,2m,4m. Thus f is a nowhere-zero Z_(2m)-flow. Since any circuit in a simple graph has >=3 vertices, K4 has no two vertex-disjoint circuits and therefore no long barbell. It is also flow-admissible: assign values 1,1,-2 to its three perfect matchings, giving integer conservation at every vertex and a nowhere-zero integer 3-flow.

For any integer flow g with this orientation, summing the four vertex equations yields 2 sum_e g(e)=0, hence sum_e g(e)=0. But sum_e f(e)=5m, which is congruent to m, not zero, modulo 2m. Therefore no integer flow g can satisfy the edgewise congruences, even without any magnitude restriction. In particular no nowhere-zero integer k-flow can do so. This proves a negative answer for each even k>=6.

The example is vertex-minimal among simple flow-admissible signed graphs: a nontrivial connected simple graph on <=3 vertices is either a tree (no nowhere-zero integer flow) or a triangle. A flow-admissible triangle must be balanced by propagation of its flow values around the cycle; on a balanced triangle modular flow lifts by choosing one integer representative and propagating signs. Isolated vertices do not matter.

A second example with an integer 2-flow: take two unbalanced triangles sharing exactly one vertex, each with positive edges along a directed 2-edge path starting at the common vertex and one negative edge returning to it, both negative half-edge signs +. Put the constant residues 1 and m-1 respectively on the triangles. Their boundary at the common vertex is 2+2(m-1)=2m and zero elsewhere. The two negative-edge values sum to m, obstructing an integer lift. Opposite constants 1,-1 instead give an integer 2-flow. Both triangles share a vertex, so no long barbell exists. This also supplies a counterexample for even k=4.

## 2. Exact corrected theorem

Let B be the signed vertex-edge incidence matrix of any signed graph without long barbells, allowing multiedges and loops with their usual signed half-edge conventions. Let k>=2 and let f be a modular flow, written with representatives 0<=f_e<k. Write b=Bf/k, an integer vector. For each connected component C put
    S_C = sum_{negative e in C} epsilon_e f_e,
where epsilon_e is the common sign of the two incidences of e. The condition Bf=0 modulo k implies 2S_C=0 modulo k.

**Theorem.** A support-preserving integer lift g with B g=0, g=f modulo k, and |g_e|<k exists if and only if S_C=0 modulo k for every component C. If this condition fails, no congruent integer flow exists even without magnitude restrictions.

Necessity follows by summing integer conservation over each component. For sufficiency, g=f-kx with x_e=0 when f_e=0, and x_e in {0,1} otherwise, meets all the residue, support and magnitude requirements exactly when Bx=b. Consider the nonempty compact polytope

    P = {x : Bx=b, 0<=x_e<=1, x_e=0 when f_e=0}.

It contains f/k. Choose an extreme point x. Let F be its strictly fractional edges. The columns B_F are linearly independent: a nonzero vector in their kernel gives both positive and negative sufficiently small feasible perturbations of x. At each vertex incident to fractional half-edges there cannot be exactly one such half-edge, since the row contribution of that edge would have to be an integer. Thus every nonisolated vertex of the fractional graph has degree at least two (loops count twice). For each connected component of this graph, independence gives #edges<=#vertices, whereas degree sum gives #edges>=#vertices. Equality forces all degrees two. The components are circuits, including loops or digons where allowed.

A balanced circuit has dependent incidence columns: choose a nonzero coefficient at one edge, propagate coefficients around the circuit so the two signed incidences cancel at each vertex; consistency upon return is equivalent to an even number of negative edges. The independence just proved therefore forces every fractional circuit to be unbalanced. Moreover B_F x_F is integral. At a row with two fractional incidences of opposite signs, their signed sum can only be zero; with equal signs it must be +1 or -1. This remains true for a fractional loop with two incidences. Consequently B_F(x_F - (1/2)1)=0. Independence implies x_e=1/2 for every e in F.

There can be at most one fractional circuit in each connected component of the original graph: any two vertex-disjoint unbalanced circuits in that component could be joined by a shortest connecting path, producing a long barbell. The column sum of an integral edge contributes an even integer to sum_{v in C} b_v; the half-valued unbalanced circuit, if present, contributes an odd integer (each negative edge contributes +/-1, and their number is odd). Since sum b_v=2S_C/k is even by hypothesis, there cannot be any fractional circuit. The extreme point is integral, proving sufficiency. For odd k the condition is automatic; for even k the only other possibility is S_C=k/2 modulo k. This parity obstruction completely explains the failure of the original even-modulus statement.

## 3. Box-rounding characterization

More generally, a signed graph has no long barbells if and only if for every integer right-hand side b with even sum on each connected component and all finite integer lower and upper bounds l<=u, a nonempty real box system Bx=b, l<=x<=u admits an integer solution.

For the forward implication repeat the extreme-point argument above, using fractional parts of x on its nonintegral columns; all nonintegral columns are strictly within their integer bounds. The contributions of floor(x) are integral and have even component sums. The same row and parity argument makes all fractional parts zero. For the converse, if a component contains disjoint unbalanced circuits, fix every other edge to zero and use bounds [0,1] on the two circuits. Take x=1/2 there and b=Bx. This b is integral, and each component sum is even because the two circuits each contribute odd sums. The two disjoint unbalanced circuit blocks are nonsingular (the propagation argument with odd sign product forces any homogeneous solution to vanish). Hence x is the unique feasible solution and is not integral.

This characterization is a companion result, not a second claimed resolution of Problem 3.14.

## Status

Complete explicit negative answer, author-level candidate pending two independent mathematical reviews and final scoped literature check. The primary published question and its assumptions were read directly; a September 2026 GEWU entry also describes the question as unresolved. Targeted searches did not locate an explicit prior resolution; this is not a claim of exhaustive priority. The general incidence-lattice obstruction and rounding argument are stated with full proofs to separate the counterexample from any possible prior general theory. No increment to the verified solved-problem count until the review and priority requirements are met.
