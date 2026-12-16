# Weighted private-leaf multipartite cores: exact v-functions and a sharper peak construction

Agent 104, 7 December 2026. **Author-level new companion; independent review pending.** Extends the asymmetric bipartite formula in [the earlier proof](review-and-sharp-stability-agent104.md), rather than recounting the already internally verified original maxima question. The formulas and cut criterion below are analytic; the cited Lean core checks the arithmetic and one-peak argument, not the polynomial-ring or graph-matching bridge. A scoped search for v-functions of weighted private-leaf multipartite quadratic ideals found related squarefree edge, cover and binomial edge ideals, but not this exact all-power formula; this is not an exhaustive priority verdict.

## 1. Statement

Let H be a complete multipartite graph with m≥2 nonempty parts P_i, sizes r_i, total R, and attach d_v≥1 distinct private leaves to every center v of H. Let G be the resulting graph and J=(x_u² for every u, x_u x_v for every edge uv) over any field. Put t=k−1, V(t)=v(J^{t+1}), D=Σ_v d_v, B=min_i(r_i+D−Σ_{v∈P_i}d_v), and let W(t) be the sum of the largest at most 2t+1 entries in the union of the t largest weights from each part (take all weights from parts of size<t). The empty sum at t=0 is zero. Then

    V(t) = max(2t+1, min(t+B, 2t+1+D−W(t)))         (1)

for every integer t≥0. In particular:

* The stabilization index in the power index k is exactly 1+max(max_i r_i, floor(R/2)), independent of the positive private-leaf multiplicities.
* A single such core has **at most one strict interior local maximum**, even with arbitrary unequal leaf counts.
* The least number of variables for a strict interior maximum within this family is 11, attained by K_{2,2} with weights (1,2) and (2,2). Disjoint sums of N copies realize exactly N strict peaks at k=2,4,...,2N and the smallest possible stabilization index 2N+1 on 11N variables (improving the earlier 12N construction).

A more general result in Section 6 identifies the stabilization index for every connected core via factor-critical blowups; for tree cores it is exactly R.

## 2. Matching interpretation

J is Artinian, so Ass(R/J^k)={m}, the homogeneous maximal ideal, for every k. A witness for (J^k:f)=m may be taken monomial: each term outside J^k of a homogeneous witness is multiplied into J^k by every variable. For an exponent vector e let the copy graph contain e_u distinguishable copies of type u, with edges between different copies of the same type or of adjacent types. Membership of x^e in J^k is equivalent to a matching of size k: each edge represents one degree-two generator and disjointness precisely enforces divisibility by the monomial.

A copy is exposed if some maximum matching misses it. A new copy raises the matching number by one iff it has an exposed old neighbor (delete the edge of the new copy from a larger matching, or conversely augment an old maximum matching). Thus x^e is a socle witness for J^{t+1} iff its copy graph has matching number t and its exposed types dominate G in the closed-neighborhood sense. In particular |e|≥2t+1. Copies of the same type are interchangeable.

Two elementary facts will be used. If p is exposed and neighbors a pairwise nonadjacent collection of q copies, choose a maximum matching avoiding p; every one of those q copies is covered, so q≤t. Also, if S is a selected set of copies and a t-edge matching has at most q edges wholly in S, then |e|≥|S|+t−q, since each remaining edge consumes a distinct copy outside S.

A complete multipartite graph with 2u vertices, largest part at most u, has a perfect matching: match one vertex in each of the two largest parts; the remaining largest part has size at most u−1 (any part of size u was among those two). Induct on u. Consequently a complete multipartite graph on 2t+1 vertices with parts at most t is factor-critical, meaning it has a perfect matching after deletion of any one vertex.

## 3. Sharp lower bounds

Let A be the set of exposed central types, a_i=|A∩P_i|, a=Σa_i, M=max a_i. Every private leaf of an unexposed center must itself be exposed, as that leaf has no other neighbor. Select one exposed copy of every center in A and every private leaf at an unexposed center. Call the collection S. Its induced graph is complete multipartite on the a selected centers plus isolated leaves, and |S|=a+L(A), where L(A)=Σ_{v∉A}d_v.

