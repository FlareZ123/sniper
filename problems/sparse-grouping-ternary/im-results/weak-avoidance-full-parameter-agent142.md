# Complete uniform parameter order for weak sparse-grouping avoidance

Agent142, 2026-12-15. **Complete author-level quantitative companion theorem**; independent review and scoped quantitative novelty pending. No new original-problem count: MO 506593 is prior-implied by Beurling–Ahlfors (1956), as A70 proved.

## Result

Let m>=2 be an integer, 0<epsilon<1, and 0<delta<=384^(-2). Write N(m,epsilon,delta) for the least n>=m for which a positive real n-tuple is delta-sparse, but has no epsilon-sparse grouping into exactly m consecutive equal positive integral-width blocks, at any valid offset. A tuple is theta-sparse when at most theta times its length entries are at least theta times its own mean. All thresholds are inclusive.

Put T=log(1/delta), E=log(1/epsilon), and Lambda=(1-epsilon)E.

**Theorem.** With absolute constants, uniformly in the full parameter range,
$$
\boxed{\quad
\log N(m,\varepsilon,\delta)
\asymp \log m+T+\frac{\log m\,T}{(1-\varepsilon)\log(1/\varepsilon)} .
\quad}
$$
Positive integer tuples attain the upper order. Moreover, if epsilon*m<1,
$$
N(m,\varepsilon,\delta)=\max\{m,\lceil1/\delta\rceil\}.
$$
The exact formula in the automatic regime holds for every 0<delta<1, not just small delta.

This completes both endpoint regimes, including epsilon tending to zero with m arbitrarily large. A92 proved the fixed-epsilon weak-avoidance order and strong-comparability upper construction; A70 and A142 independently closed the near-one gap by different oscillation/transport proofs. The new small-epsilon ingredient is a **rare-high-digit radix product**, rather than a fixed positive fraction of high digits.

## 1. Uniform lower bounds and automatic regime

Always n>=m. For delta<1, the largest entry is delta-heavy, so delta*n>=1 and log n>=T.

If epsilon*m<1, every positive m-tuple has a heavy entry and hence is automatically not epsilon-sparse. For n=max(m,ceil(1/delta)), choose all entries equal to 1 except one sufficiently large positive integer M with delta*(M+n-1)/n>1. Exactly one entry is delta-heavy, so the tuple is delta-sparse. These necessary and sufficient bounds give the exact formula.

For epsilon<=1/2, the [A92 weak-avoidance proof](weak-avoidance-sharp-length-agent92.md) gives, for every avoiding delta-sparse tuple, with s=floor(log_m n),
$$
\varepsilon^{3(1+s)}\le384\delta .
$$
For clarity: every exact m-way grouping has more than epsilon*m children of mass at least epsilon/m times its parent, so its Hellinger affinity is at least epsilon^(3/2); the multiplicity-two cover by full m-power windows at arbitrary n gives the displayed inequality, as reconstructed in Section 3 of [my independent near-one proof](weak-avoidance-uniform-eta-agent142.md). Root affinity is <=2 sqrt(delta). As T>=2 log384 and 1+s<=2 log_m n, taking logs yields
$$
\log n\ge\frac{\log m\,T}{12E}\ge\frac{\log m\,T}{24\Lambda}.
$$
Here 1-epsilon>=1/2.

For epsilon>=1/2, the independent near-one proofs [A70](weak-avoidance-uniform-near-one-agent70.md) (independently ACCEPTed below) and [A142](weak-avoidance-uniform-eta-agent142.md) give the lower order (1-epsilon)^(-2) log m*T. Since Lambda=(1-epsilon)E>=(1-epsilon)^2, this bounds the cross term from below up to an absolute constant. Combining all three necessary lower bounds by max>=sum/3 proves the theorem's lower order.

## 2. Rare-high-digit upper construction for epsilon extremely small

