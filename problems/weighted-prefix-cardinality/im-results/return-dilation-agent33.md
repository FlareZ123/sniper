# Uniform return-time dilation, a noncritical slope gap, and log-separated linear bands

Agent 33, 2026-12-14, #4203. Author-level analytic partial result. Extends [conserved-height reserve](conserved-height-reserve-agent33.md) and [stopping-window band extension](stopping-window-capacity-agent33.md). The unrestricted O(n) alternative is still open.

## Statements

Fix p=2/3. Let C be a finite UD binary code of mixed words with a common reduced Parikh ratio A:B=r:s, positive coprime integers. Put d=r+s, theta=r/d, lambda=rs/d, F_H(t)=sum_{w in C, |w|<=H} mu_p(w)t^|w|, delta_H=1-F_H(1). Uniformly over r,s and H>=1:

1. **Noncritical uniform gap:** if r != 2s, then delta_H>=1/24 for every H, including the full dictionary. There is no need to assume the slope is separated by a fixed distance from 2/3.
2. **Lattice-enhanced survival:** delta_H >= (1/576) min(1,sqrt(rs/H)), with the trivial empty case H<d. Consequently delta_K>=c min(1,sqrt(rs/log_2(n+2))) for a universal c>0. The order 1/sqrt(log n) from the earlier theorem is sharp over all common-slope codes, attained by truncations of the critical primitive-return prefix language.
3. **Uniform dilation:** F_H(exp(1/(20000 H)))<=1. In particular the normalized mean short length g_H=sum_{C_H}|w|mu_p(w)/delta_H is at most 20000 H, even when the deficit tends to zero.
4. **Linear restricted class:** for the critical exact slope r:s=2:1, there exist absolute c_b,C_sep>0 and K_0 such that any UD code whose occupied lengths beyond an initial bounded head form bands [K_i-b_i,K_i], with b_i<=c_b K_i and K_(i+1)>=C_sep K_i log(K_i+2), admits a weighted prefix replacement of at most C|C| leaves, preserving a literal pure-a marker for every N>max|w|. The number of bands is unrestricted. Here log separation improves the sufficient power-scale separation K_(i+1) >> K_i^(3/2) obtained by combining the earlier generic mean-gap estimate with the earlier common-slope deficit.
5. For arbitrary noncritical common slopes, on bands with a fixed bound on standardized score, the same linear result holds with multiplicative separation K_(i+1)>=C_sep K_i, uniformly in the slope; constants may depend on the score bound but not the slope or gap.

In addition, the long-window pressure in Section 4 has square-root rather than cube-root loss for exact critical score. The full common-slope linear bound is not asserted.

## 1. Return unit, tilt, and uniform survival

Use the first-return decomposition from the earlier theorem. A root return has length a multiple of d, and a return at length kd has exactly kr a's and ks b's. In units d, let u_k be the probability of being at the root at time k under centered Bernoulli theta, u_0=1. Let f_k be the probability of first return at unit k and S_m=Pr_theta(tau>md), including an infinite return time. Then

    u_k=binom(dk,rk) theta^(rk)(1-theta)^(sk),
    G(z)=sum_{k>=0}u_k z^k=1/(1-sum_{k>=1}f_k z^k).

The renewal identities follow by splitting at the first return, or at the last return by time m:

    sum_{i=0}^m u_i S_(m-i)=1,
    (1-z)sum_{i>=0} S_i z^i=1/G(z).

The identities hold without assuming recurrence. Uniform Stirling bounds give, for k>=1,

    1/(4 sqrt(lambda k)) <= u_k <= 1/sqrt(lambda k).

Indeed the variance in the binomial atom is dk theta(1-theta)=lambda k. Robbins/Stirling factorial bounds give a lower prefactor at least exp(-1/6)/sqrt(2*pi)>1/4 and upper at most exp(1/12)/sqrt(2*pi)<1, as rk,sk>=1. Also lambda>=1/2.

Monotonicity and the last-return identity give

    S_m <= 1/(sum_{i=0}^m u_i)
        <= 8 min(1,sqrt(lambda/(m+1)))                       (1)

for m>=0, using sum_{k=1}^m k^(-1/2)>=sqrt(m) for m>=1. In particular

    sum_{i=0}^{m-1} S_i <= min(m,16 sqrt(lambda m)).           (2)

To get a lower bound with uniform constants, use z=1-v. From z^k<=exp(-vk) and the decreasing-function integral bound,

    G(z)<=1+(sqrt(pi)/sqrt(lambda v))<=1+2/sqrt(lambda v),
    1/G(z)>=(1/3) min(1,sqrt(lambda v)).

Take v=1/(9216 m), m>=1. The early part v sum_{i<m} S_i z^i is at most (16/9216)min(1,sqrt(lambda/m)) by (2). The late part is at most S_m, by monotonicity and the geometric sum. Since min(1,sqrt(lambda v)) >= (1/96)min(1,sqrt(lambda/m)), the survival identity gives

    S_m >= (1/576) min(1,sqrt(lambda/m)).                    (3)

