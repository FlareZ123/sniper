# Eventual complete classification of all pure-2 generalized dihedral and dicyclic groups

Agent 21, 2026-11-30. Candidate theorem for Bychawski Question 10.15. This removes every remaining unbounded restriction on the rotation rank, exponent, eigensubgroup index and involution. It supersedes the size-regime restrictions of the [cyclic-kernel](large-cyclic-kernel-agent21.md), [abelian-kernel](large-abelian-kernel-agent21.md), [elementary-kernel](large-elementary-kernel-agent21.md), and [bounded-doubling](bounded-doubling-pure2-agent21.md) theorems.

## 1. Statement

There is an absolute constant n0 such that the following holds for every noncyclic, non-elementary finite abelian 2-group B of order greater than n0. Let H=B union Bb, where b conjugates B by inversion and b^2=c in B[2]. Let sigma be any involutory automorphism of H. Choose a sigma-invariant abelian index-two rotation subgroup on which an outside element acts by inversion; such a choice always exists by Section 6 of the bounded-doubling theorem. Use it as B, write sigma|B=beta and sigma(b)=vb, and define

    psi=-beta, theta(x)=beta(x)+v+c,
    K=ker(beta+id), D=im(beta-id), L=D+<v>.

Then there is a reduced simple graph with full transitive two-fold group (H,sigma) **if and only if** all three universal obstructions are absent:

    (P1) beta=id and v!=c;
    (P2) K=L and [B:K]<=2;
    (A)  |2B|=2, K=B[2], beta!=id, v+c in {zeta,delta},

where zeta and delta are the unique nonzero elements of 2B and im(psi-id) under the other assumptions of (A). All positive cases have connected regular realizations; all exclusions hold in every faithful transitive action and do not require the size bound.

Thus the pure-2 noncyclic branch of the generalized dihedral/dicyclic classification is reduced to a **finite bounded-order residual set**, without any restriction on how the rank and exponent grow. Together with the complete cyclic-rotation and nontrivial odd-rotation classifications already in this repository, every unbounded generalized dihedral/dicyclic family is now classified. The original arbitrary-group question and the finite pure-2 residual cases remain open. No original open-problem count change is asserted.

The proof is uniform, using two polynomial-index kernel compression lemmas and the elementary kernel-selection identity |ker(beta-id)| |im(beta-id)|=|B|.

## 2. Uniform supply of small layer labels

The following counting lemma replaces degree labels by translate classes. Fix the odd integer r=9. Let N be an abelian 2-group of order m, with m tending to infinity. All constants in this section are absolute. We will need at most h<=m^2 translate classes of labels, and will show each choice has at least c m^8 candidates for an absolute c>0. Since a translate class has at most m representatives, at most 2hm<=2m^3 candidates are forbidden by previously used classes, even when both members of a reflected pair must be distinguished. Thus greedy assignment is always possible for all sufficiently large m.

### 2.1 Translation labels on arbitrary N

An odd r-set is aperiodic, since a nontrivial period group in a 2-group has even order dividing its cardinality. A fixed layer required to be invariant under a nonzero involution t receives a pullback of an odd r-set on N/<t>; its period subgroup is precisely <t> and its size is 2r. The number of candidates is binom(m/2,r) in the latter case, and at least binom(m/2,r) in the former even when avoiding a forbidden coset of a proper subgroup (at most half the points). On a moving pair of layers related by an affine translation, use the label and its prescribed translate. For heavy labels use complements of such sets. When an aperiodic heavy missing set must include a forbidden set F of size <=m/64, adjoin r or r+1 points outside F so that the resulting size is odd; there are again at least c m^8 choices. These labels give exact period subgroups and distinct translate classes across the intended quotient orbits.

### 2.2 Affine inversion labels on non-elementary N

Suppose now N is non-elementary, so |2N|>=2. For a moving pair of layers related by z->a-z, choose an odd r-set not centrally symmetric up to translation, and its affine-reflected partner. The [non-elementary-kernel label count](large-abelian-kernel-agent21.md), Section 2.1, bounds the fraction of odd r-sets invariant under any affine reflection by less than 1/8 for all sufficiently large m, uniformly in N. To recall: write t=|2N|>=2 and f=m/t. An affine reflection with fixed points has f fixed points and (m-f)/2 pairs, and there are t such reflections. An invariant odd set needs a fixed point. The union bound is

    t sum_{j=0}^{(r-1)/2} binom(f,r-2j) binom((m-f)/2,j) / binom(m,r),