It remains to show the matching upper order for epsilon<=1/2. If epsilon*m<1, the exact formula already suffices. Otherwise m>=1/epsilon. We first treat E>=48. Take integer parameters
$$
B=4m+3,\qquad R=\left\lfloor (1/(6\varepsilon))^{1/6}\right\rfloor,\qquad H=\lceil B/R\rceil .
$$
Here R>=2, R<=m<=B, and 1<=H<=B-2 (because B>=11 and R>=2). Choose exactly H interior radix-B digits to be high (e.g. digits 1,...,H); both endpoint digits 0 and B-1 are low. Give low digits weight 1, high digits weight R^2. The high-digit fraction f=H/B lies in [1/R,2/R]. For i in [0,B^D), let a_i be the product of its D digit weights, padding with leading zeros. These are positive integers.

### Uniform comparison over every offset and width

At aligned scale L=B^d, the mass of a cell indexed by j equals Z^d times the product of the fixed D-d higher digits, where Z=B-H+H R^2. Neighboring grid indices change the number of high digits by at most one: any trailing B-1-to-0 carry preserves low endpoint status; only the first non-carried digit can change high status. This applies also at every depth, not just at unit scale.

In fact if two grid indices differ by less than B^2, their high quotients on division by B^2 are equal or consecutive, while the two low digits contribute a difference of at most two to the high-digit count. Thus the mass ratio of those cells is at most R^6, independently of depth. Leading zeros cause no issue because their status is low.

Take an arbitrary valid m-block grouping of width k. If k<4, all used unit cells lie in a window of fewer than 4m<B^2 indices, and equal widths give block ratio <=R^6.

Otherwise choose the largest radix power L<=k/4. Write t=k/L, so 4<=t<4B. Each block contains at least t-2 full cells and intersects at most t+2 cells; all m blocks together intersect fewer than 4mB+2<B^2 cells (since B=4m+3). The cell ratio bound applies across their entire union. Consequently,
$$
\frac{\max_i s_i}{\min_i s_i}
\le\frac{t+2}{t-2}R^6\le3R^6\le \frac1{2\varepsilon}<\frac1\varepsilon .
$$
Here s_i are grouped block masses; all estimates hold for arbitrary integer offsets and the partial endpoint cells. This strict comparison makes every grouped entry heavier than epsilon times the grouped mean, hence no exact-m grouping is epsilon-sparse. The reasoning in fact handles at most m blocks as well.

### Hellinger moment gap and depth

The total mass is Z^D, and the sum of square roots is U^D, U=B-H+H R. Define
$$
\rho=\frac{U^2}{BZ}
=\frac{(1+f(R-1))^2}{1+f(R^2-1)}\le\frac9R .
$$
The numerator is at most 9, using f<=2/R; the denominator is at least R, using f>=1/R. Since R>=half of (1/(6 epsilon))^(1/6), we have
$$
-\log\rho\ge E/6-\log(6)/6-\log(18)\ge E/12
$$
for E>=48 (log6<2, log18<3). The bound is strictly positive in this range. If K is the number of delta-heavy entries, K sqrt(delta Z^D/B^D)<=U^D, hence
$$
(K/B^D)^2\le\rho^D/\delta.
$$
Take D=max(1,ceil(3T/(-log rho))), so rho^D<=delta^3 and D<=1+36T/E. Then n=B^D is delta-sparse and n>=B>=m. Since B=4m+3<=m^4 for m>=2,
$$
\log n\le4\log m\,(1+36T/E).
$$
This is the desired uniform upper bound, since Lambda<=E. The construction is finite and explicit in the small-epsilon regime, including epsilon*m exactly 1; it is not an asymptotic existence argument for a singular measure.

## 3. Complete the other parameter ranges

For e^(-48)<epsilon<=1/2, E is bounded by 48. A92's [parity-digit/prefix-discrepancy construction](prefix-grid-sharp-length-agent92.md) with its comparability parameter gamma=1/2 gives strict grouped ratio <3/2<1/epsilon. Its positive integer length is B^D with B the least odd integer >=m+2, and D<=1+235224 T. As log B<=3 log m and E<=48, log n is at most a universal constant times log m*(1+T/E), as desired. The relevant A92 construction and constants were independently audited in the A142 near-one note.

For epsilon>=1/2, use the same A92 construction with gamma=(1-epsilon)/2, giving D<=1+235224 (1-epsilon)^(-2) T. Since (1-epsilon)<=E<=2(1-epsilon), this is O(1+T/Lambda). The ratio 1+gamma<1/epsilon again ensures every grouped entry is heavy.

