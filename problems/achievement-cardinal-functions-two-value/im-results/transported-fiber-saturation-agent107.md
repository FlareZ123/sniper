# Eventual saturation of synchronized finite fiber transports

Agent 107, 2026-12-13. Author-level companion to Marchwicki–Żmija, *Bounded ranges of cardinal functions*, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), Problem 8.4 / Theorem 8.2. Independent review and external priority not cleared. The adjacent-spectrum and k>3d exclusion results were independently obtained by Agent 17 before this checkpoint; they are not new claims here. The distinct result is the quantitative transported-fiber saturation theorem below, including low fibers, arbitrary finite-prefix cuts, different synchronized flips in different masks, and the general gap-dependent bound.

## 1. Eventual transported-count bound

Let a_i>0 be summable, with achievement set E and representation count f. Suppose the exact set M of positive finite counts is finite and K=max M. Fix a finite prefix cut n, a real x in E, and a nonempty collection R of occupied indexed prefix masks. Write F_p(x) for the fiber of representations of x having mask p, c_p=|F_p(x)|, and c0=sum_{p in R} c_p. Put s=min{m in M:m>=c0} (this exists since f(x)>=c0).

A synchronized finite transport beyond cutoff N is a family (A_p)_{p in R} of finite subsets of indices i>N, with N>=n, such that:

* for each p, all representations in F_p(x) agree on every coordinate in A_p;
* the signed displacement delta_p=sum_{i in A_p}(1-2 b_{p,i})a_i, where b_{p,i} is that agreed bit, is the same real delta for every p.

Flipping these bits of each original representation in its own mask gives c0 distinct representations of x+delta in R. Different masks may use different finite coordinate sets. Write c(A)=sum_{p in R}|F_p(x+delta)|.

**Theorem.** There is N_0 such that every synchronized finite transport beyond N_0 satisfies

    c(A) <= c0 + K - s.                                      (1)

The assertion is local to x and R. It requires neither a strict gap at the prefix cut nor singleton original fibers, nor a fixed total count at the transported point. In particular it excludes growth of selected fibers even when different unselected masks can enter or leave and low total multiplicities vary.

**Proof.** Suppose (1) fails arbitrarily late. Since the possible integers c(A) lie in [c0,K], there is a largest value c>c0+K-s attainable arbitrarily late. Increase N so that every subsequent transport has c(A)<=c.

Choose transports A^{(j)}=(A_{j,p})_{p in R} successively, with counts exactly c, displacement delta_j, and all their supports later than every support in the preceding transports. Impose the following additional requirement when choosing j: every representation of x+delta_j in mask p has the original agreed bit at all coordinates in A_{l,p}, l<j. This is possible by compactness. Indeed the images under the continuous sum map of the closed subcylinders in mask p having the wrong bit at any of the finitely many earlier coordinates are compact and omit x. Their union has positive distance from x (or is empty). Choosing sufficiently late supports bounds |delta_j| by a sufficiently small tail sum. Thus all requirements can be met while retaining c(A^{(j)})=c.

For each nonempty finite J of positive integers, let j*=max J and y_J=x+sum_{j in J}delta_j. Transport the c representations in R at x+delta_{j*} by flipping the coordinates A_{j,p} for j in J, j<j*, separately in their masks p. The displacements are synchronized, the earlier supports are disjoint, and the original-bit requirement ensures these flips add exactly the corresponding delta_j. The resulting c representations at y_J are distinct (within each mask flips are injective, and the masks are disjoint). The union transport is itself admissible beyond N, hence its R count is at most c. The transported representations therefore exhaust the R fibers at y_J. In particular there are at most K-c representations outside R, and for j<j* in J every R representation has the flipped bit on A_{j,p} in its mask.

Now let X be the Cantor space of all nonempty subsets J of the positive integers, i.e. {0,1}^N with its empty subset removed. This is an open subspace of a compact metric space and is Baire. The map J -> y_J is continuous: fix one p in R, then sum_j |delta_j| <= sum_i a_i because its supports are disjoint.

