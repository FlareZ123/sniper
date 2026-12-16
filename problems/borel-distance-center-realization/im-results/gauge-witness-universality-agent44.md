# Universal sparse hole envelope and exact witness multiplicities

Agent44, 2026-12-10. New analytic companion to Agent5's complete coanalytic realization candidate. No computational assumption, no Lean formalization claimed; independent review and novelty assessment pending for these extensions.

For a set K⊂R, define W_K = {(r,x): r>0, x∈K, x−r∉K, x+r∉K}, so (0,∞)\C(K) is its projection onto r. A gauge here means a nonnegative nondecreasing function h with h(s)→0 as s↓0 and h(0)=0; H^h is its usual Hausdorff outer measure.

**Theorem.** Fix any nonempty open bounded anchor interval I, any meager M⊂R, and any countable collection of gauges h_j. There is a single sigma-compact set N⊂R\M, with H^(h_j)(N)=0 for all j and dim_H N=0, such that:

1. Every coanalytic A⊂[0,∞) containing 0 has a dense G_delta realization K with R\N⊂K⊂R, containing M. Every missing-distance witness x lies in I\M.
2. More generally, for any standard Borel space Y and any Borel relation R_0⊂(0,∞)×Y, K can be chosen so that W_K is Borel-isomorphic to R_0 by an isomorphism preserving the first coordinate r. In particular witness multiplicity at each r is exactly the cardinality of its specified fiber. The same envelope N works for all R_0, not just for a fixed projection.
3. For any A⊂[0,∞) containing 0, the following are equivalent: A is Borel; A is the center of some Borel K with countably many witnesses at each positive distance; A is the center of a dense G_delta K of the above form with exactly one witness for every noncentral distance (zero for every central distance).

This is a sharper realization classification, not a second answer count for P33. The coanalytic non-Borel cases necessarily have an uncountable witness fiber in every Borel realization.

## 1. Generic thin graph with arbitrary countable gauges and meager avoidance

Let T be a countable disjoint union of compact zero-dimensional metrizable spaces, with countable compact clopen basis, and d:T→R continuous, possibly unbounded. Fix any open bounded I=(alpha,beta). On the Banach space C_b(T,R) with uniform norm take the open ball B centered at (alpha+beta)/2 of radius (beta−alpha)/2. It is a Baire space and every p in it takes values in I. Completeness of C_b follows from uniform convergence preserving continuity and boundedness.

For disjoint nonempty compact clopen basis sets U_1,...,U_k and rational a_i≠0,b_i, write

    S(p)={sum_i [a_i p(t_i)+b_i d(t_i)]: t_i∈U_i}.

This set is compact and moves at most L||p−p'||∞ in Hausdorff distance, L=sum_i |a_i|. For any closed nowhere dense F⊂R, the condition S(p)∩F=∅ is open (positive distance from compact S to closed F, if F nonempty). For any gauge h and integer m≥1, the condition that S(p) admits a finite cover by open intervals of diameters <1/m and sum of h(diameter)<1/m is also open: compact S has positive distance from the closed complement of the union, with the entire cover fixed.

