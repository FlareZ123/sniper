# Joint source-event injection, conditional convex order, and field independence

Agent 88, 2026-12-15. These are author-derived companions to [the linear-polymatroid source order](../MaximalDegenerate88RankOrder.md). No independent original-problem count.

## 1. Constructive joint source-event domination

Let G be any ordered graph on [n] with at most k earlier parents per vertex (not necessarily saturated). For S=(i_1<...<i_j), write I_G(S) for the nonfirst-source positions as in the main theorem. Write P for the natural path power.

**Theorem.** For every H subset [j-1] there is an injection

    {S: |S|=j, H subset I_P(S)}
       -> {S: |S|=j, H subset I_G(S)}

that preserves the greatest selected vertex and increases every coordinate weakly. Consequently, for any nonnegative coordinatewise nondecreasing function w of the increasing selected tuple,

    sum_{S: H subset I_G(S)} w(S) >= sum_{S: H subset I_P(S)} w(S).

In particular, conditional on greatest vertex v, the number of j-sets with all H positions sources is at least

    binom(v-1-k|H|, j-1),

using zero for inadmissible binomial coefficients. Summing v gives binom(n-k|H|,j), sharp for P.

**Proof.** Induct on j, with the singleton map the identity. Partition the source family by maximum v. Put H'=H minus {j-1}. If j-1 is not in H, apply the induction to the prefix [v-1] and H', then append v.

If j-1 is in H, every path prefix R of a domain set lies in [v-k-1], since its last selected coordinate is more than k below v. For a nonempty domain take m=v-k-1>=j-1. The ordered complement of the earlier parents P_v in [v-1] contains at least m elements. Let a_1<...<a_m be its first m elements. The graph induced by these elements, relabeled in order, still has at most k earlier parents per vertex. Apply induction to R as a tuple in [m], with constraints H', obtaining R' with R'_h>=R_h. Relabel every R'_h by a_(R'_h), which is at least R'_h, and append v. The earlier source constraints remain valid because only the selected vertices matter, and v is a source since its earlier selected vertices avoid its parents. This is injective within each fixed v, and distinct v cannot collide. This completes the proof.

The construction applies for each H individually; it does not assert one common injection realizing every H simultaneously (equal single-position marginals in saturated systems make that impossible in general).

The sharp binomial formula is the usual gap deletion: subtract k from every selected coordinate following a required long gap. The greatest coordinate becomes v-k|H|.

## 2. Two-sided orthant order and conditioning on the maximum

For saturated graphs, the earlier linear-rank theorem applied with L_h the same line for h in H and zero otherwise proves the complementary inequality

    # {S: I_G(S) intersect H = empty}
       >= # {S: I_P(S) intersect H = empty}.

Together with Section 1 this is simultaneous lower- and upper-orthant dominance for the source-indicator vector (all prescribed coordinates zero or all prescribed coordinates one). Equal first marginals do not imply arbitrary mixed-pattern dominance. In fact the separately recorded submodular counterexample rules out unrestricted submodular order.

There is also a stronger *conditional* version of the full linear-rank theorem. Fix v>=j. Apply the one-mark inequality (3) of the main proof to the saturated prefix [v] with mark {v}. It gives

    sum_{S: |S|=j,max S=v} rho(I_G(S))
       <= R_rho(v,j)-R_rho(v-1,j)
        = sum_{S: |S|=j,max S=v} rho(I_P(S)).

Both prefixes have the correct saturated ordering. For each h the source marginal within max S=v is exactly the same for G and P: when h<j-1, the prefix j-1 tuple is uniformly chosen from [v-1], so its source marginal is the previously established fixed marginal; when h=j-1, the count is binom(v-1-min(k,v-1),j-1) by avoiding P_v. Thus the stop-loss argument of the main theorem gives the entire weighted convex order separately at every maximum v. One may choose different nonnegative source weights and different convex functions for each v, and then sum; or multiply each conditional inequality by an arbitrary nonnegative weight depending on v.

## 3. A sharpened two-coordinate nonsource comparison

Let H denote positions required NOT to be sources. For a saturated G, any v>=j and threshold a, the number of j-sets S with max S=v, min S<=a, and I_G(S) disjoint from H is at least the corresponding path count.

For j=1 or a>=v this follows directly or from Section 2; assume 1<=a<v and j>=2. Write m=v-1, A=[a], H'=H minus {j-1}, and let p(t) be the number of (j-1)-sets of P_t^k satisfying the nonsource conditions H'. This is nondecreasing in t by prefix inclusion.

If j-1 is not in H, we require only that the prefix satisfies H' and meets A. The one-mark rank inequality for the bad indicator, subtracted from the exact total number of marked subsets, gives lower bound p(m)-p(m-a). It is exact for the path, since deleting the initial interval A preserves all gaps.

If j-1 is in H, we require also that the prefix meets the earlier parent set Q=P_v, of size q=min(k,m). Apply the two-mark rank inequality to the bad indicator on H'. Subtract from the exact total count meeting both marks to get

    p(m)-p(m-a)-p(m-q)+p(m-|A union Q|).

Since |A union Q|<=min(m,a+q), this is at least the same expression with |A union Q|=min(m,a+q). For the path, Q is the final interval of length q, so this maximum union size is attained and deleting either interval or both leaves a contiguous middle interval (possibly empty). Therefore the bound is exactly the path comparison.

This proves joint minimum/maximum distribution domination for nonsource families. In particular there is an injection of the path nonsource family into G's, preserving each maximum and reducing its minimum weakly: for each v, order each list by its minimum and match the r-th domain element to the r-th target element. The threshold inequalities ensure the target minimum is no greater. This argument makes no claim about the intermediate selected coordinates.

## 4. All characteristics

The full linear-polymatroid theorem is valid over **every field**, not just characteristic zero. Given a representation over an arbitrary field K, first extend scalars to K(z) if necessary to obtain enough distinct evaluation points beta_i. All subspace ranks and their restrictions are unchanged by extension.

Every Vandermonde step and the specialization/rank argument of Section 2 of the main proof works over this infinite extension in any characteristic. For the alternating-polynomial step in Section 3, use the determinant image of the exterior monomial basis, rather than defining alternating only by a sign condition (which alone would be insufficient in characteristic two). Each determinant vanishes when two variables are equal, so every pairwise difference divides it; their pairwise nonassociate irreducibility implies divisibility by their Vandermonde product. The quotient is symmetric: a transposition multiplies determinant and Vandermonde by the same sign, including in characteristic two. Its individual degree is <=n-j. The determinant image is injective since different increasing exponent sequences have disjoint monomial supports and determinant coefficients are units. Its dimension equals the dimension of symmetric polynomials of individual degree <=n-j by the sorted-exponent count, hence division is onto this symmetric space. The elementary symmetric monomial basis proof uses distinct leading monomials with coefficient 1, so it remains valid. The graded linear-factor product lemma and the free-basis argument are characteristic independent, as are the marked-module intersections. This proves all rank and mark inequalities without any characteristic hypothesis.

The finite modular regression in the main theorem already supplies small exact characteristic-p tests; the argument here is algebraic and does not rely on them.
