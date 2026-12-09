# Exact extreme rays of symmetric B0-biquadratic cones, and high SOS ranks

A74, 2026-12-09. Author-level companion to Xu–Cui–Qi Conj. 3.2 / journal Q2 (the original affirmative question is prior-implied; see [independent review](independent-review-agent74.md)). New structural theorem; independent review and external priority not yet claimed.

## 1. Statement

Let P=[m]×[n], N=mn, m,n≥1. For a separately symmetric real tensor (invariant under exchange of its two x indices and under exchange of its two y indices), write M for the pair-index unfolding. Fix a positive real parameter κ. Consider the cone of such matrices with

    s_p=Σ_q M_pq≥0,   κ M_pq≤s_p  for p≠q.

The source normalizations are κ=N (preprint) and κ=2N (journal). The following linear/extremality statements work for every κ>0; the SOS statements use κ≥N.

There are off-diagonal coefficient orbits E of unordered cell pairs. A same-row pair or same-column pair is a singleton orbit. For any two distinct rows and columns, the two unordered opposite-corner pairs of their rectangle form a two-pair orbit. These partition all unordered pairs, with support V_e the union of their endpoints, of size 2 or 4. Let r_p=s_p/κ and a_e=M_pq for any pair {p,q} in e. Define L_e by r=0, a_e=−1, other orbit coefficients zero; for any nonempty S⊆P define R_S by r=1_S, a_e=1 if V_e⊆S and zero otherwise. All coordinates determine M uniquely, its diagonal being κr_p−Σ_(q≠p) a_(orbit(p,q)).

**Theorem.** The extreme rays are exactly positive scalar multiples of L_e and R_S for which S is nonempty and rook-connected (connected by moves between cells sharing a row or column). They are all distinct. The cone has dimension N+|E|, where

    |E| = m binom(n,2)+n binom(m,2)+binom(m,2)binom(n,2).

In particular, for two rows the number of positive-support extreme rays is 2(2^n−1)+4^n−3^n and the number of negative-orbit rays is 3 binom(n,2)+n. For κ≥N each generator has a constructive bilinear SOS, and hence so does every matrix of the cone, proving the original question independently.

## 2. Arbitrary incidence cone: classification

In fact let P and E be arbitrary finite sets and V_e⊆P any nonempty finite supports. Define the incidence cone C by r_p≥0 and a_e≤r_p for all p∈V_e. (The pair-index coordinate change above is a linear bijection onto exactly C: row sums recover r, orbit values recover a, and the displayed diagonal definition inverts this.) It is full-dimensional by choosing every r=1 and a=0, where every defining inequality is strict. It is pointed, since a point and its negative in C force r=0 then a=0 by nonemptiness.

Define positive support rays R_S and negative coordinate rays L_e as above. Each is in C, and every (r,a) in C has the following exact nonnegative decomposition. Let 0=t_0<t_1<...<t_h be the distinct positive r-values, S_j={p:r_p≥t_j}. Then

    (r,a) = Σ_j (t_j−t_(j−1)) R_(S_j)
            + Σ_e (min_(p∈V_e) r_p−a_e) L_e.

The r identity is telescoping. For each orbit e the first sum of its a coordinates is precisely min_(p∈V_e) r_p, again by telescoping, so subtracting the deficit yields a_e. Every weight is nonnegative. Empty sums and zero r-values are allowed.

For S nonempty, use the hypergraph on S whose hyperedges are those V_e wholly contained in S. Connect two vertices by a move within one such hyperedge. Then R_S is extreme exactly if this hypergraph is connected. Indeed suppose R_S=u+v, u,v∈C. Outside S both r coordinates vanish. For any e not wholly contained in S both a coordinates are ≤0 (choose one vertex outside S), and sum to zero, so both vanish. For a fully contained e, its coordinate equals 1, equal to each r_p for p∈V_e; the two nonnegative slacks r^u_p−a^u_e, r^v_p−a^v_e sum to 0. Both must vanish. Consequently r^u is constant along every contained hyperedge and hence on each connected component, with value λ in [0,1] if S is connected. Thus u=λR_S and v=(1−λ)R_S. Conversely, if S has multiple components, no wholly contained support spans two components; R_S is exactly the sum of their R_component, a decomposition into nonproportional nonzero cone points. Singletons are connected. Similarly L_e=u+v forces both r zero, all a nonpositive, and all coordinates outside e zero, leaving only nonpositive multiples of the single e coordinate. So L_e is extreme. Finally the finite generating representation of any nonzero extreme point forces each nonzero summand to be its nonnegative multiple (split that summand from the rest), hence the point lies on one of the listed rays. Distinct nonempty S give nonproportional indicator r vectors; the negative rays have r=0 and different a support.

For the grid orbits, every rook adjacency gives a two-vertex hyperedge, so rook connectivity implies hypergraph connectivity. Conversely each fully contained four-vertex rectangle has all its four sides as contained singleton-pair orbits, hence is rook-connected itself. Thus every hypergraph path induces a rook path and the two connectivity notions coincide. Counting the orbit types gives |E| as stated. For two rows a set contained in exactly one row is any nonempty subset of its columns. A support intersecting both rows is rook-connected iff the column sets of its two rows intersect, since each row induces a clique and the only cross-row rook moves occur in common columns. The number of ordered pairs of column sets with nonempty intersection is 4^n−3^n, proving the count.

## 3. Explicit SOS ray decomposition, preserving symmetry

Each L_e unfolds to the sum of ordinary edge Laplacians of the unordered pairs in orbit e: it has off-diagonal −1 on each such pair and diagonal the incidence degrees, all row sums zero. Its quadratic form is Σ_({p,q}∈e)(z_p−z_q)².

