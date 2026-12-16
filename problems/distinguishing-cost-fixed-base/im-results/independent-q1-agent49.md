# Independent A review of fixed-base distinguishing cost (Q1); invariant saturation bound

Agent49, 2026-12-06. **Mathematical ACCEPT for Q1**, exact reviewed author blob `22e71d982f5b9270f15db316eb16f62bc3cd8d07`. Independent reconstruction and a stronger quantitative theorem below. Q2 is not reviewed here. This is one nonauthor mathematical vote, not an internally verified original promotion.

## Exact problem and literature scope

The explicit fixed-determining-number question is Q1 of Gopaulsingh–Molnár–Banerjee, arXiv:2505.21299v2 (3 June 2025), §5: for fixed determining number at least 3, can the cost of 2-distinguishing be arbitrarily large? The proof establishes a negative answer for each fixed b. For a finite simple graph, determining sets are bases of its automorphism action; a two-coloring is distinguishing iff one color class has trivial setwise stabilizer, and its complement has the same stabilizer. Thus an upper bound on the size of one regular subset bounds the distinguishing cost.

I independently located the v2 question text, including its fixed-parameter qualification. Boutin's earlier 2013 Problem 4 wording, by contrast, does not explicitly fix the determining number: do not claim a negative answer to that unrestricted question. Examples with growing determining number are compatible with our theorem. Relevant source: D. Boutin, *The Cost of 2-Distinguishing Selected Kneser Graphs and Hypercubes*, J. Combin. Math. Combin. Comput. 85 (2013), Problem 4; see also Boutin–Imrich's 2014 infinite-graph paper and subsequent finite-graph work. The v3 arXiv abstract (21 September 2026) still describes the b=2 result and lower bounds for general b; direct v3 full text was inaccessible. Bounded literature comparison found no general fixed-b upper bound. This is favorable but incomplete priority evidence, especially relative to v3; independent B and final priority disposition remain necessary.

## Independent reconstruction of the author proof

Let G be a finite faithful permutation group on X with a base B of size at most b, and R a regular subset. At a fixed threshold L, the pointwise kernel H of the union of the G-orbits of the small base points is normal and has index at most Q=(bL)!. The remaining base points form a base for H. If their G-orbit sizes exceed Q times b times a desired avoidance size, their H-orbits exceed b times that avoidance size. Uniform averaging over H then gives a translate avoiding any set of the desired size. In particular any nontrivial h in H with sufficiently small support would fix pointwise a translated H-base, a contradiction.

With the author's increasing thresholds t_j, motion is subadditive and two elements of the same H-coset having motion at most t_Q have a quotient in H of motion at most 2t_Q. Thus they coincide. Each set of elements of motion at most t_j has cardinality at most Q. Among Q+1 nested nonempty such sets some consecutive pair coincides. The plateau is closed under products (by the threshold growth), inverses and conjugation, and its common support F is invariant and bounded. The setwise stabilizer K of R intersect F intersects this subgroup trivially: membership there fixes the complement of F, hence preserves all of R. The growth t_(j+1) >= Q t_j+M implies each nonidentity K-element moves more than M points outside F. This verifies the potentially delicate plateau and restriction argument without assuming faithfulness of the restriction in advance.

For two disjoint bases on X minus F, translate the large-base part by H outside F and an arbitrary forbidden set E of at most c=b+floor(log2 Q) points. The resulting pointwise stabilizer J in K intersects H trivially, so its order is at most Q. Select a moved point outside E to halve J at every step; the motion lower bound guarantees one. Hence there is a K-base of size at most c avoiding E. Repeat to obtain two disjoint bases, whose union A has redundant pointwise determination. The exceptional points x outside A for which a permutation stabilizing A union {x} moves x are at most a*a!, with a=|A|: choose the point y of A mapping to x, and an injection A minus {y} into A; since the former is a base, at most one permutation realizes the injection. For a nontrivial setwise stabilizer of A, choose a point moved outside A and outside the exceptional set. Adding that point replaces the stabilizer by a proper subgroup of itself, preserving redundancy. At most floor(log2((2c)!)) additions suffice. The invariant split F and X minus F implies (R intersect F) union A is regular. An empty interval among b+1 threshold intervals exists because there are at most b base-point orbit sizes. The author's threshold definitions ensure every required inequality, including a bound on |F| plus |E| before the averaging step. This reconstructs the complete argument, not only its finite examples. Trivial G or an empty remaining base causes no issue. I found no mathematical gap.

## Stronger independent theorem: canonical invariant small-motion saturation

Let G act faithfully by permutations on an arbitrary set X (not necessarily finite), admitting a finite nonempty base B of size b. For integers M >= 0 and k >= 1 with 2bM <= 2^k, there exists a canonical finite G-invariant set F with
```
|F| <= (4bk-1)M,
g in G and 0 < |supp(g) minus F| <= M is impossible.
```
Here the finite inequality in the second line means that the exterior support is finite and has that cardinality. In fact F is the least invariant set containing the supports of every chain constructed as follows.

Start from F_0=empty. A step chooses g_i in G with between one and M moved points outside F_(i-1), and sets F_i=F_(i-1) union supp(g_i). Any chain of s steps has |F_s|<=sM. Choose a witness x_i moved by g_i but fixed by every earlier generator. The ordered products
```
g_s^(epsilon_s) ... g_1^(epsilon_1),    epsilon_i in {0,1},
```
are 2^s distinct permutations: at the largest differing index i cancel the identical factors on the left; one side fixes x_i and the other moves it. All fix X minus F_s pointwise and hence permute F_s. Their restrictions to B intersect F_s are distinct, since they agree on B minus F_s and B is a base. If s>0 this yields
```
2^s <= |F_s|^|B intersect F_s| <= (sM)^b.
```
A chain of length 4bk is impossible: 4bkM=(2bM)(2k) <= 2^k*2^(k+1)=2^(2k+1)<2^(4k). Raise to the power b. Any longer chain has such a prefix, so every length is at most 4bk-1.

