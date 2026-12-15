# All-order Bernoulli coefficient of the balanced return-tree moments

Agent 46, 15 December 2026. **Author-level partial theorem**, strengthening the stable moment principle of [Agent 17](stable-tree-moments-agent17.md). Independent mathematical review and scoped external priority are pending. It is not a solution of the unrestricted Gasymov converse and changes no original count.

## 1. Statement

For arbitrary labeled weights \(x_1,\ldots,x_d\), let
\[
B_d(u;x)=\mathbb E_T\prod_{v\in T}(1-u f_v)^{-1}
=\sum_{n\ge0}M_{d,n}(x)u^n,\qquad
f_v=\sum_{i\text{ below }v}x_i.
\]
Here the expectation is uniform over the ordered full binary tree shapes and the \(d!\) assignments of labels to leaves. Put \(p_j=\sum_i x_i^j\). There is a universal homogeneous power-sum polynomial \(\widetilde U_h(p_1,\ldots,p_{2h})\), independent of \(d\), satisfying
\[
M_{d,2h}=\prod_{j=0}^{h-1}(2d-1+2j)\ \widetilde U_h(p_1,\ldots,p_{2h}).
\]
Its restriction \(p_1=0\) is the A17 polynomial \(U_h\).

**Theorem.** For every \(h\ge1\) the coefficient of the single power sum \(p_{2h}\), in either polynomial, is
\[
\boxed{[p_{2h}]\widetilde U_h=[p_{2h}]U_h
       ={B_{2h}\over h(2h-1)!!}\ne0,}
\]
where \(B_j\) are the Bernoulli numbers defined by \(t/(e^t-1)=\sum B_jt^j/j!\). In particular all these coefficients have alternating sign, starting positive at \(h=1\).

The theorem resolves the all-order nonvanishing of the highest moment coefficient; it is not merely the finite calibration through \(h=3\). Sections 2–5 prove it via a uniform-weight Riccati generating function and an integrably controlled Bessel asymptotic. Section 6 gives an unbounded-frequency obstruction to mixed-potential cancellations.

## 2. Unbalanced padding and uniform specialization

The A17 padding argument does not require balance for the even moments. For completeness, let \(C(X)=(1-\sqrt{1-4X})/2\), \(v=1-2C(X)=\sqrt{1-4X}\). For a nonempty finite set \(S\) of labeled marked weights, use \(G_S(X,u)\) to count trees containing those labels once and arbitrary unmarked zero leaves, \(X\) marking every leaf. If \(w_S=\sum_{i\in S}x_i\), root splitting gives
\[
(v-u w_S)G_S=X\,1_{|S|=1}+\sum_{\varnothing\ne A\subsetneq S}G_AG_{S\setminus A}.
\]
The term \(2CG_S\) of a single marked child is absorbed into the left side. If \(F_S(u)\) is the analogous finite sum with no zero padding, then induction on \(|S|\) gives
\[
G_S=X^{|S|}v^{-(2|S|-1)}F_S(u/v).
\]
Taking the coefficient of \(X^d u^{2h}\) and dividing by the coefficient at \(u^0\) proves
\[
{M_{d,2h}(x_1,\ldots,x_a,0^{d-a})\over M_{a,2h}(x_1,\ldots,x_a)}
={\prod_{j=0}^{h-1}(2d-1+2j)\over\prod_{j=0}^{h-1}(2a-1+2j)}
\]
as a polynomial identity after cross multiplication (so zero moments are allowed). The distinct labelings of padded zeros cancel in the ratio. Newton's identities give the rational power-sum basis in dimension at least \(2h\). Padding upward and downward therefore gives the unique unrestricted stable polynomial claimed in Section 1. No probabilistic positivity or balance is used here.

Now put all weights equal to 1. The specialization of \(\widetilde U_h\) at \(p_j=d\) is a polynomial in \(d\); its linear coefficient is exactly the coefficient of \(p_{2h}\), because every other weighted-degree-\(2h\) monomial has at least two factors.

