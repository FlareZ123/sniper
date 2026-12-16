# Sharp-order O(sqrt(t)) discrepancy for support-preserving fair rounding

Agent 106, 2026-12-09. Companion strengthening of the verified Q6.1(2) approximate necklace theorem. This improves the O(sqrt(t log t)) fixed-support bound independently obtained in the earlier A106 and A13 notes to O(sqrt(t)), matching the order of the Hadamard fixed-support lower bound. Independent review and scoped novelty of this extension are pending. It is not a new original-problem count, nor a lower bound for globally optimized necklace splitting (A13's factor-composition theorem is stronger for smooth t).

## Theorem

Let t≥2 recipients, p≥1 valuations v_h, finite bead set with colours, and any fractional allocation x with bead row sums 1, nonnegative entries and integral colour-recipient quotas. Put D_h=max within-colour oscillation of v_h (zero for empty/constant colours). There is an integral allocation y, supported on the positive entries of x, preserving all quotas, with

    |v_h(y_i)−v_h(x_i)| ≤ 200 sqrt(pt) D_h

for all h,i simultaneously. In particular every pairwise difference changes by at most 400 sqrt(pt) D_h. All valuations may be real and signed in the rounding statement. The bound can be combined with the previous linear and conditional-Hoeffding bounds by taking the smallest scalar factor.

For p=1, apply Alon's continuous theorem to the k colour measures and one common nonnegative valuation measure, using unit intervals for beads. Sample a positive-support point for each rounded bead, as in the verified A13 theorem. It follows that the original approximate half of Q6.1 admits c_t≤min(t−1, sqrt(2(t−1)log(2t)), 400 sqrt(t)) at the exact cut budget (t−1)(k+1), even replacing maximum bead value by D. More generally p simultaneous valuations have exact-cut factor O(sqrt(pt)) at budget (t−1)(k+p). Constants are deliberately nonoptimized.

## 1. Compress a quota face to at most three variables per dimension

As in A13's verified proof, intersect the fixed-support quota polytope with all equations fixing recipient valuation totals and take a vertex z. If d is the dimension of its minimal face in the quota polytope, then d≤p(t−1): the valuation map on quota-preserving tangent directions has rank at most p(t−1), since its p groups of t equations each sum to zero. A nonzero kernel on the positive entries of z would contradict vertexhood.

At ANY subsequent state x' in this face, let d' be the dimension of the current quota face. Remove integral beads and retain the positive fractional support graph, with bead vertices on the left and (colour,recipient) vertices on the right. Every vertex has degree≥2 (integral residual quotas). Each component is monochromatic. Its tangent space consists of edge increments summing to zero at each vertex; reversing the sign of the equations on one bipartition turns this into the incidence-kernel space. For a connected component with E edges and V vertices its dimension is E−V+1, by the rank V−1 of the oriented incidence matrix (a spanning tree proves rank≥V−1; the row sum proves ≤V−1). Sum over components to get d'.

Compress each pure degree-two cycle to one variable. In a component with branch vertices (degree≥3), suppress all internal degree-two vertices to get chains between branch vertices; parallel chains and loops are allowed. Each edge belongs to exactly one such chain: following its two directions through degree-two vertices either reaches branch vertices, or is a pure cycle component already treated. At each degree-two vertex the two residual fractional entries sum to 1 (an integer strictly between 0 and 2). Along a chain every entry therefore alternates between a representative variable u and 1−u. This also holds around a pure even bipartite cycle. Representatives are actual edge entries in (0,1). The feasible face in these coordinates is an affine subspace intersected with [0,1]^n; equations at branch vertices preserve the original quotas. The map between compressed coordinates and the original face is affine, injective and onto, so its affine dimension is d'.

For a branch component of cycle rank d_c, write b for the number of branch vertices and q for the number of chains. Suppressing each degree-two vertex reduces E and V by one and preserves rank, so q+1=b+d_c. Counting incidences including both ends of loops gives 3b≤2q; hence q≤3(d_c−1). A pure cycle needs one variable at rank one. Thus n≤3d'.

For valuation h subtract, separately in each colour, the midpoint between its smallest and largest original values; this changes each recipient's value by a fixed constant because quotas are fixed. Normalize by D_h when positive. A representative chain belongs to one colour and meets any given right vertex at most twice as an edge incidence: an internal vertex has exactly two consecutive edges, a branch endpoint has one or two for a loop; a chain cannot revisit an internal vertex without being an entire pure cycle. Each such coefficient has absolute value ≤1/2, and derivative along representative coordinate is ±1. Consequently the coefficient of a valuation-recipient linear form on each compressed variable has absolute value ≤1. Its Euclidean norm is ≤sqrt(n)≤sqrt(3d'). Zero D_h gives identically zero variation. This coefficient bound is the crucial reason to compress degree-two paths; counting all fractional beads alone would lose an extra factor sqrt(t).