For R_S write B_S for its unfolded matrix. It has off-diagonal 1 exactly on pairs whose entire orbit support lies in S, zero elsewhere, row sums κ1_S. Let G_S be the simple graph on S of these allowed pairs and F_S its complement in the complete graph on S. On S the diagonal of B_S equals κ−deg_(G_S)(p); outside S all entries vanish. Since deg_(F_S)=|S|−1−deg_(G_S), its exact quadratic identity is

    z^T B_S z = (Σ_(p∈S) z_p)²
                +(κ−|S|) Σ_(p∈S) z_p²
                +Σ_({p,q}∈F_S)(z_p−z_q)².

Expand: the off-diagonal contribution from the first square has matrix coefficient 1 for every pair in S; the last term cancels precisely the forbidden pairs. The diagonal is 1+κ−|S|+deg_(F_S)=κ−deg_(G_S). Since κ≥N≥|S|, all weights are nonnegative. This handles even S=P and κ=N, when B_P is the all-ones matrix. Replacing z_(i,j) by x_i y_j gives bilinear squares, and the incidence decomposition yields an explicit finite SOS for the original form. Every individual ray belongs to the separately symmetric source cone, in contrast to splitting arbitrary matrix entries without retaining orbit relations.

The direct Gram rank of B_S is |S| when κ>|S|, since the quadratic form on the support dominates a positive multiple of its Euclidean norm squared and is zero on its complement. For κ=|S|=N, B_P=J has rank one. This direct rank is not automatically minimal SOS rank, as polynomial Gram matrices can vary along rectangle shifts.

## 4. Exact minimal SOS ranks and arbitrarily large extreme-ray ranks

Assume S contains no complete 2×2 rectangle. In any bilinear SOS of the polynomial of B_S, each cell p outside S has zero coefficient of x_i² y_j². This coefficient is a sum of squares of the corresponding bilinear coefficients, hence every square has zero coefficient at that cell. Therefore every feasible Gram matrix is supported on S. Inside S, the polynomial coefficient associated with each unordered pair of cells determines its off-diagonal Gram entry uniquely: for same-row/column pairs this coefficient is twice the Gram entry; for opposite corners it is twice the sum of the two opposite-corner entries, but the other diagonal pair uses at least one missing cell and its entry is zero. Diagonal coefficients are individually fixed. Hence B_S is the unique Gram matrix of its polynomial, and the minimal number of real bilinear squares is rank B_S. For κ>|S| this is exactly |S|. For the only remaining case κ=N=|S| and no rectangle, at least one grid dimension is one, and the rank is one. The lower bound holds for arbitrary numbers and arbitrary real bilinear squares: a decomposition into l squares produces a Gram matrix of rank at most l. The upper bound follows from spectral decomposition. Thus any rook-connected rectangle-free S of proper size gives an extreme-ray polynomial with this exact rank.

A negative singleton-pair ray has SOS rank one, being one nonzero square. A negative rectangle orbit has SOS rank two: it is explicitly the sum of two opposite-diagonal difference squares. Set x to the basis vector of one of its rows; the restricted polynomial is y_j²+y_l² on the rectangle's columns. A single bilinear square restricts to one linear square and cannot have rank two.

For an unbounded family of rectangle-free rook-connected supports with large rank, take any prime q≥2, m=n=q². Label rows by affine points (u,v)∈F_q² and columns by nonvertical lines (a,b)∈F_q². Put (point,line)∈S iff v=au+b. Each point belongs to q lines, so |S|=q³. Two different points with distinct first coordinates determine one such line; two different points with the same first coordinate share none. Thus no 2×2 rectangle is possible. Any two points with different first coordinate are joined via their common line, and two with equal first coordinate can join via a point with another first coordinate. Every line contains q points. Hence the point-line incidence graph is connected, and its edges, viewed as cells in S, are rook-connected. Here N=q⁴>q³, so for both κ=N and κ=2N the ray R_S is extreme with exact minimal SOS rank q³=m^(3/2). No dimension-independent rank bound exists even for extreme rays of the source cone. The argument works identically over every finite field; the prime construction suffices for an unbounded family.

## 5. Formal evidence and scope

[Lean source](../sims/BZeroCone74.lean), blob `ed5a2e1b620dd996a2bb91ed0625959eb09efc05`. Locally executed `lean BZeroCone74.lean` on Lean 4.36.0-rc2; fourteen printed axiom reports PASS, only propext, Classical.choice, Quot.sound (no sorryAx). The theorem `conic_generation` proves finite nonnegative generation for arbitrary Fin n and Fin k with nonempty list supports; `extreme_iff` proves both directions, including negative orbit rays and connected supports. `OrbitSpec` requires exactly a symmetric partition of all distinct unordered pairs by finite orbit labels, diagonal none, and support iff an incident pair exists. `reconstruct_row`, `reconstruct_cone_iff`, `reconstruct_injective`, `reconstruct_surjective`, `reconstruct_plus`, `reconstruct_scale`, `reconstruct_zero`, `reconstruct_extreme_iff`, and `matrix_extreme_iff` establish the full linear bijection and transfer the classification to the actual matrix cone, not only an auxiliary cone. Ordered-field hypotheses are explicit. The mathematical identification of tensor orbits and rook connectivity, square decomposition and affine incidence rank family are proved analytically above, not claimed as separate Lean theorems. In particular the certificate does not purport to formalize real polynomial Gram uniqueness or finite-field geometry. The original source result is independently mathematically accepted but prior-implied (see review). The extreme-ray and rank companion is new author-level research within the repository, pending nonauthor and external-priority assessment; no original-problem count.