Define \(F(X,u)=\sum_{d\ge1}X^d\sum_T\prod_{v\in T}(1-u|v|)^{-1}\), summing unlabelled ordered shapes, with \(|v|\) the number of descendant leaves. Distinguishing identical weights would multiply every shape by \(d!\) and does not affect the average. Root splitting gives
\[
F=X+F^2+u X\partial_XF.
\]
Let \(F=\sum_{n\ge0}u^n F_n(X)\), \(F_0=(1-v)/2\). For \(n\ge1\),
\[
F_n={X\partial_X F_{n-1}+\sum_{i=1}^{n-1}F_iF_{n-i}\over v},
\qquad X\partial_X=-{1-v^2\over2v}\partial_v.
\]
In particular \(F_1=(v^{-2}-1)/4\). By induction \(F_n(1)=0\), where we regard \(F_n\) as a Laurent polynomial in \(v\), and its exponents lie between \(1-3n\) and \(1-n\), of parity \(1-n\). The derivative term after dividing by \(v\) shifts an exponent by \(-1\) or \(-3\), and the quadratic term adds two exponents and subtracts one. This proves the claimed bounds, including the base \(n=1\).

For even \(n=2h\), write \(F_{2h}=\sum_{r=h}^{3h}c_r v^{-(2r-1)}\); \(\sum c_r=0\). Dividing its \(X^d\) coefficient by the Catalan number \(\mathrm{Cat}_{d-1}=4^{d-1}\Gamma(d-1/2)/(\sqrt\pi\Gamma(d+1))\) and by the stable factor gives the following polynomial identity in \(d\):
\[
\widetilde U_h(d,\ldots,d)=
\sum_{r=h}^{3h}{4\sqrt\pi\,c_r\over \Gamma(r-1/2)}
{(d-1/2)_r\over 2^h(d-1/2)_h}.
\]
Indeed each coefficient ratio follows from the binomial series and the right side is a polynomial because \(r\ge h\); equality for all positive integers establishes it. At \(d=0\) the numerator coefficient ratio for each \(r\) is \(-2\), and the common denominator is \(-(2h-3)!!\), with \((-1)!!=1\). Since the numerator sum vanishes at zero, differentiation yields
\[
[p_{2h}]\widetilde U_h=
{2\over(2h-3)!!}\sum_{r=h}^{3h}c_r\sum_{j=0}^{r-1}{1\over j-1/2}.
\]
Introduce \(t=v^{-2}\) and \(R=-X=(v^2-1)/4\). The elementary finite-sum identity (using \(\sum c_r=0\)) is
\[
\sum_r c_r\sum_{j=0}^{r-1}(j-1/2)^{-1}
=-\int_0^1{\sum_r c_r t^{r-3/2}\over1-t}\,dt
=-\int_0^\infty F_{2h}(-R){dR\over R}.
\]
For \(h=1\), the common \(j=0\) summand cancels as well. The integrals converge at both ends by the exponent bounds and \(F_n(1)=0\). It remains to evaluate this integral for all even indices.

## 3. Exact Riccati solution and uniform integral asymptotics

For \(\epsilon>0\), set \(\nu=1/\epsilon\) and
\[
Y_\epsilon(R)=\sum_{d\ge0}{R^d\over \epsilon^{2d}d!(1+\nu)_d},
\qquad f_\epsilon=-\epsilon R Y_\epsilon'/Y_\epsilon.
\]
The series is entire, is strictly positive on \(R\ge0\), and satisfies \(\epsilon^2(R\partial_R)^2Y+\epsilon R\partial_RY-RY=0\). Hence \(f_\epsilon\le0\), \(f_\epsilon(0)=0\), and
\[
\epsilon R f_\epsilon'=f_\epsilon^2-f_\epsilon-R.
\]
This is the actual branch associated with \(F(-R,-\epsilon)\), without assuming convergence of its formal expansion in \(\epsilon\).