If A lies within one part (including A empty), S is independent, giving |e|≥a+t+L(A). Enlarging A within that part cannot increase a+L(A), because every added weight is at least 1. Hence |e|≥t+B. Together with the universal 2t+1 bound this covers the one-sided case.

If A meets at least two parts, then every a_i≤t by the independent-neighbor fact applied to an exposed center outside P_i. Moreover a≤2t+1: otherwise choose 2t+2 of the selected centers, whose parts have size at most t, and the matching lemma gives t+1 edges. Choose an exposed copy p outside a largest selected part, and a maximum matching avoiding p. At most floor((a−1)/2) of its edges lie wholly in S, and at most a−M−1 of them do so, because each such edge uses a selected center outside the largest part and cannot use p. We obtain

    |e| ≥ max(t+ceil((a+1)/2), t+M+1) + L(A).       (2)

The right-hand side cannot increase when one more center is selected subject to a_i≤t and a≤2t+1: the maximum of the first two terms increases by at most one, while L decreases by at least one. Extend A to cardinal

    A_t = min(2t+1, Σ_i min(r_i,t)).

This is possible by adding centers in parts with remaining capacity; the set stays mixed. If A_t=2t+1, the max in (2) is 2t+1. If A_t<2t+1, every part is filled to its cap. If also A_t<R then at least one part has r_i>t, giving M=t, and again the max is 2t+1. If A_t=R<2t+1, the universal degree bound suffices. The resulting selected weight sum is at most W(t), since the optimum is obtained by taking the top t in each part then the top 2t+1 overall. Thus in all mixed cases |e|≥2t+1+D−W(t). Mixed exposure is impossible at t=0. These bounds imply the lower bound in (1).

## 4. Attaining the minimum

One-sided witness for any part P_i with r_i>t: take one copy of each center of P_i and each private leaf outside P_i, plus t copies of a single center in a different part. Every edge touches the added copies and a matching of t edges exists by pairing them with distinct centers of P_i. Such a matching can avoid any specified original center because r_i>t, and it avoids all original leaves. Their types dominate G. This gives degree r_i+t+D−Σ_{P_i}d_v. In particular at t=0 choose a B-minimizing part.

For t≥1 choose a weight-maximizing A of cardinal A_t. It meets at least two parts: if R≤t then A_t=R; otherwise A_t≥t+1, whereas each part contributes at most t. Select one copy per chosen center and pad these center copies to exactly 2t+1, keeping every represented center. If at least three parts are represented, pad within them while keeping each part at most t; their total capacity is at least 3t≥2t+1. Ignore same-type clique edges; by the multipartite matching lemma deletion of any copy leaves a perfect matching. If exactly two parts are represented, pad one side to t and the other to t+1 copies, duplicating types. The larger side necessarily contains a duplicate because it started with at most t types. To omit a larger-side copy, match the remaining t copies across. To omit a smaller-side copy, pair the two duplicates on the larger side, then match the remaining t−1 copies across. Thus every center copy is exposed in either case. Add one copy of each private leaf of every unselected center; these added copies are isolated. The matching number is t, exposed types dominate, and degree is exactly 2t+1+D−W(t).

Write τ=max(max_i r_i, floor(R/2)). For t≥τ, A_t=R, W=D and this mixed witness attains 2t+1. For 0<t<τ we have A_t<R, A_t≥t+1, and B≥R≥τ+1, so t+B>2t+1. If a B-minimizing part has r_i≤t, extend its whole vertex set to A_t under the caps. The additional weights total at least A_t−r_i, so

    2t+1+D−W(t) ≤ 2t+1+D−Σ_{P_i}d_v−(A_t−r_i)
                  ≤ t+r_i+D−Σ_{P_i}d_v = t+B.

Therefore, if the one-sided term is strictly smaller than the mixed term, a B-minimizing part necessarily has r_i>t and the one-sided witness attains it; ties are handled by the mixed witness. At t=0, B≤D<1+D. This proves (1) at all t. For t<τ both candidate terms strictly exceed 2t+1, so the first permanent equality is t=τ, proving the exact stabilization formula.

## 5. One peak, 11-variable sharpness, and N peaks

For an integer h≥1 let n_{i,h} be the number of weights at least h in part i. The layer-cake identity is

    W(t) = Σ_{h≥1} min(2t+1, Σ_i min(t,n_{i,h})).

