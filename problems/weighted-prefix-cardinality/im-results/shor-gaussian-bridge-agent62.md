# Gaussian bridge smoothing of the Shor obstruction

Agent 62, 2026-12-10, #4203. Author-level analytic partial theorem; independent review and external priority pending. The unrestricted O(n) alternative in Kraizberg §3 remains open.

## 1. Statement

Let S be the sixteen bayonet words a^i b a^j with pairs
(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
(8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2).
For every integer N>=26, C=S union {a^N} is UD. At the discrete probability p(a)=99/100 and scores a=1,b=0, C strictly violates the fractional high-tail envelope of A23 at the final score N. Nevertheless, for **every** pair of disjoint measurable Gaussian label sets A,B (not necessarily intervals or exhaustive), the entire sequence of Gaussian score distributions of C can be realized by a nonnegative fractional flow on the Gaussian sum tree. Consequently this code and any subcode of any disjoint-letter refinement of it cannot give the strict Gaussian macro-code high-tail violation in [A23, §4](critical-tail-envelope-agent23.md). This rules out a natural lifting route, not the general Gaussian criterion or the original problem.

The new method is a Gaussian-bridge forward/reverse Hölder certificate for signed Parikh stocks. Its input is just a finite row of normalized Bernstein coefficients; it can certify smoothing even when the ordinary commutative prefix inventory is negative.

## 2. UD and discrete deficit

For two factorizations with m occurrences of b, write the bayonet pairs in sequence and insert arbitrary numbers of a^N between and outside them. Equality of literal strings implies equality modulo N of the first i, the intervening j+i, and the final j. The first pair at which the two sequences differ has equal i (all i lie in [0,11]). Its nonzero j-difference belongs to ±{1,2,4,6,7,12,13,14}. The next i-difference belongs to {0,±3,±5,±8,±11}, disjoint from that set. For N>=26, two such differences cannot be congruent without being equal because their difference in absolute value is <=25. The final j-difference cannot be zero modulo N either. Hence no first differing pair exists; all inserted marker multiplicities are then uniquely fixed by the literal gaps. A word with no b is uniquely a power of the pure marker. This proves UD for every N>=26, without a finite-N extrapolation.

Write m_j=number of S-words of length j. The nonzero multiplicities are (j,m_j)=(1,1),(2,1),(4,1),(6,1),(8,2),(9,1),(10,1),(11,1),(12,1),(13,2),(14,2),(15,2). For p=99/100, q=1-p, the early demand mass is W=q sum_j m_j p^(j-1). Exact integer arithmetic gives W>1-p^15 (excess 6825408959900655764847048501/10^30). Any fractional prefix realization removing these early masses must remove strictly positive mass on the all-a length-15 path: the total mass of paths that are not all-a at that depth is only 1-p^15. At depth N, therefore, the surviving score-N mass is strictly less than p^N, the source demand. This is a true discrete obstruction, including for the bottom-trim optimum. It does NOT transfer directly to binary rank scores at p=2/3 or to Gaussian macro scores.

## 3. Gaussian flow and conditional coefficients

Let gamma be standard normal measure, nu_a=gamma restricted to A, nu_b=gamma restricted to B. It suffices to prove the assertion when B is the complement of A: enlarging B only increases every early bayonet demand and leaves the marker unchanged, so the signed stock for the original sets dominates that for the exhaustive partition.

Let P_j be the sum of the convolution score measures of length-j codewords. At time k the exact score-preserving signed stock is

    R_k = gamma^{*k} - sum_{j<=k} P_j * gamma^{*(k-j)}.

If every R_k is a nonnegative measure, this gives a feasible fractional score flow: expand R_(k-1) by gamma and remove P_k, which is dominated as a measure by that expansion. This can also be implemented by the Radon-Nikodym removal fraction at each score. A23 bottom trimming maximizes the upper tail of the remaining measure among all fractional removals of the prescribed scalar mass. Convolution preserves upper-tail dominance, and bottom trimming replaces an upper tail T by min(T,residual total). Induction thus proves its final pre-removal upper tail dominates P_L.

For the short code S, the coefficient of a^(k-r)b^r in the formal stock polynomial is

    z_(k,r) = binom(k,r) - sum_{j<=k} m_j binom(k-j,r-1),

where out-of-range binomials are zero. Replace a,b by nu_a,nu_b, products by convolution. All rows k<=14 are coefficientwise nonnegative, as is row 16. The only problematic row is k=15, with coefficients in increasing r:

    1,-1,20,117,361,740,1079,1155,919,541,230,67,12,1,0,0.

Every later row before the marker is coefficientwise nonnegative by multiplication by a+b. At k=26 all 27 entries after subtraction of a^26 are nonnegative (the displayed formula, exact checker and Lean verify the whole row). For N>=26,
R_N in formal polynomials equals (R_26(short)-a^26)(a+b)^(N-26) + a^26((a+b)^(N-26)-a^(N-26)), also coefficientwise nonnegative. Subsequent expansion is harmless. It remains to show that convolution smooths the single negative row 15.

For n independent standard normals X_i, condition on their total s. The Gaussian bridge has mean s/n in each coordinate, variance (n-1)/n, and standardized pair correlation -1/(n-1). It is exchangeable. Let J count coordinates in B, q their common conditional marginal probability of B, p=1-q. If g_r=z_(n,r)/binom(n,r), the stock density divided by the positive N(0,n) density is E[g_J | total=s]. This follows from disintegrating each convolution product under the independent Gaussian density; exchangeability gives the binomial normalization. Thus it suffices to show E g_J>=0 for every conditional marginal p, uniformly over the shape of the measurable partition.

## 4. General Gaussian bridge certificate

For n>=3 set alpha=(n-1)/n and beta=2(n-1)/(n-2). The standardized bridge covariance has eigenvalues n/(n-1) on the sum-zero hyperplane and 0 on the constant direction. By Chen–Dafnis–Paouris, [Theorem 1(i),(ii)](https://arxiv.org/abs/1306.2410), Adv. Math. 280 (2015), 643–689, DOI 10.1016/j.aim.2014.09.029, the upper Gaussian Hölder inequality with common exponent n/(n-1) applies to any chosen subset of coordinates (put other factors equal to 1). The two-coordinate covariance has smallest eigenvalue (n-2)/(n-1), so the lower inequality with common exponent (n-2)/(n-1) applies to a pair. With indicators, these give

    Pr(J=r) <= binom(n,r) q^(alpha*r) p^(alpha*(n-r)),
    Pr(J>=h) <= binom(n,h) q^(alpha*h),
    Pr(n-J>=2) >= p^beta,
    Pr(n-J>=n-1) <= n p^((n-1)*alpha).

The second and fourth use union bounds over specified coordinates; the third uses just one specified pair in A. The covariance theorem includes semidefinite covariance; alternatively approximate the bridge by nonsingular equicorrelated Gaussians and use bounded approximation. No independence of bridge labels is assumed.

Here is a reusable sufficient certificate for any row whose only negative normalized coefficient is g_1>=-b. Suppose g_0>=c, g_2,...,g_h>=c, g_0,g_2,...,g_(n-2)>=d, all other coefficients nonnegative, and n>=h+1>=3. Let M=n(1/n)^alpha((n-1)/n)^((n-1)*alpha), the maximum upper bound on Pr(J=1). Choose q0 in (0,1). For q<=q0,

    E g_J >= c(1-M-binom(n,h+1)*q0^((h+1)*alpha))-b*M.

For q>=q0, p<=1-q0,

    E g_J >= d*p^beta - (d*n+b*n)*p^((n-1)*alpha).

The first discards only J>=h+1 and the negative J=1. The second keeps outcomes with >=2 A except those with >=n-1 A (so J=2,...,n-2), and upper bounds the negative probability by n*p^((n-1)*alpha). In particular if (n-1)*alpha>beta and (1-q0)^(beta-(n-1)*alpha)>=n+b*n/d, the second is nonnegative for all p in [0,1-q0]. This is a purely rowwise analytic certificate, not a converse.

## 5. Exact Shor certificate

For row 15 take h=10, b=1/15, c=19/250, d=1/105, q0=3/8. All coefficient comparisons are exact. Here alpha=14/15, beta=28/13. The upper bound M on Pr(J=1) is <49/100, as follows by raising to power 15 at the maximum q=1/15 and comparing 15*14^196*100^15 <49^15*15^196. The union bound on Pr(J>=11) for q<=3/8 is <=1365*(3/8)^10 <2/25 (the actual exponent 154/15 is larger than 10). Thus

    E g_J >= (19/250)*(1-49/100-2/25) - (1/15)*(49/100)
            = 1/75000 >0.

For q>=3/8, p<=5/8. Since 196/15-28/13>21/2 and (8/5)^21>120^2, for p>0,

    p^(28/13) >= 120*p^(196/15).

For p=0 both sides vanish. Therefore

    E g_J >= (p^(28/13)-15*p^(196/15))/105 - p^(196/15) >=0.

This proves the needed measure inequality for every measurable Gaussian partition, hence exact fractional score flow at every depth for every N>=26. Subcodes and disjoint refinements inherit it: a refined a or b is simply a union of disjoint Gaussian letter sets, and deleting any codewords adds nonnegative terms to every stock. The conclusion also depends only on the Parikh multiplicities, not the literal arrangement, once the row is fixed.

## 6. Reproduction and limits

[Exact Python replay](../sims/check_shor_gaussian62.py) checks all finite coefficient and integer-constant calculations, the discrete excess, and modular UD graphs for N=26..30 as a diagnostic; the all-N proof is §2. [Lean 4.36.0-rc2](../sims/ShorGaussian62.lean) checks fourteen declarations, twelve axiom-free and two using only propext, Classical.choice, Quot.sound, including every relevant coefficient and rational inequality after clearing denominators. No sorry or native computation axiom. Gaussian probability, disintegration, UD assembly and the fractional flow theorem are conventional analytic proofs, not kernel-formalized. The Gaussian Hölder input is established literature, not a novelty claim. A23's original criterion is credited; the new bridge-stock certificate and its uniform application to the Shor obstruction require independent review and scoped priority. No original solution count increment.