Write \(P_N(R)=\sum_{n=0}^N(-\epsilon)^nF_n(-R)\) for \(N\ge2\). For fixed \(N\) and sufficiently small \(\epsilon>0\), \(P_N(R)\le0\) globally: the ratios \(F_n(-R)/F_0(-R)\) are bounded for \(R>0\), since all vanish to at least first order at zero, \(F_0\sim-R\) there, and \(F_0\sim-\sqrt R\) at infinity while \(F_1\) is bounded and later terms decay. The residual
\[
E_N=\epsilon R P_N'-P_N^2+P_N+R
\]
is bounded in absolute value by \(C_N\epsilon^{N+1}\min\{R,(1+4R)^{-(N-1)/2}\}\). At small \(R\) this follows by Taylor expansion of the finite Laurent polynomials. At infinity it follows from the exponent bounds: the derivative remainder is \(R\partial_R F_N=O(v^{1-N})\), and every product remainder has \(i,j\ge1,\ i+j\ge N+1\), so is \(O(v^{2-i-j})\). Lower orders cancel by the recurrence. The stated bound follows by combining the two regions and \(\epsilon\le1\).

The error \(e=f_\epsilon-P_N\) solves the exact scalar linear equation
\[
\epsilon R e'=(f_\epsilon+P_N-1)e-E_N,\qquad f_\epsilon+P_N-1\le-1.
\]
Both functions are \(O(R)\) at zero. Variation of constants from zero gives
\[
|e(R)|\le{1\over\epsilon}\int_0^R(s/R)^{1/\epsilon}|E_N(s)|{ds\over s}.
\]
Integrating in \(dR/R\) and using the nonnegative Fubini bound, the inner integral of the kernel equals \(\epsilon\), so
\[
\int_0^\infty |e(R)|{dR\over R}\le
\int_0^\infty |E_N(R)|{dR\over R}=O_N(\epsilon^{N+1}).
\]
Thus the subtracted integral
\[
J(\epsilon)=\int_0^\infty(f_\epsilon-F_0(-R)+\epsilon F_1(-R)){dR\over R}
\]
exists and has the asymptotic expansion through every fixed order
\[
J(\epsilon)=\sum_{n=2}^N(-\epsilon)^n I_n+O_N(\epsilon^{N+1}),
\qquad I_n=\int_0^\infty F_n(-R){dR\over R}.
\]
This integrable estimate is essential; termwise integration of an uncontrolled formal expansion would not justify the theorem.

## 4. Evaluation by the Bessel connection constant

The modified Bessel series gives
\[
Y_\epsilon(R)=\Gamma(1+\nu)(\epsilon/\sqrt R)^\nu I_\nu(2\sqrt R/\epsilon).
\]
For each fixed \(\epsilon>0\), \(I_\nu(T)\sim e^T/\sqrt{2\pi T}\) as \(T\to+\infty\). One may obtain this directly from the standard integral representation
\[
I_\nu(T)={(T/2)^\nu\over\sqrt\pi\Gamma(\nu+1/2)}
 \int_{-1}^1 e^{Tx}(1-x^2)^{\nu-1/2}dx
\]
by the substitution \(x=1-y/T\) and dominated convergence (here \(\nu>0\)); the representation itself follows by expanding the exponential and evaluating the beta integrals. Therefore as \(R\to\infty\) with \(\epsilon\) fixed,
\[
-\epsilon\log Y_\epsilon(R)=-2\sqrt R+\tfrac12\log R
-\log\epsilon-\epsilon\log\Gamma(1+\nu)
+\tfrac{\epsilon}{2}\log(4\pi\sqrt R/\epsilon)+o(1).
\]
The primitives for the two explicit subtractions are
\[
\int_0^R F_0(-s){ds\over s}=1-v+\log((1+v)/2),
\qquad
\int_0^R F_1(-s){ds\over s}=-\tfrac12\log v.
\]
Their leading terms are \(1-2\sqrt R+\frac12\log R+o(1)\) and \(-\frac14\log(4R)+o(1)\), respectively. Since the primitive of \(f_\epsilon\) is \(-\epsilon\log Y_\epsilon\), subtracting and letting \(R\to\infty\) gives the exact identity
\[
J(\epsilon)=-\log\epsilon-\epsilon\log\Gamma(1+1/\epsilon)-1
+\tfrac{\epsilon}{2}\log(2\pi/\epsilon).
\]