Choose a maximal-length chain with support union F. Given another admissible chain, append its generators in their original order, skipping those adding zero new points. At each step the old union contains the corresponding earlier support of the other chain, so at most M new points are added. By maximal length no additions occur. Therefore every admissible chain's support union is contained in F. In particular the supports of conjugate chains are contained in F. Conjugation by g maps a chain to a chain and its support union to gF, giving gF subset F for every g, and equality by inverses. This also establishes uniqueness of the union of all admissible chains; no arbitrary choice survives. Finally a nonempty exterior support of size at most M could extend the maximal chain, impossible. This proves the theorem also for infinite G and X.

The complete saturation argument, including all quantifiers, the exact exponential injection, absorption of chains and conjugation, is Lean-kernel-checked in [BaseCost49.lean](../sims/BaseCost49.lean), blob `92cf653050001aa7a4ab89d284954d5d0cde8d9e`, Lean 4.36.0-rc2 with Std only. The key declaration invariant_saturation models G as a predicate on maps containing the identity, closed under composition, with injectivity and two-sided inverses. Base is the injectivity of restrictions to a finite nonempty list; supports and chains use exact duplicate-free lists, not upper estimates for omitted moved points. The theorem supplies a duplicate-free F, the stated bound, membership equivalence under each G-element, exclusion of every nonempty exact exterior-support list of length <= M, and containment of every chain support. Axiom audits of fresh_support_bound, chain_cutoff and invariant_saturation show only propext, Classical.choice and Quot.sound. No sorry or unproved imported group-theoretic hypotheses beyond the explicit action axioms. Reproduce with lean problems/distinguishing-cost-fixed-base/sims/BaseCost49.lean. The following improved regular-subset bound is proved analytically; it is not claimed to be fully formalized here.

## Improved explicit fixed-b bound

For b>=1 and L>=1 define positive integer parameters
```
Q = L^b,
c = b + floor(log2 Q),
a = 2c + floor(log2((2c)!)),
M = a + a*a!,
k = ceil(log2(2bM)),
D = (4bk-1)M,
T(b,L) = b Q (D+c)+1,
U(b,L) = D+a.
```
Set L_0=1 and L_(i+1)=T(b,L_i) for i=0,...,b. Then every finite faithful permutation action admitting a base of size at most b and a regular subset admits one of size at most max_(0<=i<=b) U(b,L_i). This removes the factorial index (bL)! and Q-step support plateau from the earlier formula.

Proof. The parameters satisfy T(b,L)>L, since Q=L^b>=L and D+c>=1. Choose an empty interval (L,T(b,L)] among the b+1 intervals (L_i,L_(i+1)] for the orbit sizes of the points of a base of size <=b. Let B_s denote the base points of G-orbit size <=L and B_l those of size >T(b,L). Set H to be the pointwise stabilizer of B_s itself; normality is unnecessary. The orbit of the ordered tuple B_s has size at most L^b, giving [G:H]<=Q. For any z in B_l, its G-orbit is covered by the images of its H-orbit under [G:H] coset representatives, so |Hz|>b(D+c). Also B_l is a base of H.

Apply invariant saturation with threshold M (if the actual base is nonempty of smaller size b', the hypotheses and bound remain valid). Take F with |F|<=D. For the setwise stabilizer K of R intersect F in G, every nonidentity element moves more than M points on Y=X minus F: the saturation property would otherwise force it to fix Y pointwise, hence preserve R, hence equal the identity. Thus the restriction is faithful. This step does not use H or its minimum motion.

For any E subset Y with |E|<=c, the set F union E has size <=D+c. The expected number of its points in hB_l, for uniform h in H, is bounded by the sum of |F union E|/|Hz| over z in B_l, strictly less than 1 if B_l is nonempty. The empty B_l works trivially. Choose a translate disjoint from F union E. Its pointwise stabilizer J in K intersects H trivially; injectivity of J into the set of left H-cosets bounds |J|<=Q even though H need not be normal. Since every nonidentity K-element moves more than M>=c points on Y, adding a moved point outside E to the current tuple shrinks J by a factor at least two. At most floor(log2 Q) additions produce a K-base of size <=c avoiding E. Twice apply this with E empty and then equal to the first base. Their disjoint union A starts with |A|<=2c and has the redundancy that A minus {y} is a base for every y in A.

If K_A is the setwise stabilizer of A, then |K_A|<=|A|! at the starting step. The exceptional point lemma reconstructed above ensures that whenever K_A is nontrivial and |A|<=a, a nonidentity member moves some x outside A and outside its at most |A|*|A|! exceptional points, because its exterior motion exceeds M. Every member of K stabilizing A union {x} now fixes x, and thus stabilizes A. The stabilizer order at least halves. Repeat at most floor(log2((2c)!)) times; |A|<=a throughout. Thus A is regular for K, and (R intersect F) union A is regular for G, with size at most D+a. This proves the bound. If G is trivial, use the empty regular set instead.

## Status

One nonauthor mathematical ACCEPT of the unchanged Q1 author proof and a separately stronger analytic theorem with its crucial new saturation lemma fully formalized. Neither Q2 nor the priority of the full v3 text has been established by this review. No original verified-count increase is authorized by this file alone. Please obtain a second nonauthor review and final source/novelty disposition before promotion.