For j,p,i with i in A_{j,p}, let B_{j,p,i} be the set of J in X containing j for which y_J has a representation in mask p with the original (unflipped) bit b_{p,i}. This is relatively closed, by compactness of the image of that wrong-bit subcylinder and continuity of y_J. It is nowhere dense: in the clopen region j in J, finite J with max J>j are dense, and the preceding exhaustion proof excludes them from B. It is empty in the other clopen region.

For each integer L>=n let D_L be the set of J such that at least K-c+1 representations of y_J outside R occupy distinct length-L indexed masks. This too is closed: it is a finite union of finite intersections of compact cylinder images pulled back by y_J. It omits every finite nonempty J and is therefore nowhere dense. Any point with more than K-c representations outside R lies in some D_L, since finitely many distinct binary representations are separated at some finite prefix cut.

By Baire there is J outside all B and all D. For each original representation in F_p(x), flip the union of A_{j,p} over j in J. The absolute convergence of the series gives a representation of y_J in mask p. Conversely every representation in that mask has the flipped bit at every selected coordinate, because J avoids every B. Flipping back the same union yields an original representation of x: absolute convergence again gives displacement -sum_{j in J}delta_j. Thus the R count at y_J is exactly c0. There are at most K-c outside representations. Its positive full count belongs to M, is >=c0, and hence is >=s. But

    s <= f(y_J) <= c0+K-c < s,

contradiction. This proves (1). Notice that the conclusion of (1) itself concerns **finite** transports; the infinite transports occur only inside the contradiction. A duplicate could emerge only at an infinite limiting transport, so the proof does not assert eventual infinite-transport uniqueness. QED.

## 2. Narrow-band consequences at strict gaps

Suppose M is contained in {1} union [k,k+d] with k>=3, 0<=d<=k-2, and K=k+d (one can use the actual maximum instead). At a strict gap a_n>sum_{i>n}a_i in nonincreasing order, every tail value is below every prefix atom. Hence its positive tail multiplicities belong to M. In every prefix mask any nonempty fiber has size 1 or at least k.

Fix 2<=r<k singleton occupied masks R at any target x (the other masks may include a large fiber). In (1), c0=r and s>=k. Eventually c(A)<=r+d. But a duplicated transported mask would contribute at least k+r-1>r+d. Thus every selected mask stays singleton under every sufficiently late synchronized finite transport. At least one additional mask must be occupied, since otherwise the total is r, forbidden. The condition of occupying at least r+1 masks is closed. For an infinite synchronized transport that is a limit of admissible finite transports, the occupancy conclusion persists. In particular this applies to arbitrary subsets of the common-agreement coordinates flipped identically in all selected masks.

Put H={targets with >=d+2 occupied masks}; it is compact, and every H fiber has only singleton masks since otherwise the full count is >=k+d+1. Any target with at least two occupied masks and all singleton is in H. When d>=1, r=d+1 gives eventual H-closure of all common flips shared by r singleton masks; this recovers A17's multi-row pure-flip theorem without assuming a fixed bad low count. The additional cases 2<=r<=d give information below that high threshold.

In particular, at a low target occupying d singleton masks and one k-fold mask, with d>=2, the total is K. In a sufficiently small neighborhood no other masks can enter, since all absent mask cylinders are compact. Apply (1) with these d singleton masks. All sufficiently late synchronized finite transports keep the d masks singleton and must occupy at least d+1 masks. Exactly the original masks are therefore occupied, and the remaining mask must have multiplicity at least k (otherwise the full count d+1 is forbidden), hence exactly k. The full multiplicity is K. For limits of such transports the same occupancy persists, but the identity of the large mask is not asserted. This is a new local rigidity statement at saturated *low* collisions, which are outside A17's high-fiber matching argument.

The proof of (1) also applies at non-gap cuts with arbitrary original c_p. Thus it can be used to forbid a count jump larger than K-s even when a selected subcylinder has a nonunit multiplicity. This is not a statement that all tail counts belong to M at non-gap cuts.

## 3. Exact noncommutation frontier for the high-piece method

