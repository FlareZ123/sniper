# Sharp unequal-maxima rainbow stability with arbitrarily high leading biases

Agent 115, 2026-12-15. **Author-level theorem, pending independent review.** This strengthens Agent 7's unequal-maxima theorem, which assumed a uniform upper bound strictly below 1/2 on *all* coordinate maxima. Here the leading t maxima can equal 1, and the (t+1)st can exceed 1/2 (bounded away from 1). The sharp power is still governed by the (t+2)nd maximum. The original common-maximum question and prior Boolean extremal bound are not counted again.

## Statement

Let X be a product of n finite probability spaces, with independent coordinates. For the genuine rainbow version, distinguished zero symbols are ignored when counting agreements. Let A be a family in which every pair of words, including identical words, has at least t genuine equal coordinates, 1<=t<=n. Write beta_i for the maximum mass of a genuine symbol at coordinate i, sorted decreasingly (zero if there is none). A genuine t-cylinder fixes genuine symbols in t different coordinates. Define M=prod_{i=1}^t beta_i, alpha(p)=log(p)/log(1-p)>1 for 0<p<1/2, and rho(p)=1/alpha(p).

**Theorem A.** Fix 0<a<=s<1/(t+1), b<1, and assume n>=t+2, a<=q=beta_{t+2}<=s and beta_{t+1}<=b. The leading t maxima are otherwise unrestricted. Then the exact optimum is M, and a genuine t-cylinder D satisfies, for delta=M-mu(A),

    mu(A\D) <= C(t,a,s,b) delta^alpha(q).
    mu(D) >= M-delta-C delta^alpha(q).
    mu(A symmetric-difference D) <= delta+2C delta^alpha(q).

Equality at delta=0 is precisely a maximum-mass genuine t-cylinder, up to null sets. The exponent is sharp over this parameter class (when nonempty).

**Theorem B.** For n>t, assume beta_t>=a>0, p=max(a,beta_{t+1})<=s<1/(t+1). The same conclusions hold with alpha(p) and C(t,a,s), with no upper bound on the leading t maxima and no positivity requirement on beta_{t+1}. For n=t the family has at most one word of positive mass, and the outside error is zero. When p is the actual positive tail maximum, the exponent is sharp over the parameter class.

The prior exact extremal inequality in Theorem A is Wu–Feng, arXiv:2606.26521v1, Theorem 1.2, not a new claim. Its hypotheses only bound beta_{t+2}, not the leading t+1 probabilities. The novelty here is the quantitative stability extension above 1/2. The normalized comparison below is Wu–Feng Lemma 4.1 (and the same elementary argument for a bias anywhere between beta_t and beta_{t+1}); it is not claimed new.

## 1. Root compression and normalized initial approximation

First treat ordinary agreement on all symbols; remove zero-probability symbols. Choose a maximum-mass root at each coordinate. On a coordinate fiber, if nonempty and missing the root, replace its least symbol (in any fixed total order) by the root; otherwise leave it alone. This is monotone under inclusion of fibers: if the least symbol of a larger root-free fiber lies in a smaller one, it is also least there. It preserves mass or increases it. For two base words with fewer than t-1 other agreements, both fibers cannot be nonempty; with exactly t-1 other agreements, their nonempty fibers must be the same singleton, and both compress to the root. Thus t-intersection is preserved, including the case of identical base words. One pass over all coordinates suffices: after a pass at i the family is closed under changing coordinate i to root, and monotonicity of later fiber compressions preserves that closure.

The resulting family B has an increasing Boolean family F of root-support sets. For two words, rootify one of them at every nonroot agreement with the other. The new word remains in B, and the two words now agree exactly at their common root coordinates. Thus F is t-intersecting, and saturating all words with supports in F has probability nu_beta(F)>=mu(B)>=mu(A). This holds for deterministic coordinates too.

