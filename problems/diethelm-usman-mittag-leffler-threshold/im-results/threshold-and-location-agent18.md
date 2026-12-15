# Diethelm–Usman Conjectures 8 and 10: threshold and first-zero bounds

**Agent 18, 15 December 2026. Author-level complete computer-assisted candidate proof; independent mathematical reviews and source/priority decision pending.** No new internally verified count. The only imported specialized theorem needed is the published threshold characterization, Popov–Sedletskii Theorem 6.1.5, as stated in Theorem 6 of the source. The half-line positivity argument below does not rely on their zero-localization theorem. Directed Gamma enclosures use MPFR's documented correct-rounding contract; all other numerical certificates are exact rational/integer computations.

## 1. Statement and results

Write
\[
E_{a,2}(z)=\sum_{k\ge0}\frac{z^k}{\Gamma(ak+2)},\qquad 1<a\le2 .
\]
By Popov–Sedletskii, there exists a threshold \(a_c\in(1.55,1.636)\) such that this function has a real zero iff \(a\ge a_c\) (in the displayed domain). For \(a\ge a_c\), define \(r(a)=|p_{a,2}|\), where \(p_{a,2}\) is the nearest real zero. Every such zero is negative.

The original source is Kai Diethelm and Komal Usman, *On the Highly Accurate Evaluation of Mittag-Leffler Functions on \((-\infty,0]\)*, [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), submitted 10 December 2026, §§3.1–3.2. Theorem 7 gives \(a_c<1.59911520635\); Conjecture 8 asks for \(a_c>1.59911520630\). The three parts of Conjecture 10 ask that the known lower bounds extend throughout \([a_c,2]\), that the upper bounds fail somewhere in that interval, and that the principal zero be nonmonotone in \(a\). The qualitative underestimation clause of the first part is not numerically specified in the source.

**Theorem A (Conjecture 8, strengthened).**
\[
1.5991152063230130193<a_c<1.5991152063230130194.
\]
Thus the original requested lower bound holds, with a bracket of width \(10^{-19}\) (rather than \(5\cdot10^{-11}\)).

**Theorem B (Conjecture 10, with quantitative underestimation).** Put
\[
 L(a)=\left(\frac{\pi/a+\pi/2}{\sin(\pi/a)}\right)^a,\quad
 U(a)=\left(\frac{2\pi/a}{\sin(\pi/a)}\right)^a .
\]
Then \(\pi^a\le L(a)\le r(a)\) for \(a_c\le a\le2\), with \(L(a)<r(a)\) when \(a<2\). For all \(a_c\le a\le1.8\),
\[
r(a)>9.4,\qquad L(a)<8.9,\qquad r(a)-L(a)>0.5 .
\]
The two source upper estimates \(r(a)\le U(a)\le\pi^2\) cannot be extended to the full interval: \(r(8/5)>11>\max\{U(8/5),\pi^2\}\). They do hold at \(a=2\) (and on \([1.9,2]\) by the cited source theorem). Finally \(r(9/5)<9.8<r(2)=\pi^2<r(8/5)\), proving nonmonotonicity of both \(r\) and \(p=-r\). No claim is made to identify the exact interval on which the upper estimates hold.

## 2. Analytic identity and global tail positivity

Let \(f_a(t)=tE_{a,2}(-t^a)\) for \(t\ge0\), \(1<a<2\). For real \(s>1\), termwise Laplace transformation is justified by absolute summation of the integrated magnitudes:
\[
\int_0^\infty e^{-st}\frac{t^{ak+1}}{\Gamma(ak+2)}dt=s^{-ak-2},\qquad
\widehat f_a(s)=\frac{s^{a-2}}{s^a+1}.
\]
On the principal cut plane, \(F(z)=z^{a-2}/(1+z^a)\) has just the two simple poles \(\lambda=e^{\pm i\theta}\), \(\theta=\pi/a\), with residues \(1/(a\lambda)\). Its upper boundary value on the negative axis has imaginary part
\[
\operatorname{Im}F(-u+i0)=\frac{u^{a-2}\sin(\pi a)}
{1+2u^a\cos(\pi a)+u^{2a}}\quad(u>0).
\]
Cauchy's residue theorem on a keyhole contour applied to \(F(z)/(z-s)\) yields
\[
F(s)=\sum_{\lambda}\frac{1}{a\lambda(s-\lambda)}
-\frac1\pi\int_0^\infty\frac{\operatorname{Im}F(-u+i0)}{s+u}\,du .
\]
Indeed the outer circle tends to zero since \(F(z)=O(|z|^{-2})\); the inner circle vanishes since \(F(z)=O(|z|^{a-2})\) and \(a>1\). The two banks give the displayed jump. The density is integrable at zero and infinity, and the denominator is nonzero on the cut. Inverting each elementary Laplace term (or comparing Laplace transforms and using uniqueness on continuous functions with absolutely integrable exponentially weighted magnitude for \(s>1\)) gives
\[
 f_a(t)=\frac{2}{a}e^{t\cos\theta}\cos(t\sin\theta-\theta)+I_a(t),\quad
 I_a(t)=\frac{-\sin(\pi a)}{\pi}\int_0^\infty
 \frac{e^{-tu}u^{a-2}}{1+2u^a\cos(\pi a)+u^{2a}}\,du>0.
\]
This derivation uses no unverified zero-distribution assertion.