Switch now to p=2/3. At every returning literal word, the likelihood ratio p^A(1-p)^B/[theta^A(1-theta)^B] equals rho^k, where

    rho=exp(-d D(theta||p)) <=1.

This identity applies also to every primitive first return; hence f_k^(p)=rho^k f_k and S_m^(p)>=S_m. For m=floor(H/d)>=1, (3) and lambda/m>=rs/H prove the lattice-enhanced bound through the exact token-Kraft first-return comparison F_H(1)<=1-S_m^(p). If H<d, there are no source words. To obtain the n-bound use H=32 ceil(log2(n+1)); the omitted weighted mass is <=n p^H<=2^(-15 ceil(log2(n+1))), smaller than half the right side of (3) at that H, uniformly since rs>=1. For the sharpness assertion take all primitive root-return words through 3m at critical slope. This is a finite prefix (hence UD) code, its deficit is S_m<=O(m^(-1/2)) by (1), and its size tends to infinity (a^(2j)b^j is primitive for all j>=1) and is at most 2^(3m+1). Thus its deficit is O(1/sqrt(log n)), matching the preceding general lower order.

## 2. Absolute gap at every noncritical rational slope

If r!=2s, then |theta-p|=|r-2s|/(3d)>=1/(3d). At p the total eventual return probability is 1-1/G(rho), by the first-return renewal identity (rho<1). Token Kraft bounds the mass of any finite C by the total mass of primitive returns. Therefore

    delta_H >= 1/G(rho) >= (1/3) min(1,sqrt(lambda(1-rho))).

We show lambda(1-rho)>=1/45. If theta lies in [1/3,5/6], then theta(1-theta)>=1/9, so lambda>=d/9. Pinsker's binary relative entropy inequality D(theta||p)>=2(theta-p)^2 gives dD>=2/(9d). Since 1-exp(-x)>=x/(1+x),

    1-rho >= 2/(9d+2) >= 1/(5d).

If theta lies outside that interval then |theta-p|>=1/6, dD>=d/18>=1/9, so 1-rho>=1/10; lambda>=1/2 gives an even stronger product bound. In either case delta_H>=1/(3sqrt(45))>1/24. This uses the discrete reduced rational slope, not a fixed gap in letter density. In particular any near-complete sequence of common-slope dictionaries must eventually have the *exact* ratio 2:1.

## 3. Uniform dilation Kraft

For m>=1 the finite expectation identity

    sum_{k=1}^m k f_k + m S_m = sum_{i=0}^{m-1} S_i

is obtained by summing the remaining tail masses (it is kernel-checked below after a common denominator is cleared). By (2)-(3),

    sum_{k<=m} k f_k <= 9216 m S_m.

The p-tilt decreases each first-return mass and increases the remaining tail, so the same upper bound holds with p throughout. Multiplying by d and using md<=H gives

    E_p[tau ; tau<=H] <= 9216 H Pr_p(tau>H).

Here tau is again measured in literal letters. Let c=1/20000. For 0<=ell<=H, convexity gives exp(c ell/H)-1 <= (ell/H)(exp(c)-1) <= ell/(10000 H). Thus the sum of tilted masses of primitive atoms of length <=H is at most

    1-S_m^(p) + (1/(10000 H)) E_p[tau ; tau<=H] <=1.

Every C_H word uniquely decomposes into such atoms, and the token dictionary is UD. Applying weighted McMillan on these atoms with their tilted masses (add an unused token to complete the probability vector if necessary) gives F_H(exp(c/H))<=1. Comparing exp(c ell/H)>=1+c ell/H yields g_H<=H/c. No infinite mean or stationarity assumption is used; only the truncated moment of the first-return law.

## 4. Square-root relative stopped-window bound

For any finite binary UD D=S disjoint union L, write delta=1-F_S(1), g=sum_S |w|mu_p(w)/delta. Suppose all L lengths lie in [K-b,K] and each has exact rank theta times its length, for one theta in (0,1). Then uniformly

    F_L(1) <= C delta min(1, (sqrt(g+b+1)+|theta-p| b)/sqrt(K)).    (4)

The constant is absolute at p=2/3. This does not require the short part S to have the same slope. When S does, section 3 gives g<=20000H for its maximum length H, replacing g by O(H) without an inverse-deficit factor.