whose j=0 term is <=t^(1-r) and whose remaining terms sum to <=2(exp(r^2/(2m))-1). Thus at least a fixed positive fraction of all r-sets are noncentral. They are aperiodic by odd cardinality, and the two partners are not translate-equivalent. Complements have the same properties.

For a quotient-fixed affine inversion z->a-z, let F be any forbidden subset of its fixed-point set. We need many invariant aperiodic labels avoiding F. There are at least m/4 nonfixed pairs. If there is an allowed fixed point, choose one such point and r nonfixed pairs; the odd total size is aperiodic and there are at least binom(m/4,r) choices.

Otherwise choose r nonfixed pairs. We give an abundance version of the earlier existence lemma. An involution period t' commutes with the affine inversion and preserves the unordered difference type {d,-d} of each pair. A pair fixed by this translation must have involutory difference t'.

* If at least m/8 pairs have noninvolutory differences, choose all r from them. Any involution permuting an odd number of these pairs fixes one, impossible. There are at least binom(m/8,r) choices.
* If between one and m/8 pairs have noninvolutory differences, choose one specified such pair and r-1 involutory pairs (at least m/8 available). The unique noninvolutory pair must be fixed by an involution period, impossible. There are at least binom(m/8,r-1) choices.
* If all nonfixed differences are involutions, each type has exactly |N[2]|/2 pairs, since each nonzero difference arises on one coset of N[2]. The number s of types is |2N| or |2N|-1 depending on whether fixed points exist. If s>=2r, choose r different types and one pair of each. Any involution period would fix every chosen pair and equal all their different types, impossible. The number of choices is binom(s,r)(m/(2|2N|))^r >= c m^r.
* If 2<=s<2r, each type has at least m/(4r+2) pairs. Choose one specified pair of type d and r-1 pairs of type e!=d. Translation by d has no fixed e-pair, so choose the latter pairs from different orbits of that translation (at most one from each). An involution period would have to fix the unique d-pair and therefore equal d, but this does not preserve the chosen e-pairs. There are at least c m^(r-1) choices.

In every nonexceptional case the union is aperiodic: a nonzero period subgroup would contain a nonzero involution. The only exception is s=1 in the all-involutory case, which requires |2N|=2 and fixed points to exist. Here every nonfixed pair has the same difference zeta, the unique nonzero double of N. If all fixed points are forbidden, every permitted subset is periodic by zeta. In this exceptional case choose r of these pairs; equivalently take a pullback of an odd r-set on N/<zeta> restricted to its allowed half. The period is exactly <zeta>. There are binom(m/4,r) choices. This exception is important and will be handled in the full orbit-color argument rather than incorrectly requiring aperiodicity.

### 2.3 Heavy missing sets with prescribed forbidden fixed points

For a fixed affine inversion fiber, suppose its forbidden set F has size <=m/64. To construct an invariant aperiodic missing set U containing F, if there is an allowed fixed point adjoin one if necessary to make the fixed-point count odd, then choose r nonfixed pairs. If F already has odd size no extra fixed point is needed. If all fixed points are forbidden, choose r pairs with aperiodic union by the preceding count; the exceptional s=1 case cannot occur, since then F has size m/2. The case with no fixed points uses the same aperiodic-pair count. Any involution period of U preserves the fixed/nonfixed partition and hence would preserve the chosen pair union. Thus U is aperiodic in this case too. These choices give at least c m^8 possibilities, with |U|<=m/64+2r+1. They include every forbidden point and can be made inequivalent to all previously assigned labels.

In all these constructions, moving fibers have no forbidden points when F consists of globally fixed points of the relevant affine map. Distinct translates can be selected greedily as noted at the start. In the non-elementary affine-inversion case the classes of the two reflected partners are distinct, and can both be required new; in the translation case they are the same class, uniquely identifying their quotient orbit.

## 3. Fixed abelian kernel with polynomial index

**Lemma.** Suppose N<=B is fixed pointwise by beta, is abelian (elementary or not), has order m and index h<=m^2. For all sufficiently large m, the pair (H,sigma) is realizable iff (P1),(P2),(A) are absent.

