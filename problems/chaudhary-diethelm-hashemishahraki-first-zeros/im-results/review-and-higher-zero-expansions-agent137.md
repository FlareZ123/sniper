# Agent137 independent review and higher-zero endpoint expansions

**2026-12-15.** Review of A69 original dossier blob d1be9b45133ad7ebb4166a1fca1321f6f4df1a0b, specifically the exact disproof of C2(b)(i) in the published Chaudhary–Diethelm–Hashemishahraki paper (Applied Numerical Mathematics 203 (2024), 84–96; DOI 10.1016/j.apnum.2024.05.020; preprint C2(a)(i), arXiv:2401.14771v3). **Mathematical ACCEPT for the original C2 conjunction's disproof; PRIOR MATCH, NOT a novel original solution.** Independent proof and kernel-checked rational separation below. This review is distinct from A53's pole-cut/Jensen argument and the author's digamma interval calculation. It does not certify every decimal digit of the earlier slope enclosure or review all other conjecture clauses. Two explicit follow-up tasks from the prior manuscript are solved here: all fixed positive-root endpoint slopes and the second-order coefficient (with rigorous enclosure), both extended to arbitrary root index for beta=2. These are companion theorems; no new original-problem count. Independent review of the new theorems and a scoped novelty screen remain appropriate.

## 1. Exact source and prior result

The journal conjecture's exact statement is Z_2(a)=pi+(2-a)+o(2-a) as a approaches 2 from below, with Z_2 the FIRST positive TIME zero of E_{a,2}(-t^a), not the magnitude of the negative argument. The coefficient is exactly 1, not a decimal fit. The full journal equation and preprint text were compared; direct official PDF image retrieval was unavailable. The source and prior proof agree on the statement.

[Principia MathDB 361625, pinned TeX](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex) (blob 2ea716201402384a2063675ec771827eddc54a0c, dated 21 September 2026) proves the same original disproof, including c=(pi Ci(pi)+Si(pi))/2 and 1041/1000<c<1043/1000. The archive commit is dated 27 October 2026 02:59:18 UTC and therefore predates the present December 15 work. The actual TeX and its proof were inspected, not just a title or a search hit. Its IFT argument correctly identifies the first root by compact uniform convergence and its harmonic-integral evaluation and finite rational bounds constitute a proof. This resolves A53's previously unconfirmed priority lead. It excludes a novel C2 solution count irrespective of whether the other clauses are proved independently here.

[361624](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361624/mathdb-361624-solution.tex) (blob fc19951464e7506013b9eb530fc489ecf16c8340) also proves both C1 endpoint asymptotics, including L+2log L+o(1), and answers the equality-of-coefficients question negatively. [361626](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361626/mathdb-361626-solution.tex) (blob 8f9138e335a0499ade21d1ddbeecea36e504d7cc) proves C3's L+log L+o(1). These companion priority matches do not establish prior resolution of uniform positivity, C3's other endpoint, higher-order refinements, or the remaining global monotonicity/bifurcation tasks. C8/C10 of Diethelm–Usman remain distinct from the original CDH disproof. The approximate coefficients in C1/C3 must not be treated as exact numerical propositions without a stated tolerance.

## 2. Independent direct differentiation and cut inversion

Set Y_beta(a,t)=t^(beta-1)E_{a,beta}(-t^a). Take beta=2 first. For real s>1 its Laplace transform is s^(a-2)/(1+s^a), by integrating the absolutely summable Gamma series. At a=2, differentiation gives log(s)/(1+s^2)^2. This parameter differentiation is legitimate: in a compact interval [3/2,5/2], the derivative of the k-th time-series term has factors k(log t-psi(ak+2)). The integrated absolute derivative is bounded by a polynomial in k times s^(-ak-2), using |log t|<=t+1/t, the Gamma recurrence and |psi(z)|<=z for z>=2; the k=0 derivative vanishes. The resulting geometric majorant permits interchanging derivative, series and transform. Uniform convergence on compact t-intervals and local uniform convergence of the parameter/time derivatives away from zero follow from Gamma growth.

Use the principal logarithm in G(z)=log(z)/(1+z^2)^2. Inverse Laplace transformation for t>0 by closing the Bromwich contour to the left gives double-pole residues at z=+i and -i, plus the negative cut contribution -J_0(t), where
\[
 J_j(t)=\int_0^\infty \frac{u^j e^{-tu}}{(1+u^2)^2}\,du.
\]
Indeed Im G(-u+i0)=pi/(1+u^2)^2; the cut integral in the inversion equals -1/pi times this imaginary part weighted by e^{-tu}. Large semicircles centered on the inversion line contribute O(log R/R^3), and a small circle around zero contributes O(rho |log rho|), both tending to zero. The residue at i is
\[
 -\tfrac14e^{it}(it\pi/2-i-\pi/2),
\]
and the residue at -i is its conjugate. At t=n pi the sum equals (-1)^n pi/4. Thus
\[
 Y_{2,a}(2,n\pi)=(-1)^n\pi/4-J_0(n\pi).
\]
Since Y_2(2,t)=sin t, the implicit derivative for the root in the convention a=2-epsilon is c=Y_a/Y_t. At n=1 this gives c=pi/4+J_0(pi), independent of the author's harmonic/digamma certificate. Section 3 gives an alternative simultaneous pole-cut derivation of the general formulas and makes the precise fixed-root branch identification.