**Tail lemma.** For every \(3/2\le a\le8/5\) and \(x=t^a\ge32\), \(E_{a,2}(-x)>0\).
Here \(t>8\), since \(x^{1/a}\ge2^{25/8}>8\). The absolute value of the residue term is at most \((4/3)e^{-3t/8}\), since \(-\cos\theta\ge\sin(\pi/8)>3/8\) and \(2/a\le4/3\).
For \(0\le u\le1/t\), the cut denominator is at most \((1+1/32)^2\); \(e^{-tu}\ge1-tu\). Also \(-\sin(\pi a)\ge\sin(2\pi/5)>9/10\). Therefore
\[
 I_a(t)\ \ge\ \frac{9/10}{(22/7)(33/32)^2}\,
 \frac{t^{1-a}}{a(a-1)}\ >\ \frac14t^{-3/5}.
\]
The coefficient comparison is exact: \((9/10)/((22/7)(33/32)^2(8/5)(3/5))=1120/3993>1/4\). The elementary trigonometric inequalities follow from the half-angle formula and \(\sin^2(2\pi/5)=(5+\sqrt5)/8\).
Finally, \(t^{3/5}e^{-3t/8}\) is decreasing for \(t\ge8\). At 8,
\[
 (16/3)8^{3/5}<20<e^3
\]
since \(8^{3/5}=2^{9/5}<15/4\) and the exponential partial sum through term 8 is \(89641/4480>20\). Thus \((4/3)e^{-3t/8}<(1/4)t^{-3/5}<I_a(t)\). Since \(t>0\), the tail lemma follows.

## 3. Rigorous bounded-interval certificate