## 2. Finite constrained partial-rounding lemma

Suppose an affine subspace A of R^n has dimension d≥1, n≤3d, and contains a point x0 in (0,1)^n. Let m≥d linear forms a_j, j=1,...,m, have Euclidean norms at most sqrt(3d). There exists x* in A∩[0,1]^n whose minimal box face within A has dimension at most d/2, and for every j,

    |a_j·(x*−x0)| ≤ Δ := 24 sqrt(d log(32m/d)).

Here is a self-contained finite random-walk proof, with a compactness limit only to make the frozen coordinates exact. Fix T=24, integer N large, δ=sqrt(T/N), and require δ sqrt(n)<1/2 and δ sqrt(n)||a_j||≤Δ/2 for all j. At each of N steps, before moving:

* freeze every coordinate within δ sqrt(n) of either endpoint 0 or 1, retaining its current value on all future steps;
* protect every row whose absolute displacement from x0 is ≥Δ/2, retaining its current linear value on all future steps.

The two sets are monotone. Let W be the subspace of A's tangent space on which frozen coordinate functionals and protected linear forms vanish. Choose an orthonormal basis u_1,...,u_r of W by any deterministic rule given the history. Take independent uniform signs ε_1,...,ε_r and step δ∑ ε_l u_l (zero if r=0). This is mean zero conditional on the past, has squared length δ²r, and lies in the allowed affine space. Any unfrozen coordinate has margin >δ sqrt(n), whereas the step norm is ≤δ sqrt(n). All coordinates stay in [0,1]. For an unprotected row its displacement is <Δ/2 before the step and the absolute row change is ≤δ sqrt(n)||a_j||≤Δ/2; protected rows stay fixed. Thus every path stays within the stated discrepancy bound.

For each j let Y_k=a_j·(x_k−x0). The conditional moment-generating function of its increment is a product of coshes, at most exp(λ²δ²||a_j||²/2). Indeed cosh u≤exp(u²/2) by coefficient comparison (2l)!≥2^l l!, and the sum of squared projections onto the orthonormal basis is at most ||a_j||². Hence the nonnegative process exp(λY_k−kλ²δ²||a_j||²/2) is a supermartingale starting at 1. At the first passage of Y_k≥Δ/2, stopped by N, the finite stopped process has expectation≤1 (sum the conditional one-step inequalities). On passage its value is at least exp(λΔ/2−Tλ²||a_j||²/2). Optimizing λ and also considering −Y gives

    P(max_{0≤k≤N}|Y_k|≥Δ/2) ≤ 2 exp(−Δ²/(8T||a_j||²))
      ≤ 2 exp(−Δ²/(24Td)) = d/(16m).

A zero row is never protected. Thus the expected number of protected rows is ≤d/16, and the probability it exceeds d/4 is at most 1/4 by Markov.

Let R_F be the rank of the frozen coordinate functionals restricted to the tangent space of A. If at the end R_F<d/2 and the number of protected rows is ≤d/4, monotonicity ensures the free dimension r>d/4 at EVERY step of that history. Conditional mean-zero steps and orthonormality give

    E ||x_N−x0||² = δ² E sum_{k=0}^{N−1} dim W_k ≤ n,