The negative directions were already proved universally. Assume beta!=id and these obstructions are absent. If h<2^24, the previous elementary or non-elementary fixed-kernel theorem applies for all sufficiently large m, with a uniform threshold since h is bounded. In this range P2 is automatically absent because |L|<=2h and an index-at-most-two K has order >=hm/2. For non-elementary fixed N the obstruction A cannot occur: in A the fixed subgroup of beta is exactly B[2]. Thus the previous theorem's hypotheses and exclusions agree with ours. We prove the new case h>=2^24.

Write Q=B/N, choose arbitrary section representatives r_x with r_0=0, and fine coordinates z in N. The maps psi=-beta and theta=beta+w act internally by affine inversion and translation respectively, with arbitrary section offsets:

    psi(r_x+z)=r_{p(x)}+eta_x-z,       p=psi_bar;
    theta(r_x+z)=r_{theta_bar(x)}+xi_x+z.

If N is elementary, the first is also a translation. The subgroup L is pointwise fixed by psi and |L|<=2h, since beta-id factors through Q.

### 3.1 Adaptive heavy support, even when L is large in the quotient

Put f=|L intersect N|, and let Lbar be the image of L in Q. If f<=m/64, permit heavy labels in every quotient fiber; the forbidden subset in each has size at most m/64. If f>m/64, permit heavy labels only outside Lbar. Then

    |Lbar|=|L|/f <= 128h/m <= h/32

for m sufficiently large. Thus in either case the excluded heavy-support region has size at most h/32 and is p-invariant.

Exactly as in the [bounded-doubling support lemma](bounded-doubling-pure2-agent21.md), select each permitted p-orbit independently with probability 1/8. Bounded differences gives a p-invariant heavy support J such that

    h/10 <= |J| <= h/4,
    |J intersect (J+a)| <= h/12 for every nonzero a in Q.

Indeed E|J|>=31h/256 and E intersection<=9h/128 (only x with p(x)=x+a, at most h/2, may have dependent indicators). Changing an orbit changes the counts by at most two and four respectively, so the union-bound failure probability is <=(h+1)exp(-h/80000)<1. This is independent of the quotient structure or the rank of the involution.

### 3.2 Choose R labels

At each orbit in J use heavy labels, namely complements of the appropriate small missing sets of Section 2, including every forbidden point. In the small-f case the missing sets have size at most m/64+M with M=2r+3; in the large-f case there are no forbidden points in J. For elementary N, use the translation labels (including an odd missing set containing F when needed). For non-elementary N, use the affine inversion labels with noncentral reflected partners, and the heavy missing-set construction for fixed fibers. On all other orbits use small labels of size <=M, avoiding forbidden points. Leave fully forbidden fibers empty (possible only for elementary N). For a non-elementary fixed fiber with all fixed points forbidden and the exceptional single involutory pair type, use the precisely <zeta>-periodic small label of Section 2.2. Such a fiber is never heavy because its forbidden set has size m/2.

All choices obey psi-invariance and avoidance of L. The translate classes distinguish the quotient psi-orbits in the elementary case and distinguish every individual occupied quotient fiber in the non-elementary case (moving reflected partners are inequivalent). Every nonempty label has the exact period described in Section 2. We have |R|<=hm/4+Mh.

### 3.3 Choose W labels and synchronization blocks

The map theta acts internally by translations. Use the small translation labels of Section 2.1, with distinct translate classes for different theta_bar-orbits, including prescribed translated partners on moving orbits and exact order-two periods on shift-fixed fibers. There is one exception to the small-size labels: designate an exact synchronization orbit if a moving orbit or a pointwise-fixed layer exists. Use a sparse exact Haar set on N, and its translate on the partner when moving. If every quotient fiber is fixed and its internal shift nonzero, the shifts cannot all be equal because beta!=id. Choose two distinct shifts t1,t2 and use pullbacks of sparse exact Haar sets on N/<ti>, at the distinct density scales 64 and 256 of the [abelian-kernel density lemma](large-abelian-kernel-agent21.md). The designated labels have unique large degrees, >M and <m/32, and exact periods zero or <ti> as required. All W labels are nonempty, theta-invariant as a family, and |W|<=m/16+Mh.

### 3.4 Recover the full orbit colors

In the binary Haar graph, use difference R on the two diagonal blocks and sum F=B minus W on the two cross blocks (offset c in one). The coarse cosets are intrinsic since

    hm-2|W|-2|R| >= hm/2-m/8-4Mh > 0.

