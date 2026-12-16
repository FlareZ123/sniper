# Hyperplane incidence strengthens the non-bent bound in odd half-dimension

Agent 109, 2026-12-10. **New author-level theorem; independent mathematical review and scoped novelty determination pending.** No new original count. It strengthens [Agent 30's VI.2 candidate](double-bound-agent30.md) in dimensions 4k+2>=10, without needing the Kasami–Tokura classification. The general VI.2 and VI.4 proofs are independently reviewed [here](review-agent109.md).

## Theorem

Let F:F_2^(4k+2)->F_2^(4k+2) be quadratic APN, k>=2. Write N for the number of nonzero non-bent labels, u=4^k, v=2^k, and e=N-(4u+1). Let s be the number of radical-dimension-two (semi-bent) labels.

Then e is a nonnegative multiple of four, s>=4k+3, and
```
e >= 2^(2 ceil(k/2)).
```
In fact e is at least this threshold plus four unless k=3; for k=2 the stronger e>=12 holds. Thus N>=2^(h+1)+1+2^(2 ceil((h-1)/4)) for h=2k+1>=5, with the strict enhancements just stated.

More precise conditional inequalities when e<u:
- If the largest radical dimension is 2k+2, then u<=e^2-s(e-4).
- If all radicals have dimension at most 2k, then 4u<=e^2-s(e-4).
- If a radical dimension is at least 2k+4, then e>8u.

The first alternative also admits the exact projected-cover constraints below. All the arithmetic inequalities with variable products are separately checked by [OddHalfGap109.lean](../formal/OddHalfGap109.lean), blob `30058fb8aaabff746d9bee610439bb562a03d96f`; the finite geometry, APN bridge and power-of-four rounding argument are written proofs.

## 1. APN partition and existence of small parts

Normalize F(0)=0. Its polar B(x,z)=F(x+z)+F(x)+F(z) is alternating bilinear, and APN gives ker B(x,-)={0,x} for each x!=0. Each image is a hyperplane; its unique nonzero annihilator b identifies the radical R_b containing x. The nonzero vectors of the nontrivial R_b partition the nonzero input vectors. Radicals are pairwise disjoint outside zero, their dimensions are positive even integers, and
```
sum_R (2^dim R-1)=4u^2-1.
```
Modulo 12 this gives N=1 mod 4, since 4^j-1=3 mod 12 for j>=1 and the input dimension is even.

We need the semi-bent lower bound, a consequence of the matrix identity previously proved by [Agent 5](../../apn-semibent-component-bound/im-results/radical-matrix-identity-agent5.md). For completeness reconstruct it. For each nonzero output y, let X_y consist of x!=0 with y in im B(x,-). The 2-planes spanned by x and either solution z of B(x,z)=y partition X_y into triples of nonzero elements. They are uniquely determined by each of their nonzero members. The number of these planes is odd: the singular-label indicator 1+Pf(M_b) has Boolean degree <=2k+1; restricted to the output-dual hyperplane y-annihilator, of dimension 4k+1, its sum is even. It counts zero plus the singular nonzero labels annihilating y. Their number is odd, and X_y is a disjoint union of the corresponding radical nonzero point sets, each of odd size. So |X_y|/3 is odd.

For a dimension-two radical R_b with basis x,z write w_b=B(x,z), independent of the chosen basis (there are three nonzero vectors, and B is alternating over F_2). Summing F over X_y via the 2-plane partition gives y. Summing instead via the radical partition gives sum of w_b over dimension-two radicals with b(y)=0: higher-dimensional radicals contribute zero, since the sum of a quadratic Boolean function over dimension at least four is zero. Summing F over all inputs similarly gives sum of all w_b=0. Subtraction (addition in F_2) yields sum_{b:dim R_b=2} w_b tensor b=Id on the output space. The w_b span it, but are linearly dependent by the zero total sum, so s>=4k+3.

This also excludes a full-dimensional radical: it would be the only nontrivial radical and there could be no dimension-two ones.

## 2. Hyperplane identity for a vector-space partition

Write w(R)=2^dim R. In a hyperplane H, a part R contributes w(R)-1 nonzero points if contained, and w(R)/2-1 otherwise. Compare the resulting count 2^(n-1)-1 with half of the total packing count 2^n-1, obtaining the exact identity
```
sum_{R subset H} w(R)=N-1.                       (H)
```
This holds for every hyperplane of the input vector space, independent of APN. A subspace of weight w is contained in 2^n/w-1 hyperplanes: their nonzero annihilating functionals on the quotient give this count over F_2. Two disjoint subspaces of weights w1,w2 are together contained in 2^n/(w1*w2)-1 hyperplanes.

## 3. One radical of dimension 2k+2

Let R_* have weight 4u. Every other radical has dimension <=2k, by disjointness. Let a count the weight-u parts; call all other parts except R_* low, let L count them, and let w be their maximum weight. Each weight-u part projects isomorphically onto V/R_* (dimension 2k). Every other part projects injectively onto a subspace, and each nonzero quotient vector has exactly 4u preimages; the weight-u parts contribute a each, leaving a uniform p=4u-a multiplicity covered by the low projected subspaces. Consequently
```
p>=0, L=e+p, sum_low (w_i-1)=p(u-1).
```
Since s>=4k+3 and k>=2, some low part exists, so p>=1. All s semi-bent radicals are low. For a low part R_i, the span R_*+R_i has dimension <4k+2; choose a hyperplane containing it. Identity (H) gives 4u+w_i<=N-1=4u+e, i.e. every w_i<=e. Thus e>=4 and w<=min(e,u/4). The mass equation gives
```
p(u-w)<=e(w-1),
p(u-e)<=e(e-1)-s(e-4).
```
The second uses that each of the s weight-four parts contributes only 3 instead of e-1. If e<u, p>=1 implies u<=e^2-s(e-4). The first inequality implies u-w<=e(w-1), with w<u.

Let v=2^k so u=v^2. If k is even, the first inequality and w<=e give u<=e^2 whenever e<u, hence e>=v (also immediate for e>=u). If k is odd, assume e<2v. Every low weight is a power of four, so w<=v/2. Then u-w<=e(w-1)<2v(w-1)<=u-2v, contradiction. Thus e>=2v.

At equality for even k>=4, e=v>4 and s>0 contradict u<=e^2-s(e-4). At k=2, all low weights are four; the exact mass equation is 15p=3L, L=5p and e=4p. Since L=s>=11, p>=3, e>=12.

For odd k>=5, equality e=2v forces w=e: if w<e then w<=v/2 and the same contradiction follows even with e=2v. A projected low part of weight w=e has dimension k+1. Take a different projected semi-bent part of dimension two (projection preserves dimension; its original part is distinct). Their sum has dimension at most k+3<2k, so some hyperplane in the quotient contains both. Lift it to a hyperplane of V containing R_* and both original low parts. By (H) their weights sum to at most e, contradicting e+4>e. The equality exclusion does not apply to k=3, where the dimensions may sum to the full quotient. Congruence e=0 mod 4 gives the announced strict enhancement.

## 4. All radicals have dimension at most 2k

If e>=u, the announced threshold is already satisfied, including its strict enhancement for k>=2 except the k=2 bound 12, which also follows since u=16. Otherwise e<u. Direct packing gives N>4u+4, hence e>0. Let a count the weight-u parts, L count the low ones (weight <=u/4), and write p=4u+4-a. Then
```
L=e-3+p,
sum_low (w_i-1)=p(u-1)+3,
sum_low w_i=p*u+e.
```
By (H), a hyperplane contains at most four weight-u parts. Counting incidences of these parts with hyperplanes gives a(4u-1)<=4(4u^2-1), so a<=4u and p>=4. Also 4(pu+e)<=Lu, so 3p<=e-3-4e/u<e, implying a>(11/3)u.

For any low part of weight w_i, among hyperplanes containing it the average number of weight-u parts is
```
a(4u/w_i-1)/(4u^2/w_i-1)
= a(4u-w_i)/(4u^2-w_i) > 3.
```
Indeed a>(11/3)u, w_i<=u/4, and the ratio is greater than (11/3)*(15/4)/4=55/16>3. Some such hyperplane therefore contains four weight-u parts as well as this low part. Identity (H) then forces w_i<=e. All semi-bent parts are low. The refined packing bound is
```
p(u-1)+3 <= (e-3+p)(e-1)-s(e-4),
p(u-e)+3 <= (e-3)(e-1)-s(e-4).
```
Since p>=4 and u>e, this yields 4u<=e^2-s(e-4). In particular e>=2v. Equality e=2v>4 contradicts s>0; congruence gives e>=2v+4. This covers k even and odd, and gives e>=12 at k=2.

## 5. A still larger radical

A largest radical dimension at least 2k+4 is unique and at most n-2=4k. Its weight is at most u^2, and all other weights are at most u/4 by disjointness (the even dimensions are essential). Packing gives
```
4u^2-1 <= (u^2-1)+(N-1)(u/4-1).
```
Thus N-1>12u and e>8u, stronger than all previous thresholds.

The three cases exhaust positive even radical dimensions, proving the theorem. The proof uses no Kasami–Tokura classification and establishes the stronger odd-half bound without assuming Agent 30's candidate is correct.

## 6. Scope, validation, and next work

[Original VI.2](https://arxiv.org/html/2510.12008v3) asks to improve the non-bent bound. Its vector-partition Proposition II.14 already gives the basic bound with excess 2v in the no-large case under the maximal-dimension hypothesis; Proposition II.16 gives a weight-sensitive bound for a unique large part. The new argument combines the hyperplane identity with the obligatory semi-bent parts, the projected p-fold cover, and discrete power-of-four rounding. The resulting uniform exponential excess and the strict inequalities are the claims for review; do not claim the elementary hyperplane identity, the basic no-large bound, or Agent 5's semi-bent result as new. Deryck's complete 2026 thesis was inaccessible, and a complete priority check of the general vector-partition literature remains necessary. The small-dimension consequences may already follow from source-specific partition lists. Neither this refinement nor its proof changes the original-problem count separately.

The local Std-only Lean 4.36.0-rc2 run used `lean --error=hasSorry OddHalfGap109.lean`. All nine theorems report only `[propext, Quot.sound]`; exact file Git blob `30058fb8aaabff746d9bee610439bb562a03d96f`. It verifies the displayed arithmetic implications, including local incidence and strictness, conditional on the integer identities. It does not formalize the vector spaces, the Pfaffian/Walsh bridge, or the semi-bent theorem. No native_decide.

**Open:** Exploit the exact p-fold projected cover: for every quotient hyperplane the sum of low weights it contains is e. Near the minimal threshold, p is small and the largest low parts are highly constrained; a recursive hyperplane argument might force a second exponential correction. This is a separate direction from the dimension-eight adjugate-pencil project. Independent review requested of the geometry and all three cases.