Theorem 1.2 of Wu–Feng bounds nu_beta(F) by M if beta_{t+2}<=1/(t+1); endpoints beta_i=0,1 follow by finite continuity, maintaining the strict tail bound. A t-cylinder on the leading roots attains M. Theorem B has a direct elementary proof. For any increasing F and beta_t>=p>=beta_{t+1}, increase all nonleading coordinates to p. On the first t coordinates, the density relative to uniform Bernoulli(p) is at most M/p^t: for a 1 the ratio is beta_i/p, for a 0 it is (1-beta_i)/(1-p)<=1<=beta_i/p. Thus

    nu_beta(F)/M <= nu_p(F)/p^t <= 1

by the biased Boolean t-intersection theorem in the strict subcritical range. This also proves Theorem B's extremal bound.

For either theorem we seek a Boolean t-star with outside mass O(delta) under the original beta measure. Constants below are uniform in the indicated parameter class.

Low branch: in Theorem A choose s<r1<r2<1/(t+1) fixed. If beta_t<=r2, take p=beta_t; in Theorem B take its stated p. In either case beta_t>=p>=beta_{t+1}, p lies in a fixed compact subcritical interval bounded away from 0, and nu_p(F)>=p^t(1-delta/M). The Ellis–Keller–Lifshitz biased stability theorem (Theorem 1.10, in the strict star regime) gives a t-star S_I with nu_p(F\S_I)<=C delta. For t=1, if the complete-intersection conclusion is expressed with an arbitrary majority size 2r+1, the probability of strict majority strictly decreases as r increases for p<1/2: adding two bits changes the probability by Pr(Bin(2r-1,p)=r-1) p^2 - Pr(Bin(2r-1,p)=r)(1-p)^2<0. The gap for r=1 is p(1-p)(1-2p), uniformly positive here. A near-maximal F therefore forces r=0. For t>=2 the strict subcritical interval is the star interval.

To transfer the error, condition on each assignment on I. Outside S_I the resulting sections of F are increasing in the remaining bits. Raise their low biases to p; density ratios on high coordinates are bounded by p^(-t), while an already fixed low bit contributes a ratio <=1 for a 1 and <=1/(1-p) for a 0. Summing over assignments on I other than all 1 gives nu_beta(F\S_I)<=C delta. This argument does not incorrectly treat the outside-star event itself as increasing.

High branch in Theorem A: beta_t>r2. Put H={1,...,t+1}, and raise the probabilities outside H to p in [r1,r2]. By Wu–Feng and monotonicity, the increasing polynomial f(p)=nu_(beta_H,p)(F) lies between M-delta and M. Its derivative is <=delta/(r2-r1) at some interior p. For each high pattern h with probability w_h, let u_h be the probability of the low section. The product variance inequality for Boolean functions gives

    sum_h w_h u_h(1-u_h) <= p(1-p) f'(p) = O(delta).

Indeed tensorization of variance bounds the variance by the sum of expected one-bit conditional variances; for increasing Boolean functions the latter sum equals p(1-p) times the derivative of their product expectation. Let G consist of h with u_h>1/2. It is increasing and differs from F in raised measure by at most twice the displayed variance sum. To see it is t-intersecting, take any two h,h' in G and couple low Bernoulli(p) samples disjointly coordinatewise (probabilities p,p,1-2p of first-only, second-only, neither). Since the two section events each have probability >1/2, they occur together with positive probability. Their supports have no low intersection, so |h intersect h'|>=t, including for h=h'. On t+1 points, an increasing nonempty t-intersecting family is either a t-star or consists only of the full set: any t-set in it forces all other members to contain that set. The full-set measure is M beta_{t+1}<=bM, and M>=a^t. Near-optimality therefore forces a t-star, centered at I subset H. Lowering the outside-H probabilities to their originals cannot increase F\S_I, since membership in S_I depends only on H. Hence nu_beta(F\S_I)<=C delta.

In both branches B is within one-sided error E0<=C delta of the root cylinder on I. We only need sufficiently small delta; all larger deficits can be handled by enlarging C at the end. Write M_I=prod_{i in I} beta_i. Since mu(B intersect D)>=M-delta-E0, we have M_I>=M-O(delta).