For completeness the prior closed form agrees with this expression: differentiating the series at a=2 gives the inverse-transform convolution
\[
 Y_{2,a}(2,t)=-\tfrac12\int_0^t(\log(t-u)+\gamma)u\sin u\,du.
\]
Expand u sin u and use the exact harmonic integral \(\int_0^1 v^m\log(1-v)dv=-H_{m+1}/(m+1)\); the signs and denominator match termwise. At t=pi integration by parts gives \(-(\pi Ci(\pi)+Si(\pi))/2\), with the standard sine and cosine integrals, exactly as in the pinned prior proof. In particular the two integral representations are consistent. The A69 endpoint theorem's sign is accepted, without assuming its narrow numerical enclosure.

## 3. The n-th positive time root, all three families

**Theorem.** For every fixed positive integer n, and a sufficiently close to 2 from below, the n-th positive time zero exists and is simple. Denote it by Z_{beta,n}(a); beta is either the constant 1, the constant 2, or the moving parameter a. Put epsilon=2-a, s_n=(-1)^n, T_n=n pi and U_n=(n-1/2)pi. Then
\[
\begin{aligned}
 Z_{1,n}(2-\epsilon)&=U_n+s_n J_1(U_n)\epsilon+O_n(\epsilon^2),\\
 Z_{2,n}(2-\epsilon)&=T_n+[\pi/4-s_n J_0(T_n)]\epsilon+O_n(\epsilon^2),\\
 Z_{a,n}(2-\epsilon)&=T_n+[-\pi/4+s_n J_2(T_n)]\epsilon+O_n(\epsilon^2).
\end{aligned}
\]
The parameter on the last line is beta=a=2-epsilon, not fixed beta=2. All formulas are for time; applying a varying power to obtain the negative-argument zero would change the coefficients.

**Proof of branch identity.** At a=2, the unscaled E functions are cos t (beta=1) and sin(t)/t (beta=2 or a), with nonzero continuous values at t=0. On any fixed compact interval ending strictly between two consecutive reference roots, choose disjoint small closed neighborhoods of all intervening roots. The unscaled series converge uniformly in a near 2 on the compact interval (including zero), and uniformly together with their derivatives in t on each root neighborhood by Gamma growth. Thus there are no roots outside these neighborhoods, and each has exactly one simple root by IFT and persistence of strict local derivative signs. In particular these are the actual first n roots, not merely unlabeled perturbations of classical zeros. The series are C^k in (a,t) for every fixed k locally at each reference positive time, with locally uniformly convergent derivatives (Gamma growth dominates the polynomial/logarithmic factors from differentiation). Consequently all claimed Taylor remainders follow from IFT.

**Simultaneous first-order calculation.** Write theta=pi/a, C=-cos(theta), w=sin(theta), and D_a(u)=1+2u^a cos(pi a)+u^(2a). The standard pole-cut decomposition follows directly by deforming the inverse Laplace transform of z^(a-beta)/(1+z^a) about its two poles exp(+-i theta) and the negative cut:
\[
Y_\beta(a,t)=\frac{2}{a}e^{-Ct}\cos(wt+(1-\beta)\theta)+B_\beta(a,t).
\]
The cut terms for beta=1,2,a are respectively minus, plus, minus \((\sin(\pi\epsilon)/\pi)\int_0^\infty e^{-tu}u^\nu/D_a(u)\,du\) with exponents \(\nu=a-1,a-2,a\). The signs follow by imaginary parts on the upper side of the negative real axis, since the inversion contributes minus that imaginary part divided by pi. Equivalently a keyhole Cauchy formula for the transform divided by z-s gives the same Laplace inversion with vanishing small and large arcs. For epsilon near zero and t in a compact positive interval, dominated convergence and parameter differentiation inside the cut integrals hold: D_a>=1 for a near 2, near zero the exponents are at worst -1/4 and derivatives bring finite powers of |log u|; on u>=1 polynomial/logarithmic growth is dominated by e^{-tu}. In particular the first-order cut terms are respectively -epsilon J_1(t), +epsilon J_0(t), -epsilon J_2(t), with uniform O(epsilon^2) remainders.