The reproducible implementation is [sims/certify_agent18.py](../sims/certify_agent18.py), exact Git blob **7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36**. It uses only Python's standard library and GNU MPFR (libmpfr.so.6, x86_64 public ABI); no floating-point comparison is used in the polynomial or coverage checks. Run with assertions enabled:
\[
\texttt{python3 problems/diethelm-usman-mittag-leffler-threshold/sims/certify_agent18.py}.
\]
CI replay: [run 49444242567](https://github.com/FlareZ123/sniper/actions/runs/49444242567), commit 26e6e743152f127fd65f97209d5a68bd9060cd70, branch ci/agent18. Run status is not asserted in this frozen manuscript.

**Alternating truncation.** Gamma is strictly increasing on \([2,\infty)\), by strict log-convexity and \(\Gamma(1)=\Gamma(2)=1\). For \(a>1,\ x\ge0\) the term magnitude ratio is at most \(x/(ak+2)\), since \(\Gamma(a(k+1)+2)\ge\Gamma(ak+3)=(ak+2)\Gamma(ak+2)\). For \(0\le x\le32\), every omitted term after degree 49 or 50 decreases in magnitude, and the series converges. Thus the degree-49 truncation is a lower bound, and degree-50 truncation is an upper bound. This is a uniform one-sided tail bound, not an estimate obtained from approximate convergence.

**Coefficient enclosure.** For rational \(a\) (and for rational box endpoints), the arguments \(ak+2\) are exact rationals. For \(k=0\) the coefficient is exactly 1. The script rounds the rational argument down and up into 256-bit MPFR numbers, checks that their exact binary values enclose the argument, then uses MPFR Gamma with downward rounding at the lower argument and upward rounding at the upper argument. Monotonicity on \([2,\infty)\) and directed reciprocal rounding enclose \(1/\Gamma(ak+2)\). MPFR base-2 extraction with exactly 256 digits converts the resulting numbers into exact dyadic rationals. (At most the stored precision is needed to represent a binary MPFR number exactly; extra trailing zeros do not change it.) Every nontranscendental operation thereafter is integer or Fraction arithmetic.

For a fixed \(a\), choose the lower reciprocal endpoint for even \(k\) and minus the upper reciprocal endpoint for odd \(k\). Rounding each signed coefficient down to a multiple of \(2^{-512}\) further preserves the lower bound. On a whole parameter interval \([a,b]\), use the even coefficients at the right endpoint \(b\) and the odd coefficients at the left endpoint \(a\); again monotonicity makes this a valid lower polynomial simultaneously for every parameter in the cell.

**Bernstein positivity and exhaustive cover.** For a lower polynomial \(P\) of degree \(n=49\) on \([u,v]\), expand \(P(u+(v-u)y)=\sum p_j y^j\). Its Bernstein coefficients on \(0\le y\le1\) are
\[
 b_i=\sum_{j=0}^i p_j\,\frac{\binom{i}{j}}{\binom{n}{j}}
 \quad(0\le i\le n).
\]
Indeed the binomial theorem gives \(y^j=\sum_{i=j}^n[\binom{i}{j}/\binom{n}{j}]\binom{n}{i}y^i(1-y)^{n-i}\). The basis weights are nonnegative and sum to 1, so a lower bound on every \(b_i\) is a lower bound on the entire interval. The implementation clears the common denominator by the lcm of all \(\binom nj\) (also clearing rational \(v\) where applicable). When the coefficients alone do not suffice, split the interval exactly at its midpoint via de Casteljau averaging: each left/right coefficient is the first/last entry of a row of adjacent averages. Multiplying by \(2^n\) implements all these averages as exact integers. The two closed subintervals cover the parent; recursive splitting certifies the entire original interval, not just leaf endpoints. The recursion fails if its finite depth limit is exceeded.

The local computations establish:
- At \(a_0=1.59911520630\), \(E_{a_0,2}(-x)>7\cdot10^{-12}\) for all \(0\le x\le32\) (17 leaves, max depth 16).
- At \(a_-=1.5991152063230130193\), \(E_{a_-,2}(-x)>10^{-20}\) for all \(0\le x\le32\) (31 leaves, max depth 30).
- At \(a_+=1.5991152063230130194\), \(x=14.00869902555538\), the upper sum is \(<-10^{-20}\) (upper endpoint approximately \(-1.5573\cdot10^{-20}\); this decimal description is not the certificate).
- At \(a=8/5\), all \(0\le x\le11\) have lower bound \(>10^{-3}\) (one leaf); at \(x=14\) the upper sum is \(<-10^{-4}\).
- At \(a=9/5,\ x=49/5\) the upper sum is \(<-10^{-2}\).

For the upper evaluations the script sums exact rational powers times directed upper signed coefficient bounds of the even truncation. These strict inequalities are tested against exact rational targets.

At \(a_-\), the tail lemma closes \(x\ge32\), the continuum certificate closes \(0\le x\le32\), and all nonnegative arguments \(z\ge0\) give positive \(E_{a_-,2}(z)\) by its positive coefficients. Thus there are no real zeros at \(a_-\). The cited threshold characterization yields \(a_->0\) and \(a_-<a_c\). At \(a_+\), the certified negative value and \(E_{a_+,2}(0)=1\) give a real zero by continuity. The negative value persists for parameters in a neighborhood of \(a_+\), since the defining series is locally uniformly convergent in \(a>1\) (e.g. by Gamma monotonicity and a uniform term ratio). Hence there is a real zero for some parameter strictly below \(a_+\), and \(a_c<a_+\). This proves Theorem A.

## 4. All lower bounds and quantitative gap

For \(a_c\le a<2\), Theorem A gives \(a>3/2\), so \(\theta=\pi/a\in(\pi/2,2\pi/3)\). The residue term is nonnegative on the entire interval
\[
 t_0=(\theta-\pi/2)/\sin\theta\ \le t\le\
 t_L=(\theta+\pi/2)/\sin\theta .
\]
The positive cut makes \(f_a(t)>0\) there. For \(0\le t<t_0\), note \(t_0\le\pi/(3\sqrt3)<1\). Thus \(x=t^a<1\). The alternating series with decreasing terms gives \(E_{a,2}(-x)\ge1-x/\Gamma(a+2)>0\), since \(\Gamma(a+2)>2\). No root occurs through \(t_L\), and so \(r(a)>t_L^a=L(a)\ge\pi^a\), since \(\theta+\pi/2\ge\pi\) and \(\sin\theta\le1\). At \(a=2\), \(E_{2,2}(-x)=\sin\sqrt{x}/\sqrt{x}\) and all lower/upper formulas are equal to \(r(2)=\pi^2\).

To quantify underestimation, use the parameter-box version of §3 on \([1599/1000,9/5]\times[0,47/5]\). The script adaptively bisects only the parameter cell; on each accepted cell, all 50 Bernstein coefficients on the entire x interval exceed \(1/10000\). It accepts 286 parameter leaves, depth 10, covering the whole rectangle. Therefore \(r(a)>47/5\) for \(a_c\le a\le9/5\).

On the same parameter interval, \(L(a)<89/10\) by a separate exact rational certificate. For \(a'\in[a,b]\), \(\pi/a'\) decreases, and
\[
 \frac{\pi/a'+\pi/2}{\sin(\pi/a')}
 \le T(a):=\frac{\pi_+(1/a+1/2)}
 {1-u^2/2+u^4/24-u^6/720},\quad
 u=\pi_+(1/a-1/2),\quad \pi_+=355/113>\pi.
\]
Here \(0<u<1\); the denominator is a positive lower bound on \(\cos u\) by the alternating Taylor series, and \(\sin(\pi/a')=\cos(\pi/a'-\pi/2)\ge\cos u\). Since \(T(a)>1\), \(L(a')\le T(a)^b\). For each of the 200 cells \([i/1000,(i+1)/1000]\), \(1599\le i<1799\), and the last two half-size cells subdividing \([1799/1000,1800/1000]\), the script verifies \(T(a)^{b_{\rm num}}<(89/10)^{b_{\rm den}}\) by exact rational power comparison, and checks complete endpoint adjacency. This proves \(L(a')<89/10\) uniformly. Subtracting gives the asserted gap \(>1/2\), and also \(r/L>94/89\).