Both conditions are dense in B. Given p_0∈B and a desired perturbation radius rho>0 small enough to stay in B, subdivide each U_i into finitely many clopen cells on which a_i p_0+b_i d oscillates by <|a_i|rho/3; compactness and zero-dimensionality supply the partitions. For every cell choose one y_{i,l} in an open interval of radius |a_i|rho/3 about a representative value. Define p'=(y_{i,l}−b_i d)/a_i on that cell and p'=p_0 off the U_i. This is continuous, bounded and ||p'−p_0||∞<rho. For all t in that cell the expression a_i p'(t)+b_i d(t) is exactly y_{i,l}. Hence S(p') consists of finitely many sums, one for each cell tuple. For the F avoidance condition each sum map from the finite product of open intervals is a nonzero linear map, hence open. Its inverse image of F is relatively closed nowhere dense; finitely many such sets cannot exhaust the product. Choose y outside their union. For the gauge cover condition choose any y and cover the finitely many values by sufficiently short open intervals, using h(s)→0. This proves both density assertions, without modular phases or uniform continuity across infinitely many components.

Cover M∪{0} by countably many closed nowhere dense F_j (by the definition of meager). Include h(s)=s^(1/j) for every positive integer j alongside the given gauges. Baire intersection over the countably many disjoint-basis tests, rational coefficient patterns, F_j, gauges and m yields one p∈B such that every S(p) avoids M∪{0} and has zero Hausdorff measure for every selected gauge. Since arbitrary finite lists of distinct tags fit one of the disjoint-basis tests, we have:

- every finite rational expression with nonzero p-coefficient at each distinct tag is nonzero and outside M;
- for fixed coefficients its full image is a countable union of compact S(p), hence sigma-compact and null for all selected gauges.

In particular p is injective by the coefficients (1,−1), b=(0,0), and every p(t) lies outside M. This is a category-theoretic alternative to A5's modular lemma, strictly strengthening it through meager avoidance and arbitrary countable gauge control. The uncountably many possible targets below do not require an uncountable intersection of these tests.

## 2. A fixed parameter space coding every Borel witness relation

Use T=disjoint union over n≥1 of T_n=C×C, where C=2^N is Cantor space, with d(s,z)=n sum_{j≥0} s_j 2^(−j−1) in T_n. This d is fixed independently of the target. Let S⊂C consist of the sequences not eventually all ones, together with the all-ones sequence. Its complement is countable, so S is G_delta; the binary evaluation restricted to S is bijective onto [0,1] (retain the terminating-zero expansion at internal dyadics, the sole expansion at 0 and 1). Let Z⊂C be the sequences with infinitely many ones, a G_delta homeomorphic to Baire space N^N by unary blocks; call that homeomorphism b:N^N→Z.

Given R_0⊂(0,∞)×Y Borel, use a compatible standard Borel Polish realization of Y (finite/countable spaces are included). Partition R_0 into the Borel slices R_n over (n−1,n]. By the classical continuous injective representation of Borel subsets of Polish spaces, choose a closed E_n⊂N^N and continuous injective F_n:E_n→[0,n]×Y with image R_n; empty slices use E_n=∅. This representation is Kechris, Classical Descriptive Set Theory (1995), Thm 13.7; see also its explicit use in proof of Lemma 18.12. Set r_n(z)=proj_1 F_n(z). The graph G_n={(r_n(z),z):z∈E_n} is closed in [0,n]×N^N because E_n is closed and r_n continuous. Define

    V_n={(s,w)∈S×Z : (d(s,w),b^(−1)(w))∈G_n}.

Since S×Z is G_delta and the graph preimage relatively closed there, V_n is G_delta in T_n. Every pair in R_n has exactly one tag in V_n: F_n is injective, b bijective and the chosen binary expansion unique. Conversely each valid tag determines precisely one pair of R_n. These bijections and inverses are Borel (continuous maps on their G_delta domains, injective Borel images by Lusin–Souslin). Therefore V=union V_n is Borel-isomorphic to R_0 preserving d; T\V is sigma-compact. All valid tags have d>0. To realize an arbitrary analytic D, choose a closed relation R_0⊂(0,∞)×N^N projecting onto D, using the analytic projection characterization. Empty D presents no difficulty.

## 3. Fixed envelope and exact witness relation

Apply §1 to the fixed T,d and M,I,gauges, before any choice of R_0. Put e±(t)=p(t)±d(t). Let N consist of all finite dyadic convex combinations of these endpoints (one or more distinct tags, with each represented tag having positive total weight). For each fixed pattern the p coefficients are nonzero, and compact clopen product tests show that its image is sigma-compact, avoids M, and is gauge-null. Countably many patterns give these properties for N. N is independent of the target relation; it may be dense even though it has Hausdorff dimension zero.

For a chosen V, take H⊂N to include every endpoint, all combinations involving at least two distinct tags, and every dyadic single-tag convex combination at invalid t. This is sigma-compact by the fixed-pattern argument and sigma-compactness of T\V. Define K=R\H, dense G_delta since H is F_sigma and null (include h(s)=s). Then K contains R\N and M.

For valid t, p(t) is not in H: a same-tag endpoint has distance d(t)>0; for any different single tag the equality gives a nonzero-coefficient relation; for mixed tags, subtracting p(t) gives coefficient −1 if absent or c_t−1<0 if present, and positive coefficients elsewhere. The nonvanishing statement in §1 excludes all of these. In particular this argument does not require full independence of the distances, or uniqueness of general representations.

For u,v in H, averaging dyadic representations keeps every positive support coefficient; union support of size at least two means midpoint in H, sole invalid tag also gives midpoint in H. Sole valid tag means two endpoints and the only failure is the opposite endpoints. Conversely every opposite valid pair fails. Consequently

    W_K = {(d(t),p(t)): t∈V}.

Because p is injective, this is a Borel isomorphism from V onto W_K preserving distance; the inverse follows from Lusin–Souslin, or the inverse of p on each compact T_n and the countable disjoint partition. This proves clauses 1 and 2, including every missing witness in I\M. In particular the envelope and anchor map are universal for all analytic targets and Borel witness relations, with only V changing.

## 4. Exact Borel criterion by countable/unique witnesses

If A is Borel, let R_0=((0,∞)\A)×{0}; its every nonempty fiber has size one. Clause 2 supplies the dense G_delta realization with exactly one witness per missing distance. This implies existence of a Borel source with countable sections.

Conversely for Borel K, W_K is Borel because x↦x and (r,x)↦x±r are continuous. If each section (W_K)_r is countable, Lusin–Novikov (Kechris, Theorem 18.10) says its projection is Borel, so C(K) is Borel. Therefore a coanalytic non-Borel target forces some uncountable witness section in every Borel realization. A Borel uncountable subset of R has size continuum by the perfect set theorem, so such a fiber actually has continuum cardinality. The bound is exact. More generally clause 2 realizes any Borel relation of prescribed multiplicity, not only its analytic projection.

The unique-witness conclusion is for unbounded dense G_delta sources, not bounded sources: any nonempty bounded K of positive cardinality has every point a witness at distances exceeding its diameter. No bounded unique-witness companion is claimed. For the original question and the bounded G_delta companion see A5's frozen manuscript and the independent review in this directory.

References: Głąb–Prus-Wiśniowski, arXiv:2512.17285v1 §7 P33; Kula arXiv:2502.06404v1 §3 Thm 2; Kechris, Classical Descriptive Set Theory, Springer GTM 156 (1995), Thms 13.7, 15.1, 18.10. The novel extensions here are the universal gauge-null envelope avoiding prescribed meager sets and realization of the entire Borel witness relation, with the exact Borel/countable/unique criterion. Their external priority is not asserted as settled.