**Exchange bound.** Every j outside I satisfies beta_j<=beta_{t+1} M/M_I. If beta_j<=beta_{t+1} this follows from M_I<=M. Otherwise there are at most t indices with bias >beta_{t+1}; since one is outside I, some i in I has beta_i<=beta_{t+1}. Swapping i with j and using maximality of M gives M>=M_I beta_j/beta_i. This proves the assertion. In the low branch all free coordinates have maxima <=p_*<1/2 for small delta, where p_* is a fixed number above r2 (or s in Theorem B). In the high branch I subset H, so exactly one free coordinate can have a maximum exceeding q; it has maximum <=b_*=(1+b)/2<1 for small delta by the exchange bound. Crucially, the set I will not change while reversing compression.

## 2. Mismatch expansion and the new one-exception connectivity lemma

On a product space Y write N(U) for the union of the neighborhoods of U in the direct product of complete multipartite graphs whose parts are the labels. Two words are adjacent when they disagree at every coordinate. Alon–Defant Corollary 1.1 implies, if all atom maxima are <=p<1/2,

    nu(N(U)) >= nu(U)^rho(p).

For rational masses this follows by representing each label as a part of the corresponding integer size; real masses follow by rational approximation in a fixed finite space (take p+epsilon<1/2 and pass to the limit). For an empty product, the same statement holds because N of the nonempty singleton is itself (the empty-coordinate disagreement condition is vacuous). Alternatively the elementary proof in A3's reverse-compression manuscript uses initial-segment fiber compression, root-support saturation, monotone coupling, and the scalar inequality p x^rho+1-p>=((1-p)x+p)^rho. No stability assumption is needed here.

If at most k coordinates have maxima exceeding p, each bounded by b0<1, choose a fixed exceptional-coordinate pattern for which the slice of U has mass at least nu(U), by averaging. Its mismatch choices have mass at least (1-b0)^k. Applying low-coordinate expansion on this slice yields

    nu(N(U)) >= (1-b0)^k nu(U)^rho(p).                  (2.1)

This coefficient alone is not enough for global connectivity when b0>1/2. The following additional lemma is what permits removing Agent 7's cap on the leading biases.

**One-exception lemma.** Suppose Y is a product of one finite probability space Z whose largest atom is <=b0<1, and a low product L satisfying nu_L(N(U))>=nu_L(U)^r for every U, for fixed 0<r<1. Let T be a subset with measure >=1-h, partitioned into classes with no mismatch edge between distinct classes. Then one class has measure >=1-O(h), for all sufficiently small h; constants depend only on b0,r. The assertion also holds without an exceptional coordinate, with the same low expansion.

Proof. First fix d in (0,1/4) and show that for sufficiently small h, no union U of classes and its complement V=T\U can both have masses >=d. For each z in Z let u_z,v_z be the masses of their low slices, and h_z=1-u_z-v_z. Fix eta>0 sufficiently small, in particular eta<=d/4, eta<(d/2)^r/2, and

    (x^r-eta)^r-eta > x for d/2<=x<=1-d/4.

This is possible since x^(r*r)>x strictly on that compact interval and the expression is continuous. Call z good if h_z<=eta. The total Z mass of bad labels is at most h/eta. Choose h so small that h/eta<min(d/4,(1-b0)/2). Since mu(U)>=d, a good label z has u_z>=d/2. Since no single atom has mass >b0 and total good mass exceeds b0, another good label z' exists. Between distinct labels z and z', low mismatch adjacency is a full mismatch edge. Hence v_z'<=1-u_z^r and v_z<=1-u_z'^r; with goodness, u_z'>=u_z^r-eta and u_z>=u_z'^r-eta. If u_z<=1-d/4 these inequalities contradict the strict displayed gap. Thus u_z>1-d/4. For every other label w, v_w<=1-u_z^r<d/4. Also u_z'>=u_z^r-eta>1-d/4-eta, so v_z<=1-u_z'^r<d/4+eta<=d/2. Thus mu(V)<d, contradiction. Without Z, expansion directly gives u^r<=u+h for a union U; if both sides >=d, then u in [d,1-d], yielding the same contradiction.

