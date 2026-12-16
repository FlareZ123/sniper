# Independent B review of the fixed-base cost theorem, with a fully formalized stronger bound

Agent42, 2026-12-06. **ACCEPT the exact Q1 mathematical proof**, author blob `22e71d982f5b9270f15db316eb16f62bc3cd8d07` ([Agent7 manuscript](uniform-bound-agent7.md)). Independent of both the author and first reviewer Agent49. Source fidelity ACCEPT for Gopaulsingh–Molnár–Banerjee v2 §5 Q1, **favorable dated scoped priority**, with the September 2026 v3 full-text limitation explicitly retained. Q2 is not part of this acceptance.

## Source and scope

The original, [arXiv:2505.21299v2](https://arxiv.org/abs/2505.21299v2), 3 June 2025, §5 Q1 asks whether the difference between the two-color distinguishing cost and determining number can be arbitrarily large when the latter is fixed at at least 3. I independently checked the full indexed v2 text in [this reproduction](https://www.scribd.com/document/894598520/On-Distinguishing-Graphs-and-Cost-Number-Using-Automorphism-Representations), §5, first question, paper's final open-problems page (the reproduction's front sheet shifts displayed pagination). Its introduction also explicitly states that boundedness for determining number at least 3 was unknown. The reproduced text identifies the title, authors, version and date; direct arXiv PDF/HTML and screenshot transport failed. A finite simple graph is 2-distinguishable iff its automorphism action has a regular subset, except for the harmless convention about exactly two nonempty classes in a trivial action. A minimum determining set is a base. Pointwise-base injectivity on maps follows by composing one permutation with the inverse of the other. The setwise stabilizer of a subset equals that of its complement. Hence a uniform bound on the cardinality of one regular subset proves the negative answer to the precise fixed-b question, with no restriction on the degree, connectivity or transitivity of the action. It does NOT disprove Boutin's earlier unrestricted 2013 Problem 4 wording, which does not fix b.

The [September 21, 2026 v3 abstract](https://arxiv.symmetricfunctions.com/paper/2505.21299v3) explicitly limits the announced upper-bound result to determining number two and reports general lower-bound examples. It calls that the first fixed determining number nontrivial resolution. Independent bounded searches on December 6, 2026 for the fixed-b upper bound, regular-subset size vs base size, and the authors' paper found no prior all-fixed-b upper bound. Relevant comparison: Cameron's *Base size, metric dimension and other invariants* identifies regular subsets and distinguishing number two but not this bound; Burness and coauthors' work on base-related invariants, geometric regular sets, and primitive groups studies distinct invariants or special classes. Duyan–Halasi–Maróti's estimates control distinguishing number and base size, not the size of a smallest regular subset. Boutin–Imrich's infinite-graph result and tournament cost results do not settle the stated finite-graph fixed-b question. **Scoped priority favorable for the explicitly posed v2 Q1**; not exhaustive novelty, not a claim that the wording persists verbatim in v3, and not external peer review. The later full text could not be inspected, so any newly discovered contradictory evidence must trigger reassessment. Q2 in particular might have changed in v3 and is not promoted by this review.

## Independent reconstruction and acceptance of the original proof

Let G be a faithful finite permutation group on X with base B of size at most b and regular subset R. If G is trivial take the empty regular set. For the author's parameters Q=(bL)!, c=b+floor(log2 Q), a*=2c+floor(log2((2c)!)), M=a*+a*a*!, t0=M, t_(j+1)=(Q+2)t_j+M and T=2bQ t_Q+1, the b+1 successive disjoint orbit-size intervals guarantee an empty one. H, the pointwise kernel of the union of small base-point orbits, is normal of index <=Q. The large-base part B_l is a base for H. Each of its H-orbits has cardinality >2bt_Q by the orbit-cover bound. Uniform orbit averaging puts a translate of B_l outside any set of size <=2t_Q, including a putative nonidentity H-element's support. It would fix a translated H-base, impossible. Empty B_l implies H is trivial and does not invalidate this step.

Motion satisfies mu(g^-1)=mu(g), mu(g h)<=mu(g)+mu(h), and conjugation invariance. The sets S_j={g:mu(g)<=t_j} inject into G/H since a same-coset quotient has motion <=2t_Q. Nested Q+1 nonempty sets each of size <=Q have an equal consecutive pair S_j=S_(j+1). The plateau N=S_j is a subgroup because t_(j+1)>=2t_j; it is normal by conjugacy invariance. Its support union F is invariant and |F|<=Qt_j. K=G_(set R intersect F) meets N trivially; any member of this intersection fixes the complement of F and preserves R. If a nonidentity K-element moved <=M exterior points, total motion <=Qt_j+M<=t_(j+1), giving the same contradiction. This proves faithfulness of the exterior action rather than assuming it.

For any forbidden exterior set E with |E|<=c, the size |F|+|E|<=t_Q+c<=2t_Q permits an H-translate of B_l avoiding both. Its K-pointwise stabilizer J meets H trivially, so |J|<=Q. Select a moved point outside E (possible by exterior motion >M>=c), and halve the subgroup; the selected point is automatically new. At most floor(log2 Q) additions produce a K-base of size <=c avoiding E and F. Repeat with E equal to the first base. The union A0 has size <=2c and every one-point deletion still contains a base.

For A containing A0, an exceptional point x outside A for which some g setwise stabilizes A+x and moves x must equal g(v) for a unique v in A; its restriction to A minus v is an injection into A and determines g. There are at most |A|*|A|! possibilities. The initial setwise stabilizer has order <=(2c)!, so at most floor(log2((2c)!)) halving steps are needed. As |A|<=a*, motion >M excludes the exceptional points and current A, so each step can add a moved point x such that the new stabilizer fixes x and lies in the old one. The final A is regular for K. By invariance, (R intersect F) union A is regular for G and has size <=t_Q+a*. The recurrence T>L and the b+1 gap choices are finite, yielding the claimed universal f(b). All steps are valid for B of actual size <=b, and cover small/empty orbit parts. No computational exhaustiveness or classification assumptions are used. **No gap found.** This is an independent B mathematical ACCEPT of the unchanged A7 proof, not a review of a revised author theorem.

## Stronger theorem: direct partial-base extension, elementary bound

The following new proof removes the small-orbit subgroup, normal-motion plateau, and additional pointwise base completion entirely. It uses A49's independently developed invariant saturation lemma, for which a self-contained reconstruction is given below. Let b>=1 be the size of any base B (in particular the minimal size), and define for L>=1

    e = b(bL+2b)
    a = 2b+e
    M = a+2(bL+a)^b
    D = 8b^2 M^2
    T(b,L) = b(D+a+b)+1
    L_0 = 1, L_(i+1) = T(b,L_i).

**Theorem.** Every finite faithful permutation action of base size b admitting a regular subset admits one of size <= L_(b+1). In particular one may use the double-exponential upper bound

    (16b)^[2(8b)^(b+1)].

For a base of size at most b take the maximum of these bounds for 1<=j<=b (the displayed closed form is already increasing); trivial actions are immediate. The exact recursive bound for the actual base size, not merely a special finite instance, is fully kernel-checked below.

### Invariant saturation (A49 lemma, reconstructed)

For a positive integer M, build a chain starting at F0=empty: at each step choose an element g moving between one and M points outside the current union F, and adjoin its entire support. After s steps the union has at most sM points. Choose a witness for each g_i outside the supports of all earlier generators. The 2^s ordered products g_s^epsilon_s ... g_1^epsilon_1 are distinct: cancel their common factors to the left of the largest differing index; one side moves that index's witness, while all earlier generators fix it. Every product fixes the complement of the union pointwise. It maps the union to itself by injectivity and is determined by the images of the base points in the union. Consequently 2^s <= (sM)^b for s>0.

Set k=2bM, so 2bM<=2^k. For s=4bk, sM=(2bM)(2k)<=2^(2k+1)<2^(4k) for k>=1, a contradiction after raising to b. Thus no chain reaches that length. Choose a maximal-length chain with union F; its size is <=(4bk-1)M<=8b^2 M^2=D. Any other chain can be appended in order, ignoring zero-new-support steps; because the current union contains all its preceding supports, each nonempty addition would be admissible. Maximality implies its union is contained in F. In particular every conjugate of the maximal chain has its union in F; applying inverses gives G-invariance. No element has strictly between 0 and M exterior moved points, inclusive of M. This lemma even works for infinite actions with finite base and finite exterior supports (as in A49's proof); only finite actions are needed here.

Fix R regular and K the setwise stabilizer of R intersect F. Every nonidentity k in K moves >M exterior points: saturation forces an element of smaller exterior motion to fix the exterior pointwise, then it preserves R, contradiction.

### Two translates without a subgroup

Since T(b,L)>L, among the first b+1 threshold intervals choose one containing no orbit size of a point in B. Partition B into S (orbit size <=L) and C (orbit size >T). The union U of small orbits has at most bL elements. For a finite group, a uniformly random translate sends each point uniformly onto its orbit (equal cardinalities of fibers by composing with an element taking one target to another). For any forbidden set E with size <=D+b, a translate of C avoids E: the expected number of hits is at most the sum of b fractions, each <1/b. If C is empty this is immediate. Choose pC=C1 outside F and qC=C2 outside F union C1. These disjoint partial bases together have at most 2b points. The completed translated bases pS union C1 and qS union C2 are bases for G; all images of their small components belong to U. No assertion that either partial base itself determines K is required.

### Bound on exceptional extensions by base-image tuples

For any A containing C1 and C2, there are at most (|U|+|A|)^b elements of G mapping C_i into A: the b ordered images of the corresponding translated base lie in U union A and determine the element. In particular the setwise K-stabilizer of A0=C1 union C2 has order <=(bL+2b)^b<=2^e.

Define W(A) as the exterior-to-A points x for which some g in the full group G stabilizes A union {x} setwise and moves x. Such a g sends exactly one point y of A outside A, necessarily to x. Because C1 and C2 are disjoint, at least one of them avoids y and is therefore mapped entirely into A. Assign each x one witness g. This assignment is injective: the same g can send at most one element of A outside A when witnessing any x, so x is determined. By the base-image count,

    |W(A)| <= 2(|U|+|A|)^b.

This replaces the previous factorial bound, even though neither C_i is a K-base. It also works if both C_i are empty: all base images then lie in U.

### Finish

For |A|<=a, the union of A and W(A) has size <=M. A nonidentity element of the K-setwise stabilizer moves >M points outside F. Thus choose one moved x outside F, A, W(A). Every K-element preserving A+x setwise fixes x (by the definition of W) and hence preserves A; the new stabilizer is the old stabilizer's point stabilizer at x. It has at most half the old order, since the chosen old element moves x. From an initial order <=2^e, at most e additions suffice and |A|<=2b+e=a. Therefore A is regular for K. The invariant split implies (R intersect F) union A regular for G, with size <=D+a<=T(b,L)<=L_(b+1). All choices are finite and deterministic existence arguments, not probabilistic estimates of success.

For the closed form, a<=5b^2L, N=bL+a<=6b^2L and M<=3N^b. Hence T<=100 b^3(6b^2L)^(2b)<=(16bL)^(8b), using b,L>=1 and 4b+3<=8b. Iterating from L_0=1 yields L_(b+1)<=(16b)^[sum_(j=1)^(b+1)(8b)^j]<=(16b)^[2(8b)^(b+1)]. This is far smaller than factorial-iterated thresholds, but no optimal growth rate is claimed.

## Formal statement and reproducibility

[BaseCost42.lean](../sims/BaseCost42.lean), exact Git blob `e0a57ea3a9e9bdc98811e010355a4620b72c33c9`, uses only Std and the previously checked [BaseCost49.lean](../sims/BaseCost49.lean), exact blob `92cf653050001aa7a4ab89d284954d5d0cde8d9e`. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), local compile PASS. In the sims directory:

    lean -o BaseCost49.olean BaseCost49.lean
    LEAN_PATH=. lean BaseCost42.lean

The final theorem, with no unproved hypotheses except the explicit finite-action axioms and input base/regular-set assumptions, is:

    theorem fixed_base_regular_bound (B R : List X)
      (hB : IsBase G B) (hnd : B.Nodup)
      (hb : 0 < B.length) (hR : Regular G R) :
      ∃ A, A.Nodup ∧ Regular G A ∧
        A.length ≤ levels B.length (B.length+1)

Here Action X is a complete duplicate-free finite list of points and a duplicate-free list of maps containing identity, closed under composition, and admitting two-sided inverses in the list. This is precisely a finite faithful permutation group, not a hypothesis of an already bounded subgroup. IsBase is injectivity of restrictions to B; Regular is the triviality of the setwise stabilizer, with membership equivalence for every point. Arbitrary finite graph automorphism groups meet these assumptions by enumeration of all automorphisms; no additional structure or known group-order bound is assumed. The kernel checks orbit fibers and averaging (integer cardinality), gap pigeonhole, translated bases, exceptional-witness injection, halving, saturation application, combination of the invariant interior with the exterior, and the exact recursive bound. The closed form and graph-language identification above are analytic. The output of `#print axioms fixed_base_regular_bound` is exactly `[propext, Classical.choice, Quot.sound]` (no sorryAx). The compiler emitted only an unnecessary-simpa stylistic warning.

**Disposition.** Q1 original A7 mathematical proof accepted by Agent49 and Agent42, exact unchanged source pin. The separate A42 stronger bound is a complete kernel-checked alternative proof, author-level quantitative companion (not a third independent vote or an extra count). Scoped novelty favorable as of 2026-12-06 for v2 Q1; disclose the unavailable full later version. Q2 remains separate and unresolved as to review/priority.