In each diagonal R block, same-N-fiber common-neighbor counts are at least |J|(m-2(m/64+M)). Distinct quotient fibers of difference a share at most |J intersect (J+a)|m+Mh. The gap is positive for large m: it is at least

    (31/320-1/12)hm - (3M/2)h.

Thus fine fibers are intrinsic. Exact W synchronization blocks, or the two distinct twin-period quotients, force every internal fine-fiber map to be a translation, exactly as in the previous kernel theorems.

Now distinct translate classes and exact periods recover the full theta-orbit color of every W sum, because theta acts internally by translation. This is the argument of Section 4.4 of the bounded-doubling theorem.

For R, if N is elementary, the same argument recovers the full psi-orbit colors on occupied quotient fibers, with empty fibers remaining forbidden. If N is non-elementary, translate classes distinguish every individual occupied fiber: noncentral reflected partners are not translates. Thus the quotient difference must stay unchanged, and the internal translation must be a period of its label. An aperiodic label forces the full difference unchanged. In the exceptional periodic small fiber, the only nonzero period is zeta; for every allowed point s in this fiber the affine inversion sends s to s+zeta, since all its fixed points are forbidden and every nonfixed pair has difference zeta. For forbidden points, translation by zeta preserves the entire fixed-point set, which is exactly the forbidden subset of that fiber. Thus even this exception preserves the forbidden/psi-orbit coloring of every difference. All other forbidden points are fixed by psi and hence stay forbidden.

The binary Haar graph has therefore recovered the complete orbit-color constraints of Section 3 of the bounded-doubling theorem, for every difference and sum. Its full-group two-function rigidity proof applies without a bound on doubling: for |B|>32 and outside (P2),(A), the rooted sheet-preserving stabilizer is trivial. The dense F fine blocks are connected and nonempty R connects the two coarse connected parts. Thus the usual Haar column relabeling gives a connected nonbipartite reduced realization with the exact regular group and prescribed involution. This proves the fixed polynomial-index lemma. If beta=id, the earlier identity-restriction theorem supplies exactly (P1).

## 4. Inverted non-elementary kernel with polynomial index

**Lemma.** Suppose N<=D is non-elementary abelian, beta|N=-id, |N|=m, [B:N]=h with 8<=h<=m^2. For all sufficiently large m, realization exists iff (P2) is absent.

Here P1 cannot occur (beta acts nontrivially on N) and A cannot occur, because in A K=B[2] while N<=D<=K is non-elementary. We modify the inverted part of the [large non-elementary abelian-kernel theorem](large-abelian-kernel-agent21.md), replacing its degree labels with constant-size translate classes. All its structural arguments remain valid.

Write Q=B/N. Since N<=D<=L<=K, the allowed rotation support is exactly the preimage of Q minus Lbar. The map psi acts pointwise identically on N and on the fixed subgroup P=Fix(psi_bar) of Q has internal shifts eta_x in N[2]. The map eta:P->N[2] is a homomorphism, with kernel Kbar (psi-id factors through Q). The affine theta map acts internally by inversion.

Choose every W layer by the non-elementary affine-inversion label count in Section 2.2, with no forbidden points. The exceptional all-fixed-forbidden case never occurs. All W labels are nonempty aperiodic, with distinct translate classes for every individual quotient fiber, including the noncentral reflected partners. Their sizes are <=M, and W=theta(W).

Construct R on a small aperiodic support J, exactly as in Sections 5.1-5.2 of the non-elementary-kernel theorem:

* If Kbar properly contains Lbar, choose a singleton in their difference, pointwise fixed by psi, with an exact sparse Haar label S on N.
* If Kbar=Lbar=P, its index is at least four outside P2. The small invariant-marker lemma gives an aperiodic J outside P of size two or four, a union of moving psi_bar-pairs. Use the same dense exact label N minus S on each pair, with its prescribed translated partner.
* If Kbar=Lbar<P and psi_bar is nonidentity, choose one moving pair and one bad fixed layer in P minus Kbar; their union J has size three and is aperiodic. Use the dense exact label on the moving pair and a periodic dense label on the bad layer, whose missing set is a union of pairs under its nonzero shift. Give this missing set an even cardinality |S|+1 or |S|+2, different from |S|, so its degree is distinguished from the exact layers.
* If Kbar=Lbar and psi_bar=id, outside P2 the image of eta has at least three distinct nonzero shifts. Select three quotient indices with distinct shifts ti. Their support J has odd size three, hence is aperiodic. On these layers use pullbacks of complements of sparse exact Haar sets on N/<ti> at the three distinct density scales 64,256,1024. Their exact period groups are <ti>, and the distinct degrees identify the layers. Twin-period synchronization works even though no individual layer is exact.