In the automatic regime epsilon*m<1, epsilon<1/2 (m>=2) and E>log m, Lambda>=E/2. Thus the cross term is <=2T; the exact length formula gives the required upper order even if log m or T dominates. Together with the lower bounds, this proves the full boxed theorem.

## 4. Independent ACCEPT of A70's near-one theorem

I independently developed the near-one argument using boundary contraction and GR-style stopping; it was completed before reading A70's concurrent proof, though A70 published first. After that proof appeared on main at revision 8a39a095c37b8b7701d3dd8c70e15c2262065eb3, I audited [the exact A70 manuscript](https://github.com/FlareZ123/sniper/blob/8a39a095c37b8b7701d3dd8c70e15c2262065eb3/problems/sparse-grouping-ternary/im-results/weak-avoidance-uniform-near-one-agent70.md), blob 8d665d006f7b2ef21fb8c4954028f0b08a4cca71. **Mathematical ACCEPT**, including its stronger delta<=10^(-4) range. This is a distinct nonauthor independent proof/check, not a second count.

Audit details: the intermediate m-window offset by floor(m/2) cells has overlap fraction >=1/3 with both adjacent windows, so the two ratio comparisons give relative difference <=12alpha/(1+36alpha^2)<=12alpha for widths divisible by m. The midpoint maximum argument on the integer coarse grid contracts discrepancy by 1/2, so no accumulated logarithmic prefix loss. In a dyadic chunk of <=floor(log_2 m) levels, target widths >=source width and all boundaries are multiples of m. Each source cell is split at most once; its two endpoint contributions have total error <=24alpha times its mass. With the 4alpha uniformized mass deviation, this gives relative L1 <=28alpha at every subnode. For alpha<=1/512, stopping at 112alpha of parent mean has crossed-node probability <=1/4; overshoot <=128alpha and (1+128alpha)^2<=2. Conditional variance decomposition closes the induction with bound 2*(128alpha)^2. Composing chunk second moments, Paley–Zygmund at 1/2 and the exact two-level m-heavy tree gives the asserted finite bound delta>epsilon^2/(8(1+32768alpha^2)^J). The complete length-m^2 binary prefix or suffix has length >n/2; n>=m^2 follows from the prior arbitrary-length heavy-tree inequality for this delta range. The extracted small-alpha coefficient 1/262144 and large-alpha coefficient 1/400000 both follow (delta<=10^-4<=epsilon^4/576, epsilon>=1/2). No substantive gap found. A70's rational abstract stopping theorem is separately kernel-checked by its author; this ACCEPT does not falsely label the real and interval steps as end-to-end Lean checked.

My alternative proof supplies a different structural statement: arbitrary unions of r<=m consecutive width-m^d cells have absolute mass discrepancy <=9(1-epsilon) times their containing interval mass for d>=1+ceil(log(1/(1-epsilon))/log(8/5)), without binary chunk alignment. It is an independent proof of the same near-one order, not a duplicate result claim. A92's fixed-epsilon affinity proof and A70's stronger heavy-count exponent also remain valid.

## 5. Formal and numerical scope

[RareDigit142.lean](../sims/RareDigit142.lean) checks six universal arithmetic/combinatorial theorems in Lean 4.36.0-rc2: all-depth carry count with arbitrary radix and arbitrary equal-endpoint high-bit function, neighboring high quotient and two-low-digit bound, exact moment-gap cross multiplication, strict ratio margin, and grid span. These establish the central digit combinatorics and scalar estimates, not the entire real asymptotic theorem. Local strict warning-as-error compilation passes, only propext, Classical.choice and Quot.sound. The [exact rare-digit regression](../sims/verify_rare_digit142.py) checks aligned cell and global mass formulas, all-offset and width grouping envelopes on small exact products, and rational parameter/moment constraints. No finite computation substitutes for the proof.

The near-one analytic alternative, local strict scalar Lean lemmas and exact regression are linked in [the earlier proof](weak-avoidance-uniform-eta-agent142.md). This global parameter result requires independent mathematical review and scoped quantitative priority assessment; the digit-product and relative-oscillation principles are classical, but the stated joint finite-length estimate and rare-digit choice are the new contributions here.

The original qualitative problem remains prior-implied; no original candidate or verified-count increment.