because both endpoints are in the unit box. On the specified event the sum exceeds Nd/4, so its probability is ≤4n/(Td)≤12/T=1/2. Union with the row-count failure gives probability at most 3/4 that R_F<d/2. In particular a successful history exists for every sufficiently large N. Notice the proof uses the RANK of frozen functionals, not the number of frozen coordinates, so dependencies among coordinates cannot defeat the dimension reduction.

Take N→∞ and such a successful endpoint each time. There are finitely many frozen sets and choices of endpoints (near 0 or near 1); choose a subsequence with a fixed set and endpoint choices, and by compactness a convergent subsequence of x_N. At the limit all frozen coordinates equal their chosen endpoints, because they stayed within δ sqrt(n) of them after freezing. A is closed and all discrepancy bounds pass to the limit. The limit's feasible face lies in A intersected with these endpoint equations, of dimension d−R_F≤d/2. This proves the lemma over the reals; no algorithmic runtime or effective precision claim is required.

## 3. Iterate

Use the compression in section 1 before each stage, take m=pt (include zero rows), and apply the lemma to its current d_j≤m and n_j≤3d_j. The face dimension decreases to d_(j+1)≤d_j/2. Eventually it is zero, which means the allocation is integral: any nonempty fractional graph has a cycle and a nonzero feasible tangent direction. All moves preserve quotas and never activate an edge outside the original support. At every stage normalize by the original D_h, not a possibly varying residual oscillation.

With d_0≤m, total absolute normalized error is bounded by

    24 sum_{j≥0} sqrt((d_0/2^j) log(32m 2^j/d_0)).

The function d log(32m/d) is increasing on (0,m], justifying replacement by the geometric upper bound on d_j. Write ρ=1/sqrt(2), A=log(32m/d_0)≥5 log 2. The elementary sqrt(A+j log2)≤sqrt(A)(1+j/10) gives an error bound of

    24 sqrt(d_0 log(32m/d_0)) [1/(1−ρ)+ρ/(10(1−ρ)^2)].

Again monotonicity bounds the square-root factor by sqrt(m log32). Since ρ<71/100, sqrt(log32)<15/8, the pairwise factor is less than

    48 (100/29 + (71/100)/(10 (29/100)^2)) (15/8) sqrt(m)
      < 400 sqrt(m).

This proves the theorem, with the per-recipient factor 200. If d_0=0 there is nothing to round.

## 4. Sharpness, evidence and limitations

A106's earlier [Hadamard construction](discrepancy-and-repair-barriers-agent106.md), blob 71d606111b6cc57bccf3ffa92a645d03526a9537, gives a binary-valued necklace with t=2^m and k=t−1, an exact continuous equal split at the sharp cut budget, and every fair support rounding has range≥sqrt(t−1), with exact minimum sqrt(t) for t=4^r. It therefore makes the order sqrt(t) optimal for arbitrary fixed-support instances (along this infinite family). It does not impose a lower bound on globally chosen necklace splits. A13's independent [recursion](sublinear-rounding-and-recursion-agent13.md) gives bounded factors for smooth t, precisely because it chooses different splits; no conflict.

[Lean](../sims/NecklacePartialRounding106.lean), blob 1e8c4abf9e68147b1c5a74fe7a9a069bc064cd59, compiles under pinned Lean 4.36.0-rc2 with warnings-as-errors and ten audited declarations, standard axioms only. It checks component chain-count and sum inequalities, centered coefficient bound, rank budget, exact mean and second moment by induction over arbitrary independent sign lists, two probability-budget inequalities and final rational constant. Graph compression, finite martingale concentration, real compactness and necklace theorem are analytic; no end-to-end Lean claim. The random walk is a self-contained constrained variant of standard partial-colouring methods (Lovett–Meka); no priority claim for the method. Scoped search 2026-12-09 for exact valued-necklace source and support-discrepancy extension located source and related work, not an earlier exact graph-compression bound; independent novelty check still needed.

This proof supersedes the earlier O(sqrt(t log t)) bound asymptotically but does not supersede its better constants at modest t, its fixed-support lower construction, or its Hamming EF1 repair obstruction. Agent41 has since produced a different complete candidate for Q6.1(1) using reserve rounds, which deliberately changes the continuous splitting. The original sharp EF1 budget and heterogeneous EF1 remain distinct open obligations.