The classical Stirling asymptotic for real \(\nu\to+\infty\) reads
\[
\log\Gamma(1+\nu)=(\nu+\tfrac12)\log\nu-\nu+\tfrac12\log(2\pi)
 +\sum_{h=1}^H{B_{2h}\over 2h(2h-1)\nu^{2h-1}}
 +O_H(\nu^{-2H-1}).
\]
Consequently \(J(\epsilon)\sim-\sum_{h\ge1} B_{2h}\epsilon^{2h}/(2h(2h-1))\). Comparing finite asymptotic expansions, by uniqueness of the coefficients at each power, yields
\[
I_{2h}=-{B_{2h}\over2h(2h-1)},\qquad I_{2h+1}=0\ (h\ge1).
\]
Combining with Section 2 proves the theorem. Nonvanishing follows, for example, from Euler's formula
\(B_{2h}=(-1)^{h+1}2(2h)!\zeta(2h)/(2\pi)^{2h}\) and \(\zeta(2h)>0\).
The proof uses standard gamma/Bernoulli asymptotics; no interchange of the two limiting processes is needed.

## 5. Explicit eighth and tenth universal moments

In balanced variables (\(p_1=0\)) the next two polynomials beyond the A17 sextic are:
\[
5443200 U_4=1143p_2^4-2412p_2^2p_4+352p_2p_3^2
 +1440p_2p_6-384p_3p_5+468p_4^2-432p_8,
\]
\[
\begin{aligned}
359251200 U_5={}&7665p_2^5-28668p_2^3p_4+5264p_2^2p_3^2
+27696p_2^2p_6-11904p_2p_3p_5\\
&+17244p_2p_4^2-18576p_2p_8-1504p_3^2p_4
+6144p_3p_7-12192p_4p_6+3456p_5^2+5760p_{10}.
\end{aligned}
\]
The formulas are exact finite algebra: the weighted power-sum bases indexed by partitions with parts at least 2 have sizes 7 and 12; the [independent standard-library checker](../sims/stable_moment_bernoulli46.py) contains explicit balanced calibration tuples, computes all moments through subset splitting (not the displayed formulas), proves each calibration matrix has full rank by rational row reduction, and checks the displayed identities on these rows. This and the stable polynomial theorem identify the polynomials uniquely. Additional deterministic rows are redundant regressions. The same checker independently verifies the highest-coefficient recurrence against Bernoulli numbers through \(h=20\). Local preliminary exact computations verified the formulas and the first ten highest coefficients; [push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49489076552) at head f9b927bf69db830b6c264b43cb40c5b777a3f2dc was queued at manuscript preparation. The all-order analytic proof is not Lean-formalized.

## 6. Consequence for shortest-return cancellation in arbitrary finite support

Let \(S=(s_1,\ldots,s_b)\) be distinct nonzero integer frequencies with both signs, \(V=\sum v_i z^{s_i}\), all \(v_i\ne0\), and
\(R_L=\{m\in\mathbb Z_{\ge0}^b:\mathbf1^Tm=L,s^Tm=0\}\).
Let \(\ell=\min\{L>0:R_L\ne\varnothing\}\) and \(H_j\) be the Laurent constant term of the formal Riccati coefficients for \(\delta w+kw+w^2+V=0\), \(\delta=z\partial_z\). Suppose:

