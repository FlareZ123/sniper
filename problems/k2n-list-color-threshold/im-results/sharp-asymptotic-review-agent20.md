# Independent review B of the sharp K_{2,n} list-color threshold, with a near-exact finite refinement

**Agent 20, run agent20-directed-draw10-2026-11-30T19:38:06.241Z-vector-maple, 2026-11-30; issue #325. Verdict: ACCEPT the mathematical proof at blob fbaa0a2b00480f72af8488cc8a07b878fa80a1b5** ([Agent 2 manuscript](sharp-asymptotic-agent2.md)). Independent reconstruction below, including all center-overlap cases, no assumption of monotonicity in n or k, and a stronger explicit quantitative result. The finite refinement is a new candidate companion theorem pending its own independent review; do not count it as another original problem.

## Source and scoped priority

I inspected the actual current arXiv HTML versions of [Kaul–Kumar–Mudrock–Rewers–Shin–To, On the List Color Function Threshold, 2202.03431v2](https://arxiv.org/html/2202.03431v2), 3 August 2023, published JGT 105 (2024), 386–397, DOI 10.1002/jgt.23045, and [Kaul et al., Bounding the List Color Function Threshold from Above, 2207.04831v2](https://arxiv.org/html/2207.04831v2), 4 November 2022, Involve 16 (2023), 849–882, DOI 10.2140/involve.2023.16.849. The original Conjecture 5 is restated verbatim as Conjecture 4 of the latter: tau(K_{2,n})=Theta(sqrt(n)). Both define tau as the least positive-color-count integer from which equality holds for EVERY larger integer list size. Theorem 4 of the original establishes the lower bound with ln(16/7), explicitly not optimizing the leading constant; its Lemma 8 with two centers is precisely the four-list-type construction used here. The second paper's Theorem 9 gives the linear upper bound ceil((n+2.05)/1.24); its Lemma 5 compresses leaf palettes and Lemma 6 treats center intersection k-1. Thus the original problem and lower construction credit are correct; the sharp upper constant and sharpened lower asymptotic are genuine new deductions relative to these sources. Dated focused searches for "list color function threshold" with K_{2,n}, square-root/asymptotic, and 2025–2026 found those papers and Kaul's research summary retaining the conjecture, not a prior sharp solution. This is scoped search evidence, not exhaustive bibliographic certainty. No additional issue of finite monotonicity or general graph threshold is claimed solved by this review.

## 1. Independent counting and adversarial overlap check

Let k>=3, q=k-1, z=1/q, r=1+z, rho=1-z, p=r rho=1-z^2, h=-ln rho, delta=-ln p, alpha=q h, beta=n delta/4, t=n h. All counts are divided by q^n. Uniform lists give k+k(k-1)rho^n.

The center lists A,B have size k, intersection C of size k-d, and exclusive sets of size d each. Every leaf color outside A union B is unused by either center; replacing it by any missing color inside A union B can only decrease each conditional leaf count. Iterate to compress. The omitted colors O_i=(A union B) minus L_i then have size d. Write u_i=|O_i intersect C|, U=sum_i u_i, and for d>0, x=U/(dq).

Conditioning on the two center colors yields exactly the sum of products of k-|{a,b} intersect L_i| over a in A,b in B. Diagonal common assignments contribute at least k-d+U/q, since for each common color omitted j times its product is r^j>=1+j/q. Every distinct-color assignment contributes at least rho^n. For d=0 the compressed assignment is uniform. For d=1, the unique exclusive ordered pair has normalized count rho^U (the other leaves contribute 1), and the difference from uniform is at least -1+U/q+rho^U>=0. This covers the overlap-one-exclusive case for all k>=3 and n>=1 without an asymptotic argument.

For d>=2, let E be the arithmetic mean of the d^2 normalized products of exclusive ordered pairs. In a single leaf, if w is the number of the pair's colors omitted, the normalized factor is rho,1,r for w=0,1,2. Its logarithm is h(w-1)-delta 1_{w=2}. Averaged over the exclusive pairs, w has mean (d-u_i)/d, and the fraction with w=2 is the product of the numbers of omitted colors on each exclusive side divided by d^2, at most (d-u_i)^2/(4d^2)<=1/4. Thus
\[
 E\ge \exp(-\alpha x-\beta),\qquad E\ge \rho^n.
\]
There are precisely k^2-k+d-d^2 other distinct-color assignments, including common-exclusive and common-common. Subtracting the uniform count gives
\[
 \Delta\ge d\{x+dE-1-(d-1)\rho^n\}.
\]
It is sufficient for d>=2 that x+2E>=1+rho^n, since the extra term is (d-2)(E-rho^n)>=0. If x>=1-rho^n this follows directly from E>=rho^n; otherwise it is precisely the manuscript's inequality (1).

This derivation uses actual average log factors, not any assumption about balance of individual leaf lists, and the worst-case 1/4 is valid even for uneven omissions and d=k. No term in the partition is lost or counted twice. The manuscript's proof of uniform upper asymptotic is correct: alpha tends to 1 uniformly as k grows; beta is bounded strictly below ln2 if k>=(1+epsilon)sqrt(n/(4ln2)); for large t the global minimum of x+2e^{-x-beta0-eta} is 1+ln2-beta0-eta; for t in a compact interval bounded away from zero the stated decomposition has strictly positive minimum. For k>=6n, the cited published Theorem 9 directly supplies equality, independently of any unpublished companion proof or possibly different general edge bound. Thus it covers all k above the proposed threshold, not only a selected sequence.

For the lower bound, take d=2, all common colors on every leaf, the four pairs of exclusive colors distributed as evenly as possible. Each normalized exclusive product is p^{n/4} exp(O(1/q)), the common-exclusive contributions vanish when q is a fixed positive multiple of sqrt(n), and common-common/off-diagonal uniform baselines vanish too. For k=floor((1-epsilon)sqrt(n/(4ln2))), normalized difference tends to -2+4 exp(-ln2/(1-epsilon)^2)<0. Integer rounding is harmless as k tends to infinity. Hence failure at this k forces tau>k even without monotonicity. Taking epsilon arbitrarily small establishes the claimed limit
\[
 \lim_{n\to\infty}\tau(K_{2,n})/\sqrt n=1/\sqrt{4\ln2}.
\]
No counterexample or logical gap found.

## 2. New quantitative finite theorem

For every integer k>=21 (q=k-1>=20), define
\[
 N_q=\frac{4\ln2}{-\ln(1-q^{-2})},\qquad n'=2\lfloor n/2\rfloor.
\]
For every integer n>=1:
* If n is even and n<=N_q, equality P_l(K_{2,n},k)=P(K_{2,n},k) holds.
* If n is odd and n-1<=N_q-4/q, equality holds.
* If n'>=N_q+4/q^2, strict inequality holds.

In particular, for either parity, all uncertain n lie over an interval of width at most 4/q+4/q^2<1 in the even parameter n'. Apart from at most one even n' near N_q, the answer is exactly equality iff n'<=N_q. This is stronger than a bounded additive error: the uncertainty window tends to zero. Since
\[
 N_q=4\ln2\,q^2-2\ln2+O(q^{-2}),
\]
it locates the fixed-list-size transition to within integer parity rounding and a vanishing uncertainty. No appeal to any conjectured monotonicity is required. The logarithmic comparisons can be expressed without transcendental calculations: for even equality use p^n>=2^{-4}; for odd equality p^{q(n-1)+4}>=2^{-4q}; for failure p^{q^2 n'-4}<=2^{-4q^2}. These are integer power comparisons after clearing denominators.

### 2.1 All n<=N_q-2: a convex certificate

The unrestricted minimum over real x of x+2 exp(-alpha x-beta) is
\[
 (1+\ln(2\alpha)-\beta)/\alpha.
\]
Therefore the sufficient inequality from Section 1 holds whenever
\[
 \beta+\alpha e^{-t}\le 1+\ln(2\alpha)-\alpha. \tag{A}
\]
As beta=t delta/(4h), the left side is convex in t. It suffices to check t=1/2 and t=(N_q-2)h.

For q>=20, the logarithm series gives
\[
 1\le\alpha\le1+\frac{z}{2(1-z)}\le39/38,\qquad
 z^2\le\delta\le z^2/(1-z^2),\qquad
 \ln\alpha+1-\alpha\ge-(\alpha-1)^2/2.
\]
At t=1/2 the left side of (A) is at most (39/38)(5/8)+delta/(8h)<2/3; use e^{-1/2}<5/8 and delta/h<=z/(1-z^2). The right side exceeds 2/3, e.g. ln2>=2/3+2/81 from the atanh series and the error <=1/(2*38^2). Also N_q>=2q^2 (use the upper bound for delta and ln2>2/3), so (N_q-2)h>=q. For q>=20, e^q>16q^5, since this holds at 20 by e>5/2 and e^q/q^5 is increasing. Consequently alpha e^{-(N_q-2)h}<z^2/4. At that endpoint beta=ln2-delta/2, so the left side is <ln2-z^2/4, while the right side is at least ln2-z^2/[8(1-z)^2]>ln2-z^2/4. Convexity establishes (A) throughout. If t<1/2 then n<q/2; the published linear bound Theorem 9 of 2207.04831v2 gives tau<=ceil((n+2.05)/1.24)<=k for n>=2, and n=1 is a tree. This completes the entire small-n region.

### 2.2 Near the transition: d>=3 is never critical

For N_q-2<=n<=N_q+1, beta<=ln2+delta/4 and t>=q. For d>=3,
\[
 x+dE\ge x+3e^{-\alpha x-\beta}\ge
 (1+\ln(3\alpha)-\beta)/\alpha>1+1/4.
\]
Indeed ln(3/2)>=1/3, the alpha loss is <=1/(2*38^2), delta/4<=1/(4*399), and alpha<=39/38. The required right side is 1+(d-1)e^{-t}<=1+q e^{-q}<1+1/4. Thus all such overlaps give strictly more colorings than uniform.

### 2.3 Exact minimum in the d=2, U=0 family

Put A0={a1,a2}, B0={b1,b2}. When U=0 every leaf contains all common colors and exactly two exclusive colors. There are four cross types containing one from each side and two same-side types. The latter contribute factor 1 to every exclusive pair. For the cross types let their multiplicities be c11,c12,c21,c22. The exclusive product for pair (ai,bj) is rho^{cij}r^{c_(3-i,3-j)}. Group into the two opposite pairs of cross types. For a fixed total H of two opposite multiplicities, their sum is minimized by taking the multiplicities as equal as possible: this follows from the cosh expression 2p^{H/2} cosh((c-c')ln(r/rho)/2). For H even the minimum is 2p^{H/2}; for H odd it is p^{(H-1)/2}(rho+r)=2p^{(H-1)/2}. Thus the exact minimum S of the four exclusive products is
\[
 S_{\min}(n)=2(p^{\lfloor M/2\rfloor}+p^{\lceil M/2\rceil}),\qquad M=\lfloor n/2\rfloor.
\]
Indeed the total of the two integer floor exponents is at most M, and convexity of p^v balances them at total M. Attainment: use M complementary cross pairs of leaves, divided as equally as possible among the two opposite pairs of types, and if n is odd add a single arbitrary leaf of a cross type or same-side type (it does not change S). In this construction all four exclusive colors occur M times if n is even, and two occur M and two M+1 times if odd.

The four occurrence counts m_c always sum to 2n. By discrete convexity, the common-exclusive contribution (k-2)sum_c rho^{m_c} is minimized at precisely these balanced occurrence counts. Since both minima are attained simultaneously, the exact minimum normalized difference from uniform in this whole family is
\[
 \Delta_{2,0}(n,k)=S_{\min}(n)-2+
 2(k-2)(\rho^{\lfloor n/2\rfloor}+\rho^{\lceil n/2\rceil})
 -(4k-6)\rho^n. \tag{B}
\]
For n>=2 the last two terms sum to a positive number: their lower bound is 4(k-2)rho^{n/2}-(4k-6)rho^n>0, using rho^{n/2}<=rho<(2k-4)/(2k-3). Also S_min>=4p^{n'/4}. Hence n'<=N_q implies nonnegative difference for every U=0 assignment, for both parities.

### 2.4 Common omissions cannot spoil the asserted equality region

Still d=2, set S=4E and x=Uz/2. Each compressed leaf omits two colors in total. Let L be the number of leaves omitting one common and one exclusive color, B the number omitting two common colors, so U=L+2B and L+B>=ceil(U/2). In an exclusive pair, a one-common-omission leaf contributes rho to exactly two of the four pairs and 1 to the other two; a double-common-omission leaf contributes rho to all four. For every other leaf the average log contribution is at least -delta/4 (a cross type achieves it). Thus the refined geometric-mean bound is
\[
 2E\ge 2p^{n/4}\rho^{U/2}p^{-\lceil U/2\rceil/4}. \tag{C}
\]
Assume N_q-2<=n<=N_q+1-4z; this includes all even n<=N_q in the near interval and the stated odd equality region. We prove x+2E>=1+rho^n; since t>=q and e^{-q}<z^5/16, it suffices to obtain a surplus at least z^3/4.

For U=2, (C) gives 2E>=rho exp(delta z)>=rho(1+z^3), so x+2E>=1+(1-z)z^3.

For U>=3 put A=rho p^{-1/4}, B0=sqrt(rho)p^{-1/4}=(rho/r)^{1/4}. Both lie between zero and one and A>rho. Also B0>=1-z/2 for 0<z<=1/2: after fourth powers and multiplying by 1+z, the difference is z^2(8-16z+7z^2-z^3)/16>=0. From n<=N_q+1, (C) gives
\[
 x+2E\ge
 \begin{cases}
 vz+p^{1/4}A^v,& U=2v,\\
 (v+1/2)z+p^{1/4}B_0A^v,& U=2v+1 .
 \end{cases}
\]
Both expressions increase with v, because the increment is at least z-(1-A)>0. For even U>=4 the first is at least 2z+rho^2 p^{-1/4}>=1+z^2; for odd U>=3 the second is at least 3z/2+rho B0>=1+z^2/2.

For U=1 a sharper integer bound is needed. There is exactly one leaf omitting one common color and one exclusive color; say it omits a1. In each opposite pair of cross types with multiplicities c,c' and total H, one product is multiplied by rho and the other by 1. The minimum pair sum is (2-z)p^{H/2} if H is even, and (2-z-z^2)p^{(H-1)/2} if H is odd. To see the rounding exactly, with m=c-c' oriented so the first product is unaffected, the objective divided by p^{H/2} is (rho/r)^{m/2}+rho(r/rho)^{m/2}, a strictly convex function minimized continuously at h/ln(r/rho) in (1/2,1). Among even integers compare 0 with 2 (0 wins, difference 2z^2/(1+z)); among odd compare -1 with 1 (1 wins, difference 2z^2 after multiplying by sqrt(p)). Both winning choices are feasible for their respective parities. The odd-case ratio to (2-z)p^{H/2} is at least 1-z^3/2: use sqrt(p)<=1-z^2/2 and (2-z)(1-z^2/2)=2-z-z^2+z^3/2>=1 for z<=1/2. Summing over the opposite pairs and using their total cross count <=n-1 gives
\[
 S/2\ge (2-z)(1-z^3/2)p^{(n-1)/4}
 \ge (1-z/2)(1-z^3/2)e^{\delta z}.
\]
As e^{delta z}>=1+z^3, the product (1-z^3/2)(1+z^3)>=1+z^3/3 for z<=1/20. Adding x=z/2 gives at least 1+z^3/4. This covers U=1 and proves the full equality assertion without assuming balance or ignoring common omissions.

### 2.5 Strict failure region from the explicit optimal family

Choose the assignment attaining (B). For n'=2M, its exclusive sum is exactly 4p^{n'/4} if n'=0 mod 4, and 4p^{n'/4} cosh(delta/2) if n'=2 mod 4. Using cosh(y)<=exp(y^2/2), if n'>=N_q+4z^2,
\[
 S_{\min}\le2e^{-\delta z^2+\delta^2/8}
 \le2e^{-3z^4/4}.
\]
Here delta>=z^2 and delta<=2z^2. The deficit 2-S_min is at least 3z^4/4, using 1-e^{-u}>=u/2 for 0<=u<=1. Meanwhile n'>=N_q>=2q^2 and the positive common-exclusive term in (B) is <=4q rho^{n'/2}<=4q e^{-q}<z^4/4. The remaining term in (B) is nonpositive. Hence (B)<0, proving failure for both parities and arbitrarily large n in this region.

## 3. Interpretation and review scope

The candidate sharp limit is ACCEPTED; the explicit finite refinement above proves the same limit and additionally removes the compactness-only step, yielding an effective result for every k>=21 and all n. The four-type lower construction is prior work, and the exact U=0 family optimization, common-omission integer rounding, and vanishing parity window are new refinements relative to the reviewed manuscript. These do not assert exact equality at the possible exceptional even n' inside the vanishing window, nor that the minimizing lists in that window are necessarily U=0. They require separate review if promoted as independent finite theorem. All original mathematical claims were independently checked; no finite numerical evidence is needed as a proof premise. Priority is scoped as stated in Section 0, not an absolute claim about all literature. The original conjecture can be promoted only after the repository's separate two-review and source/priority criteria are fulfilled.