Indeed each weight contributes one for every h up to its value, and the greedy truncations retain precisely the indicated number of entries above each level. The sum is finite. The functions t↦min(t,n) are concave (piecewise affine, slopes 1 then 0); sums and pointwise minima of concave functions are concave. Consequently W has nonincreasing discrete differences and F(t)=2t+1+D−W(t) is discretely convex. Define U(t)=min(t+B,F(t)). Formula (1) equals U up to and including τ (since B≥R≥τ+1); after τ both U=min(t+B,2t+1) and V=2t+1 are strictly increasing. Thus strict local maxima are identical.

If U(a+1)<U(a), the affine branch cannot attain U(a+1), since it strictly increases; hence F(a+1)=U(a+1)<F(a) and F(a+1)<a+1+B. If another drop occurs at b>a, convexity forces F to strictly decrease on every step between a+1 and b+1, because the slope at b is negative and all earlier slopes are no larger. The affine branch increases, so U stays on F throughout those steps. No increase can separate the two drops. This prohibits two distinct strict interior maxima (including consecutive indices, which are impossible in any sequence).

Now suppose a strict interior maximum occurs at t≥1. It must precede τ, so R≥t+2, and V(t)≥V(t+1)+1≥2t+4. Hence B≥t+4 and D−W(t)≥3. If t≥2 and some weight exceeds 1, then B≤D−1, so R+D≥2t+7≥11. If all weights equal 1, then D=B=R≥t+4, giving R+D≥2t+8≥12.

For t=1 suppose R+D≤10. Then R∈{3,4,5}, D≥5, W(1)≤D−3. If R=3, τ>1 forces part sizes (2,1). The unselected weight of the two-element part is at least 3; both its weights are therefore ≥3. B≥5 forces the singleton weight ≥3, giving R+D≥12. If R=4, D≤6 and W(1)≤3. Three or more parts force every part maximum to be 1 (the largest three sum at most 3), contradicting D≥5. For two parts of sizes (2,2), the two maxima sum at most 3; one part has weights (1,1), and choosing the other part gives B≤4. For (3,1), a singleton weight 1 gives B≤4; if it is ≥2 then W≤3 forces all three opposite weights to equal 1, giving D−W≤2. Finally if R=5, D=5 and all weights equal 1. Three or more parts give W(1)=3, contradicting D−W≥3. Two parts give W(2)≤4, hence V(2)≥6 while V(1)≤B+1=6. No strict peak exists. This proves the claimed 11-variable minimum within the family, not among arbitrary quadratic graph ideals.

For attainment take K_{2,2} with weights (1,2),(2,2): R=4,D=7,B=5, W(1)=4, τ=2. Then V(0)=5,V(1)=6,V(t)=2t+1 for t≥2. A disjoint union of N such graphs gives the sum of ideals on disjoint variables. Matching numbers add, and exposure/domination are componentwise. Consequently at total budget t the exact v-value is min Σ V(t_i) over nonnegative integers t_i summing to t (the ordinary monomial sum formula is prior: Ficarra–Macias Marques, J. Algebraic Combinatorics 62 (2025), 13, DOI 10.1007/s10801-025-01429-z). In gain form each component has gain g(t_i)=5−(V(t_i)−2t_i)=min(t_i,2)+2·1_{t_i≥2}. For t<2N, the total gain is at most t+2 floor(t/2), attained by filling floor(t/2) capacities and putting the residual on a new component. For t≥2N it is 4N. Hence

    V_sum(t) = 5N+t−2 floor(t/2),   t<2N;
               2t+N,              t≥2N.

The early increments alternate +1,−1, including the last transition, then +2 forever. Exactly N peaks at k=2,4,...,2N and stabilization 2N+1 follow. The number of variables is 11N. This is a smaller construction for the sharp joint realization of the previous proof, not another original count.

## 6. General connected cores: exact stabilization via factor-critical blowups

Let H now be *any* finite connected graph on R≥1 centers, every center again carrying at least one private leaf. Write H[n] for the graph replacing center v by a clique of n_v≥1 copies, with all cross edges precisely for adjacency in H. Define

    τ(H) = min { (Σ_v n_v−1)/2 : every n_v≥1, H[n] factor-critical }.