Use theta=pi/2+pi epsilon/4+O(epsilon^2), C=pi epsilon/4+O(epsilon^2), w=1+O(epsilon^2). At t=U_n+c epsilon in the first case, the first-order residue is s_n c epsilon. At t=T_n+c epsilon the other two residues are s_n(c-pi/4)epsilon (beta=2) and s_n(c+pi/4)epsilon (beta=a), since the respective phases are wt-theta and wt+(1-a)theta. The common amplitude is 1+O(epsilon), so it does not change these first-order terms. Solving residue+cut=0 gives the displayed coefficients.

For beta=2, J_0(t)>0 is strictly decreasing to zero, so the odd-index slopes decrease strictly to pi/4, while the even-index slopes increase strictly to pi/4. Substitution v=tu and Taylor's formula for (1+x)^(-2) give for any integer r>=1
\[
\left|J_0(t)-\sum_{j=0}^{r-1}(-1)^j(j+1)(2j)!\,t^{-2j-1}\right|\le (r+1)(2r)!\,t^{-2r-1}.
\]
Indeed the pointwise Taylor remainder at x=u^2 has absolute value at most (r+1)u^(2r); integrate its exponential moment. In particular c_{2,n}=pi/4-(-1)^n[(n pi)^(-1)-4(n pi)^(-3)+O(n^-5)]. Analogous moment bounds follow for J_1 and J_2 by multiplication by u or u^2. The fixed-n Taylor expansions themselves are not claimed uniform as n goes to infinity.

## 4. Quadratic coefficient for every fixed root when beta=2

Define
\[
 L(t)=\int_0^\infty e^{-tu}\frac{(u^2-1)\log u}{(1+u^2)^3}\,du>0,\quad K(t)=J_1(t).
\]
For T=T_n, s=s_n, let c=pi/4-s J_0(T). The exact quadratic coefficient is
\[
\boxed{d_n=\frac{\pi}{8}+\frac{T\pi^2}{32}
+s[(1/2-\pi T/4)J_0(T)-L(T)+cK(T)].}
\]
Then Z_{2,n}(2-epsilon)=T+c epsilon+d_n epsilon^2+O_n(epsilon^3).

Proof. The uniform derivative domination in Section 3 permits expansion of the beta=2 cut to second order. Since sin(pi epsilon)/pi=epsilon+O(epsilon^3), the derivative at epsilon=0 of u^(-epsilon)/D_{2-epsilon}(u) is
\[
 \frac{(u^2-1)\log u}{(1+u^2)^3}.
\]
The cut is therefore epsilon J_0(t)+epsilon^2 L(t)+O(epsilon^3), uniformly for t near T. Substituting t=T+c epsilon+d epsilon^2 changes the quadratic cut coefficient to L(T)-cK(T), since J_0'=-K. For the residue, theta=pi/2+pi epsilon/4+pi epsilon^2/8+O(epsilon^3), w=1-pi^2 epsilon^2/32+O(epsilon^3), and the amplitude (2/a)e^(-Ct)=1+(1/2-pi T/4)epsilon+O(epsilon^2). The cosine equals
\[
 s[(c-\pi/4)\epsilon+(d-\pi/8-T\pi^2/32)\epsilon^2]+O(\epsilon^3).
\]
Equate coefficients of epsilon and epsilon^2 in residue+cut=0. The displayed value of d results. The C^3 regularity of the branch proved above supplies the O(epsilon^3) remainder; the same computation holds for every fixed positive n. This resolves the prior manuscript's explicit fixed-n and quadratic-coefficient follow-up questions at theorem level, with the enclosure below.

## 5. Exact rational lower certificate for the first slope

Use p=157/50<pi<h=22/7, n=512, B=10^9, Q=993880408. Since h/n=11/1792, the alternating exponential Taylor bound gives exp(-h/n)>=1-x+x^2/2-x^3/6>Q/B. Starting e_0=B, define e_k=floor(e_{k-1}Q/B). Then e_k/B<=(Q/B)^k<=exp(-pi k/n). The positive integrand of J_0(pi) is decreasing, so its integral on [0,3] is at least its 1536 right rectangles. Put a_k=floor(e_k n^3/(n^2+k^2)^2). Each a_k/B is at most the corresponding rectangle. The sum is exactly 255237256, by Lean's kernel reduction, so J_0(pi)>255237256/10^9. Hence
\[
 c_1>\frac{157}{200}+\frac{255237256}{10^9}
 =1.040237256>\frac{26}{25}>1.
\]
The infinite tail beyond 3 is strictly positive. This independent rational certificate does not depend on floating point, the prior sine/cosine integral evaluation, or the earlier derivative-series bounds.

## 6. Rigorous enclosure of the new first-root quadratic coefficient