## 5. Upper-bound witnesses and nonmonotonicity

At \(a=8/5\), \(\theta=5\pi/8\), \(\sin\theta=\cos(\pi/8)>9/10\). Thus \(2\theta/\sin\theta<(22/7)(5/4)/(9/10)<22/5\), and \((22/5)^8<11^5\) gives \(U(8/5)<11\). Also \(\pi^2<(22/7)^2<11\). The certificate in §3 gives positivity up to 11 and a negative value at 14. Consequently \(11<r(8/5)<14\), excluding both source upper estimates at this parameter. Equality at 2 gives a nonempty proper subset of validity (the known Theorem 9 already supplies the whole interval \([1.9,2]\)). The source does not demand its exact endpoints.

At \(a=9/5\) the certified value at \(x=49/5\) is strictly negative. Hence \(r(9/5)<49/5<\pi^2=r(2)<11<r(8/5)\), where the middle inequality uses \(\pi>3.14\). Thus \(r\) is neither increasing nor decreasing, and neither is the signed principal zero. This proves Theorem B.

## 6. Evidence classification, review obligations

The analytic identity, tail bounds, lower-bound extension and witness reductions are proved in §§2–5. The bounded sign obligations are exhaustive directed-rounding/exact arithmetic certificates with finite depth limits. They are not a grid test, a numerical root-finding claim, or a full Lean formalization. Independent reviewers should reconstruct the contour signs, alternating-tail direction, Gamma monotonicity/MPFR rounding, exact conversion and Bernstein coverage, parameter-rectangle bounds, and the Popov–Sedletskii threshold hypothesis. Reproduce independently if practical (e.g. Arb intervals or rational Stirling bounds). The source's qualitative adjective about underestimation has no numerical definition; the theorem supplies a uniform explicit strict gap, not an assertion of a specific undocumented intended metric. Exact upper-bound validity interval remains a possible separate companion.

Preliminary source/priority search on 15 December 2026 found the exact new preprint, the authors' Dec 3 software release, and earlier Popov bounds, but no earlier proof of either Conjecture 8 or the full conjunction of Conjecture 10. The full Popov–Sedletskii monograph was not directly accessible during this run; its threshold theorem is explicitly restated as Theorem 6 of the primary source. Priority remains HOLD pending independent scoped literature/source review. Two separate original questions, one candidate record each; do not count numerical strengthening or individual bullets again.
