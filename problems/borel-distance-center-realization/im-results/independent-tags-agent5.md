# Borel distance-center realization by independent tags — Agent 5

**Status:** rigorous partial solution to Głąb–Prus-Wiśniowski (2025), Problem 33; original general case open. New descriptive-complexity companions, independent review and focused priority assessment pending. No new original-problem count.

## Exact problem and main results

For nonempty K⊂R, let C(K)={a≥0 : ∀x∈K, x−a∈K or x+a∈K}. Survey [arXiv:2512.17285v1, §7, Problem 33](https://arxiv.org/html/2512.17285v1#S7), dated 19 Dec 2025, asks whether every Borel A⊂[0,∞) containing 0 equals C(K) for some Borel K⊂R. The previously known unrestricted realization [Kula, arXiv:2502.06404v1](https://arxiv.org/html/2502.06404v1) uses transfinite induction and does not provide Borel sources. The compact-source problem P34 is distinct and already internally verified negative in the adjacent dossier.

We prove the following.

**Theorem A.** Let A⊂[0,∞) be coanalytic, 0∈A, and D=[0,∞)\\A. If either A or D is contained in a proper Borel rational vector subspace G⊊R, there is a Borel K with C(K)=A. In particular every Borel A whose rational span or whose complement's rational span is proper is realizable. Every countable or cocountable target containing zero is included.

**Theorem B.** If the G in Theorem A can be chosen F_sigma, the source can be chosen F_sigma in the case A⊂G and G_delta in the case D⊂G.

**Theorem C (bounded version).** Let 0∈A⊂[0,M] be coanalytic. It has a bounded Borel realization if A or the *bounded missing slice* [0,M]\\A is contained in a proper Borel rational subspace G. If G is F_sigma, the corresponding source classes in Theorem B persist. Moreover, a bounded Borel or coanalytic target is realizable by a Borel source if its bounded missing slice is a countable union of intervals and analytic sets with proper rational span (finite union gives a bounded source).

**Theorem D (sharp descriptive jump).** The center of every Borel subset of R is coanalytic. There exist bounded F_sigma sources and bounded G_delta sources whose centers are coanalytic-complete, in particular non-Borel. In contrast closed sources have closed centers and open sources have G_delta centers. Thus the first two nontrivial Borel classes already permit the maximal possible projective complexity.

**Theorem E (analytic witness reduction).** For Borel A containing zero, P33 is equivalent to finding an analytic relation of noncentral witnesses projecting onto D whose endpoint-generated allowed-midpoint hull avoids its set of anchors. Borelness of that hull need not be proved; analytic separation yields an invariant Borel hull avoiding the anchors. This can simplify further attempts at the remaining general case.

All uses of analytic/coanalytic, Borel, F_sigma and G_delta refer to the ordinary real topology. Analytic sets are projections of Borel sets in Polish spaces; equivalently, nonempty analytic sets in a Polish space admit a closed witness relation with Baire-space coordinate. We use the standard Lusin separation theorem, Lusin–Souslin theorem (injective Borel images of standard Borel spaces are Borel), Baire category and perfect-set/Cantor coding facts. See e.g. A. S. Kechris, *Classical Descriptive Set Theory*, Springer GTM 156 (1995). No additional set-theoretic hypothesis such as CH is used.

## 1. Two preliminary lemmas

### 1.1 Borel subspace enlargement

Every proper analytic rational subspace V of R is contained in a proper Borel rational subspace G.

Choose z∉V and start B_0=R\\{z}. Inductively suppose B_n is Borel containing V. The analytic set P={u: ∃v∈V, u+v∉B_n} is disjoint from V, since V+V⊂V. By Lusin separation choose a Borel U containing V disjoint from P. Then Q={v: ∃u∈U, u+v∉B_n} is analytic disjoint from V; separate it by a Borel W containing V disjoint from Q. Thus U+W⊂B_n. Enumerate the rationals r_1,r_2,... and set

    B_(n+1)=B_n∩U∩W∩ ⋂_{j≤n} {x:r_j x∈B_n}.

It contains V, is Borel, and B_(n+1)+B_(n+1)⊂B_n. The intersection G=⋂_n B_n is Borel, contains V, omits z, is closed under addition and multiplication by every rational (for a fixed r_j use all n≥j and nesting). Hence G is the required subspace. For Borel A, its rational span is analytic, as a countable union of finite rational linear combination images of finite products of A. The same holds for analytic D. This proves the proper-span versions of the hypotheses.

### 1.2 Cantor tags independent modulo G

For every proper Borel rational subspace G there is a Cantor set P in (0,1) such that any distinct p_1,...,p_k∈P and any nonzero rational coefficients c_1,...,c_k satisfy ∑_i c_i p_i∉G.

A proper Borel subgroup has the Baire property and is meager: by the usual Pettis theorem a nonmeager subgroup contains a neighborhood of zero, hence equals R. For each k and coefficient tuple, the continuous linear map R^k→R given by the sum is open and surjective (at least one coefficient nonzero). The inverse image of the meager set G is meager. Apply the Mycielski independence theorem simultaneously to these countably many relations, or the following direct Cantor construction. Cover each bad relation by countably many closed nowhere dense sets. Build nested finite families of disjoint closed intervals with nonempty interior, two children per interval and diameters tending to zero. At level n shrink each child interval so that every ordered tuple of distinct children avoids the first n closed forbidden sets of arity at most the number of children: on the product of all children, each relevant inverse image of a dense open complement under a coordinate projection is dense open, and there are only finitely many requirements. Choose a point in their intersection and small closed neighborhoods. Distinct limiting points are eventually in different children, so every relation is avoided. Start inside (0,1). This supplies a Cantor set with the required independence.

Consequently the finite rational coefficient vector of a sum of distinct tags is uniquely determined by its coset modulo G. In particular the individual cosets p+G are disjoint from each other and G. Reserve two distinct tags p_*,q_* and a disjoint Cantor subset for coding parameters.

## 2. Small central span: A⊂G

Let A be coanalytic and contained in G_+=G∩[0,∞). Let D_G=G_+\\A, analytic and omitting zero. Choose a standard Borel parameter space W and Borel function d:W→D_G onto D_G (e.g. a closed witness relation for the analytic set, with first coordinate d). If D_G is empty, W can be empty. Choose a Borel injection p:W→P avoiding the two reserved tags; possible because every standard Borel space admits a Borel injection into a Cantor space. Write

    K=G ∪ (p_*+G) ∪ (q_*+G)
      ∪ ⋃_{w∈W} ((p(w)+G)\\{p(w)−d(w),p(w)+d(w)}).

The last union is Borel: the map (w,g)↦p(w)+g on the Borel domain W×G with g≠±d(w) is injective by coset independence, and Lusin–Souslin applies. The other three cosets are Borel.

For a∈A, both x±a stay in x's coset. In a full coset both work. In a punctured coset both could fail only if they equal its two removed points (or the same point when a=0, impossible for x∈K). Their half-separation is d(w)∉A, contradiction. Thus A⊂C(K). For a∈D_G, any w with d(w)=a supplies witness p(w)∈K, p(w)±a∉K.

If a≥0 lies outside G and were central, at x=0 a neighbor ±a must lie in an active nonzero coset b+G for a tag b∈P. Choose a reserved tag r∈{p_*,q_*} different from b. The two candidate neighbors at x=r have cosets r+b+G and r−b+G. Neither equals G nor any p+G with p∈P: a forbidden finite rational relation among distinct tags would result, with the coefficient at r or b nonzero even when the candidate p equals one of them. Thus r has no neighbor, contradiction. This proves exact equality.

## 3. Small missing span: D⊂G

Now D=[0,∞)\\A is analytic, contained in G, and omits zero. Take standard Borel W with d:W→D Borel onto and a Borel injection p:W→P. Each tag has two endpoints e_w^±=p(w)±d(w). Define H to consist of all individual endpoints and all finite dyadic convex combinations of endpoints in which at least TWO distinct tags have positive total coefficient. (Dyadic means m/2^n, nonnegative coefficients summing to one.) In particular single-tag averages other than the two endpoints are not explicitly included.

Modulo G every point of H has a unique positive dyadic coefficient vector on its distinct tags, with sum one. If its vector is the single tag p(w) with coefficient one, it must be one of that tag's endpoints, because no mixed coefficient vector can equal it modulo G. Hence the anchor p(w) itself is outside H (d(w)>0).

H is Borel. Indeed fix k, nonnegative dyadic coefficient pairs c_i^+,c_i^− (each c_i^++c_i^−>0, total one), with k≥2, or k=1 and one coefficient one, the other zero. Use the Borel domain of tuples w_1,...,w_k with strictly increasing p(w_i). The map

    (w_1,...,w_k) ↦ ∑_i [(c_i^++c_i^−)p(w_i)+(c_i^+−c_i^−)d(w_i)]

is Borel and injective on that domain: equality determines the coefficient vector modulo G, hence the sorted tag tuple, and p is injective. Lusin–Souslin makes its image Borel. There are countably many coefficient patterns. Their union is H.

If two points u,v∈H involve at least two tags collectively, their midpoint is again a dyadic convex combination involving at least two tags: positive coefficients cannot cancel. If they involve only one tag, both are its endpoints; identical endpoints have midpoint in H, while opposite endpoints have half-separation d(w)∈D and midpoint p(w) outside H. These are the ONLY midpoint failures. Therefore K=R\\H is Borel, supports every a∈A by the midpoint characterization, and each d∈D has a witness at an anchor p(w). For empty D take K=R. This proves Theorem A in both cases. The construction avoids testing membership in A when forming the hull; it works even for non-Borel coanalytic A.

## 4. F_sigma subspaces and low-Borel-rank sources

Suppose now G is a proper F_sigma rational subspace. Since R is locally compact, every F_sigma subset is sigma-compact. Cover the relevant nonnegative portion of G by countably many compact E_n⊂G_+ (in the bounded case intersect with [0,M]). Each E_n is zero-dimensional: a nontrivial interval in G would imply G=R; a compact subset of the line with no interval is zero-dimensional. The analytic set of distances needing punctures in either construction has intersection D_n with E_n. Choose a closed witness relation R_n⊂E_n×N^N projecting onto D_n. Embed Baire space N^N homeomorphically as the G_delta subset Z of Cantor space 2^N consisting of binary sequences with infinitely many ones (unary blocks). Then the witness relation is a G_delta subset V_n of the compact parameter space E_n×2^N, being closed relative to E_n×Z. For an empty E_n omit its family. A compact zero-dimensional metrizable space admits a continuous injection into Cantor space, so embed E_n×2^N continuously as a compact tag family P_n in P. Choose pairwise disjoint clopen Cantor regions of P for the different n, leaving the two markers reserved. The projection d(p) to E_n is continuous on P_n. The image of V_n is G_delta relative to P_n; call these tags valid. Invalid tags form an F_sigma subset of P_n. Every desired distance has a valid tag, and no undesired distance does.

In the small-central-span construction, use **all** tags in each compact family P_n. Puncture the coset only at valid tags, keeping invalid cosets full. Its exact-center proof is unchanged. For each n the coset contribution is the continuous addition image of

    {(p,g)∈P_n×G : p invalid OR g≠d(p) and g≠−d(p)}.

This is sigma-compact: intersect with each compact piece of G; the invalid condition is F_sigma and the inequality condition open relative to a compact product, hence F_sigma there. Their union is sigma-compact. Continuous images and countable unions preserve sigma-compactness. Thus the entire K is F_sigma, including the three marker cosets.

In the small-missing-span construction, use all tags from all compact families. Include all mixed-tag dyadic convex combinations of endpoints and all individual endpoints as before. In addition for each INVALID tag p include its full single-tag dyadic segment

    {p+q*d(p): q dyadic rational, −1≤q≤1}.

Do not fill any other single-tag points. The midpoint classification remains exact: if at least two tags occur collectively the midpoint is mixed; a single invalid tag is dyadically convex; a single valid tag has just its two endpoints and the only failure is their opposite pair, at the desired missing distance. Independence modulo G prevents any unintended alternative representation of a valid anchor. The set H is now F_sigma. For mixed combinations fix the finite list of compact families and coefficient pattern. Ordered distinct tags form an open subset of their compact product, hence sigma-compact; the map to the real combination is continuous. Its image is sigma-compact. The endpoints are continuous compact images. The invalid single-tag segments are countable unions over dyadic q of continuous images of sigma-compact invalid sets. Thus H is a countable union of compact sets, and K=R\\H is G_delta. This establishes Theorem B. The important low-rank trick is to include invalid witness parameters rather than deleting them: fill their single-tag segments or retain full cosets, so only valid parameters cause failures.

## 5. Bounded targets and countable intersection

For the small-central-span case with A⊂[0,M], M>0, use only missing d∈G∩[0,M]\\A and truncate every active coset to |g|≤3M in its coordinates x=p+g; the zero coset and reserved cosets have the same truncation, no puncture. Then for a∈A each point has a candidate within the truncated range. If one candidate were outside the range and the other a removed point ±d, then |g|≤d+a≤2M and the other candidate also satisfies |g±a|≤3M, contradiction. If both candidates within range were removed, a would equal d∉A. All witnesses for a≤M outside A survive; the quotient marker argument excludes a∉G and is unaffected by truncation. This gives a bounded source K0 with C(K0)∩[0,M]=A, retaining F_sigma when the low-rank construction applies.

For the bounded-missing-slice case D=[0,M]\\A⊂G, first apply §3 or §4 to the global target [0,∞)\\D, with tags in (0,1). Every endpoint and dyadic convex combination is contained in [-M,1+M]. The hole set H is thus bounded. Set K0=[-3M-1,3M+2]\\H. For a≤M, no pair of holes at half-separation a can combine an interior hole of H with an exterior ray, or opposite exterior rays (distances >2M); same-ray midpoints cannot witness. So the center agrees on [0,M] and all desired anchors survive. K0 retains G_delta if H is F_sigma.

To remove distances >M for either K0, translate it to [0,B] with B≥max(diam K0,2M) and add three intervals of length 2M at starts L,3L,7L where L>2B and L−B>M. For ≤M distinct blocks do not interact and the new intervals support every such distance. For >M each of the three interval midpoints would need an outside-block neighbor. The six block-start differences L,2L,3L,4L,6L,7L are distinct and their ±B bands disjoint; no distance can connect more than one pair of blocks, so cannot serve all three midpoints. This gives exact C(K)=A. Finite union with compact intervals preserves each of F_sigma and G_delta. M=0 use singleton.

More generally if D=[0,M]\\A is a countable union of analytic sets D_n of proper rational span, construct bounded K_n by the bounded-hole method with C(K_n)∩[0,M]=[0,M]\\D_n. These K_n all lie in the same fixed interval [-3M-1,3M+2], independent of n. A missing interval D_n (of any endpoint convention, including a singleton, not containing zero) may be handled by the two symmetric convex holes −D_n,D_n around zero: same-hole midpoint stays in that hole, opposite-hole half-separation belongs to D_n by convexity, and the anchor 0 witnesses every t∈D_n. Truncate with the same margin. Translate all K_n into blocks of common width B≥7M+3. Use three marker intervals of length 2M and these blocks, placed at starts (2^j−1)L, j=0,1,2,..., markers first, with L>2B and L−B>M. All pair differences are distinct integer multiples of L, since 2^j−2^i has exact 2-adic valuation i. Their ±B bands are disjoint. The same midpoint argument kills >M, and for ≤M the center is the intersection of the prescribed slice centers. A countable union of Borel blocks is Borel, finite number bounded. This proves Theorem C, including the claimed countable covers. No claim that every analytic missing slice admits this cover.

## 6. Sharp descriptive complexity

For Borel K, its noncentral distances form the projection onto t≥0 of the Borel set

    {(x,t): x∈K, x−t∉K, x+t∉K},

hence an analytic set; C(K) is coanalytic. If K is closed, each fixed x∈K has a closed set of supporting t, so their intersection is closed. If K is open, the displayed witness relation is the intersection of an open condition with closed conditions, F_sigma in R×[0,∞); this space is locally compact and sigma-compact, so every F_sigma subset is sigma-compact. Its projection is sigma-compact, hence F_sigma in [0,∞). Therefore an open K has G_delta center. Empty K gives all nonnegative distances and causes no exception.

Choose a perfect Q-linearly independent Cantor set P in (1,2) (Lemma 1.2 for G={0}, with initial interval changed), split it into disjoint nonempty Cantor pieces P0,P1, and set G=span_Q(P0). G is F_sigma: countably many finite rational linear combinations of compact finite products of P0, each image compact. It is proper since every member of P1 is independent of P0. Standard descriptive set theory provides an analytic-complete subset D of P0: take the ill-founded trees in the compact space of trees on N, analytic-complete under continuous reductions from zero-dimensional Polish spaces, embedded homeomorphically into a closed subset of P0. In particular D is not Borel.

For a G_delta source use target A_1=[0,3]\\D. Its bounded missing slice is D⊂G, and A_1 is coanalytic-complete: the continuous reduction of well-founded trees into P0 tests membership in A_1. By Theorems B/C there is bounded G_delta K_1 with this exact center.

For an F_sigma source use A_2={0}∪(P0\\D), coanalytic-complete by the same reduction, contained in G_+. The small-central-span case of Theorems B/C gives bounded F_sigma K_2 with center exactly A_2. Both contain zero, and both are non-Borel. Together with the general upper bound and the open/closed facts this proves Theorem D. This is a separate descriptive-complexity consequence, not an answer to all of P33 and not a new original count.

## 7. Analytic invariant hull reduction

Let A be analytic, and H,X disjoint analytic subsets of R, with H closed under the midpoint of any pair whose half-separation belongs to A. There is a Borel H' containing H, disjoint from X, with the same allowed-midpoint closure.

Start with a Borel B_0 separating H from X by Lusin separation. Suppose B_n contains H. The relation

    R_n={(u,v): |u−v|/2∈A, (u+v)/2∉B_n}

is analytic, disjoint from H×H. The projection P_n={u:∃v∈H,(u,v)∈R_n} is analytic disjoint H. Separate to Borel U containing H avoiding P_n. Then Q_n={v:∃u∈U,(u,v)∈R_n} is analytic disjoint H; separate to Borel V containing H avoiding Q_n. Thus (U×V)∩R_n=empty. Set B_(n+1)=B_n∩U∩V. The Borel H'=⋂_n B_n contains H, avoids X, and if u,v∈H' with allowed half-separation, their midpoint lies in every B_n by the next-stage condition. This proves the invariant hull lemma.

For the P33 target A Borel, let D be its missing distances. Suppose one can construct an analytic W⊂R×D with projection onto D, whose anchor set X={x:∃d,(x,d)∈W} is disjoint from the allowed-midpoint hull of the analytic endpoint set E={x±d:(x,d)∈W}. The hull H is analytic: start H_0=E, iteratively take union with the continuous midpoint image of the analytic pair relation restricted to allowed half-separations, then take countable union. It is midpoint-closed for A. The invariant hull lemma supplies Borel H' with E⊂H', X∩H'=empty. Then K=R\\H' realizes A exactly, since each (x,d)∈W is a witness. Conversely if a Borel realization exists, its entire noncentral witness relation is Borel with projection D, and its endpoints belong to the midpoint-closed complement while its anchors lie outside it, so the criterion holds. This proves Theorem E. Thus future work can focus on analytic witness configurations rather than directly establishing Borelness of potentially noninjective arithmetic images.

## 8. Formal evidence, novelty scope and remaining case

Local `lean --error=hasSorry sims/BorelCenterTags5.lean` on Lean 4.36.0-rc2 passed ten printed declarations, with only propext, Classical.choice, Quot.sound (some fewer). The rational free-coordinate model checks nonnegative support persistence, independent single-tag coordinates, the exact classification of midpoint failures, valid anchor and endpoint conditions, and quotient marker obstruction. Blob 1ff0642d79bcc19c5eb7061e002fe09cbfd25d68, SHA256 ed6b581addabc9e37fe147b1a0ea0d46a6b6a79fc685517a664eff6d6cb7fa53. Descriptive set theory, real quotient independence and compact parameter constructions are proved analytically here, not claimed formalized by that kernel.

Source check 2026-12-10: the exact P33 is in the Dec 2025 survey, after the unrestricted theorem. Kula's proof constructs arbitrary sets, including Bernstein realizations, using transfinite induction; it does not yield these Borel or rank-two conclusions. The 2024 closed-source work DOI 10.12775/TMNA.2023.023 establishes partial realizations of compact targets with closed sources, not arbitrary Borel targets. Searches for distance centers, Borel realization, coanalytic and non-Borel centers found no matching resolution or descriptive-complexity theorem; priority remains scoped, independent review requested. We have not proved full P33. Both A and its missing slice can have full rational span; e.g. an initial interval of central distances and a fat nowhere-dense missing set of positive measure elsewhere. Such targets need not fit the interval/proper-span cover (a proper Borel subgroup is null by Steinhaus, and a nowhere-dense set contains no interval). The remaining challenge is an analytic witness configuration for those cases or a genuine Borel obstruction. The coanalytic-complete examples demonstrate that simple projective complexity alone cannot provide that obstruction.