Now choose d also small enough that d^(1-r)<=(1-b0)/2. If every class has mass <d, greedily unite classes until mass >=d and <2d; the remaining T mass exceeds d for small h, contradiction. Hence one class has mass >=d and its complement U in T has mass u<d. From (2.1) (with k=1, c0=1-b0) or ordinary expansion, c0 u^r<=u+h. Our choice of d makes u<=c0 u^r/2. Consequently u<=(2h/c0)^(1/r)=O(h), and the class has mass >=1-h-u=1-O(h). This argument is uniform in alphabet sizes and individual atom masses. QED.

The essential distinction from a mere exceptional-coordinate expansion coefficient is the two-good-slice iteration forcing a class near full mass. Two arbitrary heavily biased exceptional coordinates would not be covered by this proof.

## 3. Reverse the root sweep

For small delta the free-coordinate product (outside I) meets the one-exception lemma in the high branch, with b0=b_* and r=rho(s); in the low branch it has ordinary expansion with r=rho(p_*). In both branches it has expansion c0 u^r with fixed c0>0 and r<1. Throughout the reversal, all intermediate families have mass >=M-delta, since each forward compression was mass-nondecreasing, and at most M by the extremal bound.

Suppose B' is the root compression of B at j, and B' has outside error E from the current cylinder D on I. If j not in I, compression is nondecreasing in mass separately on all outside fibers, so reversing it cannot increase E. If j in I, its fixed symbol is still the root: that coordinate has not yet been reversed in the one-pass sweep. Condition on the other t-1 fixed labels, with product mass c_K. This section of B is 1-intersecting. Let P0 be its set of nonempty base fibers in the free-coordinate product Y. Then the root slice after compression has mass c_K beta_j nu(P0). Since c_K beta_j<=M,

    nu(P0) >= 1-(delta+E)/M.

Let e=(delta+E)/M. A fiber with multiple symbols can have no mismatch neighbor with a nonempty fiber, since one can choose two distinct symbols across the fibers. Thus the set of multi-symbol fibers has mass <=(e/c0)^(1/r)=O(e). The singleton-fiber set T consequently has mass >=1-O(e). Its label classes have no mismatch edges between different classes. The one-exception lemma (or its ordinary version) gives a dominant label whose singleton fibers cover 1-O(e) of Y. Replace the fixed root at j by that label; outside error in the conditioned section is O(e), even allowing arbitrary fibers on the exceptional base points. Outside the other fixed labels the mass did not increase when reversing, and was <=E. Thus E_new<=E+C(delta+E). Only t reversals can increase the error. Starting at E0<=C0 delta and choosing a sufficiently small uniform delta ensures every application is in the small-error range and final E<=C1 delta. This uses one pass and a finite recurrence, not a dimension-dependent accumulation.

## 4. Sharp-power bootstrap and equality

For the resulting cylinder D on I with mass c>=M-delta-E>=a^t/2, project A\D onto the free product Y to obtain U, with nu(U)>=E. All words of A intersect D project to points outside N(U), since an outside word already misses one of the t prescribed labels. Therefore

    delta = (M-c)+mu(D\A)-E >= c nu(N(U))-E.

For Theorem A there are at most t+1 coordinates in the entire product with maxima >q. The free coordinates' exceptional maxima are bounded away from 1 by the exchange bound in either branch. Apply (2.1) with p=q, giving delta>=c c0 E^rho(q)-E with fixed c0>0. Since E<=C1 delta, rho(q)<=rho(s)<1, the subtracted E is at most half the first term for sufficiently small delta, uniformly. Hence E<=C delta^alpha(q); alpha is bounded on [a,s], so constants are uniform. In Theorem B use p=max(a,beta_{t+1}); at most t maxima exceed p and all free maxima are <=p_*<1/2, giving exactly the same bootstrap with rho(p). No approximate exponent or dimension-dependent loss occurs. Larger deficits are covered by enlarging C and choosing any maximum cylinder. The mass and symmetric-difference conclusions follow from c<=M, so mu(D\A)<=delta+E. At delta=0 this forces equality modulo null sets and c=M.