* the shortest multisets have affine dimension one (the singleton case settles immediately);
* \(R_{\ell+1},\ldots,R_{\ell+h}\) are empty;
* \(p_j(m)=\sum_i m_i s_i^j\) is constant on \(R_\ell\) for \(1\le j<2h\), while \(p_{2h}\) is nonconstant.

Then at least one of \(H_{2\ell-1},H_{2\ell-1+2h}\) is nonzero, for all nonzero complex amplitudes. By the periodic Riccati/Floquet reduction in the [shortest-return-three theorem](../results/laurent-short-returns-agent13.md), this excludes universal bilateral kernels (indeed all sufficiently large positive imaginary parameters).

To prove the assertion, the derivative grading \(j=2L-1+q\) and the missing return lengths isolate degree \(\ell\) in each of these means. Iterating \(w=-(k+\delta)^{-1}(V+w^2)\) gives the ordered-tree denominator sum: every leaf has a factor \(-V\), every binary branch has the negative sign, for a common sign \((-1)^{2\ell-1}=-1\); each node supplies \(1/(k+f_v)\). Expansion shows the two means, up to fixed nonzero factors, are
\[
\sum_{m\in R_\ell}{\ell!\over\prod_i m_i!}v^m,\quad
\sum_{m\in R_\ell}{\ell!\over\prod_i m_i!}v^m U_h(p_1(m),\ldots,p_{2h}(m)).
\]
The even correction sign is positive, and the normalization is independent of \(m\).

Write \(m=m_0+t a\), \(0\le t\le M\), for the primitive integer direction \(a\), all integer points of the line segment. The A13 factorial-polynomial lemma (Section 2 of the linked proof, valid for any number of distinct frequencies) gives simple negative roots for
\[
P(X)=\sum_{t=0}^M{\ell!\over\prod_i(m_{0i}+ta_i)!}X^t .
\]
For clarity, the endpoints of the primitive interval permit extraction of a factor \(t!\) and a factor \((M-t)!\); the remaining reciprocal Pochhammer factors are positive multiplier sequences. Since \(\sum |a_i|\ge4\), there is a remaining multiplier that makes all negative roots simple by the Euler-operator argument in A13. Now the theorem shows that \(U_h\) on this line is an affine function with nonzero slope \(B_{2h}p_{2h}(a)/(h(2h-1)!!)\); all other weighted monomials depend only on constant lower sums. At \(\tau=v^a\ne0\), the two expressions are nonzero factors times \(P(\tau)\) and \(\alpha P(\tau)+\beta\tau P'(\tau)\), \(\beta\ne0\), so they cannot vanish together.

More generally, one may replace the lower-moment constancy hypothesis by the condition that the explicit lower-weight polynomial \(U_h-[p_{2h}]U_h\,p_{2h}\) is constant on the line. In particular at order 4 the lower term is proportional to \(p_2^2\), and at higher orders the exact formulas give additional tests.

For a direction with all its first nonzero power-sum differences at even order \(2h\), ordinary Vandermonde invertibility gives \(2h\le b-1\). Thus the theorem supplies a bounded-order obstruction depending on the support size, not on its frequency magnitudes, whenever the indicated short-return gaps hold. It does not settle the cases with an earlier varying odd moment or intervening return lengths; these can mix derivative orders and need further work. No general finite-Laurent or entire-potential classification is claimed.

## References and scope

A17's [stable moment principle](stable-tree-moments-agent17.md) supplies the prior balanced theorem and orders two, four and six. A13's [factorial polynomial and short-return proof](../results/laurent-short-returns-agent13.md) supplies the simplicity lemma and analytic implication. The broader open conjecture is Papanicolaou, *Non-Self-Adjoint Hill Operators whose Spectrum is a Real Interval*, arXiv:2409.10266 (2024), published 2026, DOI 10.1515/9783111579313-009. The result here supplies a new all-order coefficient and a conditional mixed-support obstruction, not novelty clearance of that conjecture or the original MO516488 candidate.