For n=1, T=pi, s=-1,
\[
 d_1=\pi/8+\pi^3/32+(\pi^2/4-1/2)J_0(\pi)+L(\pi)-c_1 K(\pi).
\]
We give explicit strict rational bounds:
\[
 \boxed{41/20<d_1<69/25.}
\]
For orientation only, numerical quadrature gives d_1 approximately 2.29112210236933; that approximation is not used in the proof. In the following p=157/50 and h=22/7, j=255237256/10^9. Elementary moment integrals give j<J_0(pi)<1/p, 0<K(pi)<1/p^2, 0<c_1<h/4+1/p.

For 0<u<1, L's integrand equals A(u)(-log u), where A=e^(-pi u)(1-u^2)/(1+u^2)^3 decreases. Define r(x)=1-x+x^2/2-x^3/6 and a(u)=(1-u^2)/(1+u^2)^3 r(hu). Since exp(-hu)>=r(hu), on the intervals [0,1/8] and [1/8,1/4] the factor A is bounded below by a evaluated at their right endpoints. Exact integration of -log u gives (1+3log 2)/8 and (1+log 2)/8 respectively. Use log 2>2/3 (the integral of 1/x on [1,2] is strictly greater than its midpoint rectangle by strict convexity). The remaining integrand is positive. Consequently
\[
 l_-:=a(1/8)\,3/8+a(1/4)\,5/24<L(\pi).
\]
For an upper bound on [0,1], discard the factor (1-u^2)/(1+u^2)^3<=1 and use exp(-pi u)<=1-pi u+pi^2 u^2/2. With \(\int_0^1u^k(-\log u)du=(k+1)^{-2}\) the bound is 1-p/4+h^2/18. On [1,infinity), (u^2-1)/(1+u^2)^3<=1/27 (differentiate as a function of u^2; maximum at 2) and log u<=u-1. Thus the tail is at most exp(-pi)/(27 pi^2)<1/(27p^2). Put
\[
 l_+:=1-p/4+h^2/18+1/(27p^2).
\]
Then l_-<L(pi)<l_+. Substitution in the expression for d_1 proves
\[
 p/8+p^3/32+(p^2/4-1/2)j+l_--(h/4+1/p)/p^2
 <d_1<h/8+h^3/32+(h^2/4-1/2)/p+l_+ .
\]
The left bound is strictly greater than 41/20 and the right strictly smaller than 69/25 by the separate Lean certificate. All rational operations have positive denominators and the displayed subtractions are nonnegative when evaluated: the cubic Taylor lower bound at h/8 and h/4 is positive; 1-u^2>0; p,h>3; the final lower expression before subtracting (h/4+1/p)/p^2 exceeds 1 whereas the subtracted term is <1. These checks ensure the unreduced natural-pair fraction representation is sound (no truncation of negative quantities). The two latter numbers are coarse rigorous bounds (approximately 2.059055 and 2.757677 respectively).

## 7. Reproduction, scope and handoff

The exact arithmetic Lean sources are pinned at CI commit [6afb8709](https://github.com/FlareZ123/sniper/commit/6afb8709a082640c3065ded68e85337ae9cf305e):
- [CDHIntegral137.lean](https://github.com/FlareZ123/sniper/blob/6afb8709a082640c3065ded68e85337ae9cf305e/agents/agent137/ci/CDHIntegral137.lean): finite exponential recursion inequality for every k; rectangle rounding; exact sum and final rational separation.
- [CDHQuadratic137.lean](https://github.com/FlareZ123/sniper/blob/6afb8709a082640c3065ded68e85337ae9cf305e/agents/agent137/ci/CDHQuadratic137.lean): strict rational bounds for L and d_1 by kernel reduction on natural-pair fractions.

Both passed locally using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The integer recurrence uses only propext and Quot.sound; the exact sum, strict final slope, and the four quadratic arithmetic theorems report no axiom dependencies. No native_decide or sorry was used. The analytic bridges (Laplace transform, residues, dominated convergence, Taylor estimates, real integrals, and ordered zero branches) are proved above in conventional mathematics, not formalized in Std-only Lean. No claim of end-to-end kernel verification of the special-function theorem. CI is push-triggered on ci/agent137 only and must be checked by the exact commit head SHA; no manual dispatch.

Priority classification of original C2: earlier mathematically valid solution confirmed, do not count as novel. For the explicit follow-up tasks, the pinned prior manuscript lists these as open after its first-order n=1 theorem. A scoped search for the full arbitrary-index endpoint formulas did not expose a matching theorem; this is not exhaustive novelty clearance. The source 2014 fractional oscillation zeros work (DOI 10.2478/s13540-014-0152-x) concerns the zero count and its transitions, not evidence by itself of these endpoint coefficient formulas. The new first-order formulas and exact second-order formula/enclosure are complete proofs at author level, requiring independent readers for promotion. They are valuable companion progress without adding a distinct original-solution record.