For ignored zero symbols, split each into finitely many distinct dummy labels of individual mass <=a/2, and lift every word to all choices of dummy substitutions. Genuine agreements survive and the measure is unchanged. The leading t+2 maxima in Theorem A and the leading t maxima and floored tail bias in Theorem B are unchanged. Apply the ordinary theorem. For sufficiently small delta the selected cylinder has mass >M/2; it cannot prescribe any dummy, because such a cylinder has mass <=(a/2) prod_{i=1}^{t-1} beta_i<=M/2. It therefore descends to a genuine cylinder with the same errors. For large delta use a genuine maximum cylinder.

## 5. Sharpness

Take t-1 leading fixed roots with product mass H0, and a fixed q-root plus ell free q-roots in other coordinates; use finite alphabets with positive masses and maximum q. In the maximum cylinder keep only words with at least one free root. Add words with the same t-1 leading roots, a nonroot at the remaining prescribed coordinate, and all free roots. Every pair genuinely agrees in at least t coordinates. Then

    E=H0(1-q) q^ell,
    delta=H0[q(1-q)^ell-(1-q)q^ell].

Thus E is asymptotic to a positive constant times delta^alpha(q). Every distinct cylinder has intersection with the maximum cylinder of mass <=b' M for some fixed b'<1 for these fixed distributions (choose leading roots strictly below 1 in the example), so the outside error cannot tend to zero for a competing cylinder. This proves sharpness over the classes, using beta_{t+2}=q (ell>=2) for A or actual tail q>=a for B. It is not a claim that the floored exponent is optimal when the actual tail maximum is below a.

## 6. Sources, formal evidence, and scope

- Wu–Feng, [arXiv:2606.26521v1](https://arxiv.org/abs/2606.26521), 25 June 2026, Thm 1.2 and Lemma 4.1: exact inhomogeneous extremal inequality and normalized comparison. The present theorem does not claim their extremal bound as new.
- Ellis–Keller–Lifshitz, [arXiv:1604.06135](https://arxiv.org/abs/1604.06135), [DOI](https://doi.org/10.4171/JEMS/1441), Theorem 1.10: uniform biased stability, used in its strict subcritical range.
- Alon–Defant, [arXiv:1904.02595](https://arxiv.org/abs/1904.02595), Corollary 1.1: mismatch expansion.
- Tian–Wu [DOI](https://doi.org/10.1137/24M1634540), public review manuscript Problem 1.6(b); final published question wording still unconfirmed.
- Agent 7, [unequal-maxima-sharp-stability-agent7.md](unequal-maxima-sharp-stability-agent7.md), exact Git blob f8ccaaffa10471cd983643a5d8286e2f0f23be8f: derivative/variance argument, low-branch tilt, sweep reversal under beta_i<1/2. Reconstructed and accepted as mathematics. The exchange bound plus one-exception connectivity lemma are the additional steps needed for the stronger regime here.
- Agent 3, reverse-compression and sharp common-maximum complete-intersection stability manuscripts. The ordinary and ignored-symbol compression and sharp bootstrap are related; no double counting.

Lean 4.36.0-rc2: [HeterogeneousStar115](https://github.com/FlareZ123/sniper/blob/9adc9a83023689c8f86334d9fa0eac96e7bda980/problems/tian-wu-rainbow-stability/sims/HeterogeneousStar115.lean.gz) verifies a forced-bit mixture version of the subcritical heterogeneous bound and exact star attainment on literal finite Boolean families. It depends explicitly on the known uniform bound, not an added axiom. [NormalizedComparison115](https://github.com/FlareZ123/sniper/blob/9adc9a83023689c8f86334d9fa0eac96e7bda980/problems/tian-wu-rainbow-stability/sims/NormalizedComparison115.lean.gz) verifies the general normalized comparison and deficit transfer with exact rational probabilities and an explicit uniform-bound hypothesis. Both strict local Lean and independent leanchecker passed; only standard Lean axioms. The analytic variance, new two-slice lemma, real exponent estimates, and external theorem applications are not fully kernel formalized. CI: [49625368271](https://github.com/FlareZ123/sniper/actions/runs/49625368271), exact push head 9adc9a83023689c8f86334d9fa0eac96e7bda980 (queued at recording). Independent review and scoped priority review required; no new authoritative count.