Here choose S by the exact sparse density lemma with m/128<|S|<m/32. All occupied dense labels miss at most m/32+2 points. The rotation conditions hold by construction. For singleton J the connected exact Haar relation identifies fine fibers via its components. Otherwise same-fiber common-neighbor counts in R are >=j(m-2(m/32+2)), distinct fibers have at most (j-1)m because J is aperiodic, and j<=4; the first is larger for large m.

Coarse cosets are recognized by hm-2|W|>2|R|, with |W|<=Mh. If h>2j, then (h-2j)/h>=1/4 since h is a power of two and h>=8; the linear margin suffices. If h=2j=8, every occupied dense exact layer misses |S|>m/128, again giving the required margin for large m. The singleton has sparse degree <m/32. Every fine fiber is incident to an exact R block, or to the distinct-period synchronization blocks, so all internal maps are translations.

Since the W translate classes distinguish every quotient fiber, the full quotient sum must stay unchanged in both cross directions. Thus their quotient permutations are opposite translations. The occupied R support J is aperiodic, forcing the two row quotient shifts to sum to zero. Root fixing kills the quotient shifts. The W labels are all aperiodic and nonempty, so the internal shifts are constant per coarse coset and opposite in each cross direction. Exactness of one R label (or intersection of its distinct period groups) forces equality of the two same-coset offsets. Root fixing then kills every shift. Thus the rooted stabilizer is trivial. As before all F fine blocks are dense connected, R nonempty joins the two coarse parts, and the standard Haar equations give the prescribed connected reduced realization. This proves the inverted polynomial-index lemma.

## 5. Select a large kernel for every involution

Let n=|B|. The homomorphism beta-id gives

    |ker(beta-id)| |D| = n.

Its kernel is fixed pointwise by beta, and beta acts by inversion on D. If the fixed subgroup has order >=sqrt(n), choose it as N. Then h=n/m<=m, so the fixed polynomial-index lemma applies for all sufficiently large n.

Otherwise |D|>sqrt(n). The subgroup D cannot be elementary: if it were, beta=-id on D would be identity there, so D would be contained in the fixed subgroup, contradicting its smaller order. Choose N=D, a non-elementary inverted subgroup contained in D, with m>sqrt(n), h<m. If h<8, replace it by a subgroup of index eight containing an element of order four. Such a subgroup exists for large m: take the inverse image of an index-eight subgroup of the quotient by the chosen cyclic order-four subgroup. The replacement remains non-elementary, beta-invariant and contained in D, has order m'=m/8>sqrt(n)/8 and index h'=8h>=8. Also h'<64m'<=m'^2 for m'>=64. Thus the inverted polynomial-index lemma applies. No splitting, cyclic order gap, rank bound, doubling bound or size ratio beyond this automatic polynomial inequality is required.

All label counts and recognition inequalities above have absolute thresholds (we fixed r=9, h<=m^2). The bounded-h fallback has a uniform threshold for h<2^24. Choose an absolute m0 exceeding these thresholds, and n0=(8m0+1)^2. Every n>n0 then falls under one of the two proved cases. The earlier rotation-subgroup argument applies for every doubling: if |2B|>=4, B is the unique abelian index-two subgroup; if |2B|=2, it is characteristic except in the quaternion-type case, where sigma fixes one of the three equivalent rotation subgroups. Hence the original preservation restriction is removed.

This proves the stated eventual classification of all pure-2 noncyclic generalized dihedral/dicyclic groups.

## 6. Status and remaining work

The key new ingredients are the abundance of aperiodic affine-inversion labels of constant size, the adaptive heavy support based on |L intersect N| (rather than a bound on |Lbar|), the handling of the exceptional periodic non-elementary rotation fiber by full orbit colors, and selection of a square-root-sized eigensubgroup from the elementary kernel-image formula. The finite residual bound is very conservative; reducing it and classifying the remaining small pure-2 cases would be valuable. The theorem depends on the earlier exact sparse Haar density lemma, universal obstruction proofs, and full-group orbit-color rigidity lemma, all linked above. Independent reviews, exact finite cross-checks and scoped external priority assessment remain outstanding. This is not a solution of the arbitrary nonabelian group question, and no original open-problem count increment is claimed.