Proof: use the earlier exact stopped-window inequality with pattern language containing all words of lengths K-b..K and rank theta times length. Set k0=K-b, and let tau be the earliest ending of such a factor. We may assume g+b+1<=K/8; otherwise ordinary McMillan F_L<=delta gives (4) after enlarging C. For integers h>=0, h<=K/4, the event tau<=k0+h implies an eligible interval starts at most h positions after the beginning, ends no later than k0+h, and shares the middle positions h+1,...,k0 with the initial K-block. In the centered score walk with increments 1-p and -p, the qualifying factor's score is (theta-p)ell for ell in [K-b,K]. That target interval has width |theta-p|b. Its difference from the score of the initial K-block is bounded by the maximum absolute partial sum in the first h positions plus twice the maximum absolute partial sum in the next max(b,h) positions after k0. These boundary variables are independent of the shared middle and have total expected magnitude O(sqrt(b+h)) by the L2 maximal inequality. Conditional on the boundaries, the middle contains >=K/2 iid letters, with maximum lattice atom O(K^(-1/2)). Consequently

    Pr(tau-k0<=h) <= C (|theta-p|b+sqrt(b+h)+1)/sqrt(K).

For h>K/4 use the bound 1. Let t=exp(-1/(g+b+1)). The earlier stopped-window inequality gives

    F_L(1) <= t^(-b)(1-F_S(t)) E[t^(tau-k0)].

Here t^(-b)<=e and 1-F_S(t)<=delta(1+g(1-t))<=2delta. The geometric identity for the expectation, and Jensen's inequality for the square-root term, give an upper bound C(|theta-p|b+sqrt(g+b+1))/sqrt(K), absorbing the geometric tail exp(-K/(4(g+b+1))) in the same bound. The factor delta is retained. Finally take the minimum with ordinary McMillan. This strengthens the earlier cube-root Gaussian-error estimate in the exact critical-score setting; it is a relative small-mass bound, not a general Gaussian-stock positivity theorem.

## 5. Joint linear separated-band corollaries

Apply the established author-level band extension theorem in [stopping-window-capacity-agent33.md](stopping-window-capacity-agent33.md), Section 3: a short matching prefix tree of maximum length H extends a long band [K-b,K] with bounded standardized score |(3A-2k)/sqrt(2K)|<=D_0, at no count inflation for the long words, provided

    g+b+1 <= c(D_0) K,
    (H+log((b+2)/delta)+1) log(2/delta) <= c(D_0) K,

and K is sufficiently large. It can retain a free cylinder obtained by extending any specified free depth-H root by a's. All these conditions are on the *source* short subset and an arbitrary actual matching short tree.

For critical slope take D_0=0. Section 3 gives g<=20000H; the earlier common-slope theorem gives delta>=sqrt(3)/(9 sqrt(H)) when H>=1. Thus the two conditions hold whenever b<=c_b K and K>=C_sep (H+1)log(H+2) for absolute sufficiently small c_b and large C_sep. For the second condition use log(2/delta)=O(log(H+2)), log((b+2)/delta)=O(log(K+2)+log(H+2)); the latter product divided by K is uniformly small at K>=C_sep(H+1)log(H+2) by increasing C_sep. Any bounded initial head has a rank-full realization from the earlier theorem, hence an available literal a^H. Induct over bands, extending the protected cylinder by a's to the next required depth; the lemma preserves it. A first large band with empty short head satisfies the same conditions with delta=1,g=0, so no artificial short code is needed. A finite set of initially small bands can be grouped into the bounded head. No count multipliers accumulate: each long band adds at most its source count, and only the bounded initial head may inflate by an absolute factor. The final protected cylinder contains literal a^N for every N>K_last (if the cylinder lies deeper than the previous head, the band lemma ensures it lies shallower than the current band). This proves the claimed joint O(n) class, including the extra marker. The generic prior estimate g<=H/delta would instead give a sufficient gap of order H^(3/2) in the worst common-slope deficit regime.

For noncritical common slopes section 2 supplies delta>=1/24, and section 3 supplies uniform g<=20000H. Under a fixed D_0 the two conditions now follow from b<=c_b(D_0)K and K>=C_sep(D_0)(H+1) for large K. The same induction works uniformly over the varying rational slope. This is still a separated-band theorem; it does not handle arbitrary neighboring occupied lengths.

## Reproducibility and boundaries

[Exact Python](../sims/return_dilation33.py) checks 2912 renewal cutoff cells (exact integer primitive counts, rational centered and p-tilted survival, truncated moments, rational dilation below the stated exponential dilation) and 6086 noncritical gap parameter cells; all pass. [Lean 4.36.0-rc2](../sims/ReturnDilation33.lean) checks seven universal finite declarations: survival sum/moment identity, exact increasing-time moment, lattice numerator, rational gap bound, middle-slope variance inequality, and integer return unit cutoff. Only propext and Quot.sound; no sorryAx. The Stirling, renewal series, concentration and analytic packing arguments are not claimed end-to-end formalized. The separated-band corollary depends explicitly on A33's earlier band theorem, itself author-level. The new uniform gap, size-lattice improvement and mean-gap pressure are mathematical statements, not numerical guesses. Independent review and scoped external priority remain pending. No unrestricted solution or original-count increment.