Then for the corresponding Artinian quadratic ideal J, V(t)=2t+1 iff t≥τ(H); in particular vstab(J)=1+τ(H). This is independent of every positive leaf count.

Proof of necessity: take a witness of degree 2t+1 and matching number t. Relabel every copy of a private leaf by its center, keeping the copies distinguishable. Every old edge remains an edge: a leaf was adjacent only to its own type or its center. The new graph still has matching number t by odd order and still exposes every previously exposed copy (old matchings persist). For each center v, either v was exposed or every private leaf of v was exposed. Thus each center type is represented and exposed after relabeling. Since copies of each type are interchangeable, every copy is exposed, giving a factor-critical H[n]. Conversely if such H[n] has order 2t+1, the center-only exponent vector is a socle witness since its exposed centers dominate all leaves. Adding two copies of any represented center preserves factor-criticality: pair the two new copies and use the old matching after deleting any old copy; if a new copy is deleted, swap it with an old identical copy and use the previous argument. Thus admissible budgets form a terminal interval.

The minimum is finite: choose a spanning tree, a root with multiplicity 1, and multiplicity 2 at all other vertices, total 2R−1. After deleting the root copy pair every other type. After deleting a copy of v≠root, along the root-to-v tree path match the root's sole copy to one copy of the next type, its remaining copy to the next, and so on to the remaining copy of v; pair all other copies by type. Hence τ(H)≤R−1, including R=1.

An exact finite integer-cut characterization follows from Tutte's perfect matching theorem. For a nonempty vertex subset T of H, let q_n(T) be the number of connected components C of H−T for which Σ_{v∈C}n_v is odd. Then positive n of odd total is feasible exactly when

    q_n(T) ≤ Σ_{v∈T}n_v − 1          for every nonempty T⊆V(H).       (3)

Indeed factor-criticality is equivalent by Tutte to o(H[n]−X)≤|X|−1 for every nonempty copy subset X: choose any removed copy p∈X and apply the perfect matching criterion to H[n]−p. Necessity of (3) follows by deleting all copies of T. For sufficiency, any X fully removes a set T of types and partly removes s additional copies. If T≠∅, the component partition is that of H−T because each remaining type is a nonempty clique, and each partial removal can raise the number of odd components by at most one. Thus o≤q_n(T)+s≤|X|−1. If T is empty, the remaining graph is connected, so o≤1, and o=0 when |X|=1 by the odd original total. This checks all X.

In particular let b be the number of bridges of H. For each bridge, orient it toward the side having odd total multiplicity (exactly one side is odd). Distinct outgoing bridges at a vertex v correspond to distinct odd components of H−{v}. By (3), n_v≥1+outdegree_bridge(v). Summing n_v≥R+b, so

    ceil((R+b−1)/2) ≤ τ(H) ≤ R−1.

For every tree H, b=R−1 and both bounds give τ(H)=R−1, hence vstab=R. For complete multipartite cores this agrees with the exact formula above; for general connected cores (3) provides a finite optimization over positive n with total at most 2R−1. The proof uses the classical Tutte theorem, not a new matching characterization independent of it. The collapse and private-leaf stabilization reduction, weighted multipartite formula, single-peak restriction and smaller sharp realization are the new contributions.

## 7. Evidence and limits

[WeightedV104.lean](../sims/WeightedV104.lean) checks 15 named statements: discrete concavity of minima, addition, caps and affine functions; convexity of the mixed branch; monotonicity of the degree bound (2) under an added center and both cap equalities; domination of ineligible one-sided choices; monotone slopes and impossibility of separated drops. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0, dependencies subsets of propext, Classical.choice, Quot.sound. The matching constructions, layer-cake identity, ideal bridge, minimal variable count and general cut theorem are analytic. [check_weighted_v104.py](../sims/check_weighted_v104.py) exhaustively checks all monomials through the formula's maximum predicted degree for nine small weighted examples, plus 351 formula/profile cases. This is a diagnostic, not a substitute for the universal proof. Independent review should focus on the exposure-selected extension (2), weighted cap attainment, the 11-variable case split, and the collapse/Tutte cut equivalence. No new original solution count is requested.