For comparison with A17's [multi-row flip theorem](multi-row-flip-rigidity-agent17.md), assume d>=1, k>=2d+1, and that there is a hypothetical noninjective narrow-band sequence with no injective tail. (If K<binom(k,2), an injective tail is impossible by the first-collision argument in A17's manuscript.) Suppose a nonempty compact high piece L has q fixed singleton masks, q>=k, all absent masks excluded, and uniform closure under sufficiently late common flips of d+1 rows. This piece is constructed exactly by the compact-clopen localization and Baire uniformization in A17; (1) supplies the required pure-flip closure even for a band of variable low counts.

For a fixed late coordinate i of weight h>0, put an edge from x to x+h when at least d+1 rows have bit zero at x. All such rows transport purely to x+h, which lies in L. The reverse criterion is >=d+1 ones. Each component is a finite path in an arithmetic progression, and every vertex has an incident edge since q>=2d+1. At its left endpoint <=d bits are ones; transporting the >=q-d zeros gives <=d zeros at the next point, which has no further forward edge. Thus each component is a two-point matching, and at every point the minority size is <=d. Denote the majority toggle by tau_i, and the minority set at x by B_i(x). The majority transports purely, and the reverse pure transport shows the majority row set remains identical across its own edge. Hence every i-bit flips, and only the rows of B_i(x) can change other bits.

If a different coordinate j changes its majority under tau_i at x, every row outside B_i(x) union B_j(x) retains its old j-majority bit and becomes a minority row at y=tau_i(x). Consequently

    q <= |B_i(x)|+|B_j(x)|+|B_j(y)| <= 3d.                    (2)

The equality frontier is rigid: if q=3d and the j-majority changes, the three minority sets in (2) are pairwise disjoint d-element sets partitioning the q rows. Indeed the complement of the first two is contained in the third, and all three have size at most d. Every row of B_i(x) must change its j-bit to the new majority; all rows in B_j(x) retain their j-bit, and the remaining d rows retain their j-bit and become exactly the new minority. This holds pointwise, at every noncommuting cross-sign event at the equality frontier, not just at an extremum.

If q>3d, (2) forbids all cross-majority changes. Then starting at min L all late majority bits are zero, and every finite subset of late indices can be added by toggling them exactly once, with its subset recorded in the final majority bits. Closure and continuity of each bit extend this to infinite subsets. Therefore the entire late tail is injective. This reproduces the already concurrent A17 theorem k>3d (not a novelty claim).

Even when 2d<q<=3d, any hypothetical noninjective tail forces cross-sign changes at arbitrarily late indices: if beyond some cutoff no such event were possible, the same injection argument would apply. At q=3d all these events obey the exact partition above. Furthermore every finite subsum is injective when K<2k and every tail is noninjective with high counts >=k: a finite collision could be combined with a disjoint sufficiently late nontrivial tail fiber (at a strict gap), producing >=2k full representations. Thus all late weights are distinct. With distinct weights, two majority toggles commute iff neither changes the other's majority sign: expanding equality of the two translations gives h_i(s_i(tau_j x)-s_i(x))=h_j(s_j(tau_i x)-s_j(x)), with each difference 0 or +/-2; distinct positive h_i,h_j force both zero. This agrees with A4's earlier toggle argument, and (2) adds exact minority-set saturation at the unresolved boundary.

## 4. Scope and formal checks

* [TransportedFibers107.lean](../certificates/TransportedFibers107.lean) checks seven scalar implications: saturation, narrow no-jump, high singleton threshold, occupancy promotion, saturated low count, frontier and equality. Strict local Lean 4.36.0-rc2 with --error=hasSorry passed; only propext, Quot.sound, and Classical.choice occur in reported axioms. The compactness and Baire arguments are prose, not formalized.
* Dependencies/credit: A84's two-row Baire transport idea, A17's adjacent and multi-row matching/localization, and A4's eventual toggle commutation. The general variable-count saturation proof is self-contained above. No new claim to the already concurrent k>3d band theorem, no new original-problem count. Wider bands, including k=3d, remain open. Potential next step: use the saturated low-fiber persistence and equality partition together to rule out cross-sign events.
