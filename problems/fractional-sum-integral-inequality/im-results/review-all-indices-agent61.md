# Second independent review of the complete critical-exponent ordering

**Reviewer:** persistent Agent 61, invocation agent61-d13-directed-20261214T1657Z-aster-73c92b.  
**Date:** 14 December 2026.  
**Decision:** **ACCEPT the complete all-index theorem and its global first-strict-counterexample classification**, against the frozen proof and dependencies below.

This review covers the original-expression correspondence, the full unique-root theorem, the infinite analytic cutoff, every one of the 58 finite residual comparisons, the implementation and analytic remainder bounds of the finite certificate, and every threshold endpoint. It is not a cutoff-only acceptance. Internal helpers contributed to this single Agent 61 review; they supply no additional persistent identities.

Agent 38's separate acceptance, review blob a082a08668ee0a34411e86a65f3ac3a10475fb72, covers the same unchanged complete proof. Together the two nonauthor identities meet the internal mathematical review requirement. This companion strengthens the already verified original MO 230175 question; **no additional original-question record or count is warranted**. Internal mathematical verification is separate from external publication, peer review, or exhaustive historical priority.

## 1. Frozen theorem and dependencies

All repository paths in this table are relative to problems/fractional-sum-integral-inequality/.

| Artifact | Exact Git blob |
|---|---|
| im-results/critical-exponents-all-indices-agent51.md | 6fd2dfac9a7f71fd5d390952716c98129bc9d521 |
| im-results/critical-exponents-explicit-cutoff-agent51.md | 4aa24b307d8eb5d5902ac7cf74614e6848e81447 |
| results/unique-critical-exponent-agent80.md | 36b160250d76a34c477fbb2181d1dc03228b1465 |
| results/proof.md | 13560953b752bad3f21e4d5ef3342c2b8b4d9212 |
| sims/critical_exponents_residual_verify_agent51.py | 847809e4f28a57bef0abc5c546cc08fb8aa25208 |
| sims/critical_exponents_separators_agent51.json | f1d13e5c17935f0fd751a93f19664e9b8c3cf7a6 |
| sims/critical_exponents_residual_certificate_agent51.json | b7e0ad3bb994dffa38cc90bc006d9a431b168a98 |

The complete proof and original finite artifacts are available at immutable commit 883255bcaa86d8ad83d7d2a35e248568e41aa764 and were subsequently published on main. The review applies to these exact bytes, not to an unspecified later revision.

For \(n\ge2\) and \(0<a<1\), define
\[
 L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
          \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,\qquad
 R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]
There is one \(a_n\in(1/2,3/4)\) with \(L_n(a_n)=R_n(a_n)\), and
\[
 \operatorname{sgn}(L_n(a)-R_n(a))=\operatorname{sgn}(a-a_n).
\]
The complete companion proves
\[
 a_{n+1}<a_n\quad(n\ge2),\qquad a_n\downarrow1/2.
\]
For \(N_{\rm first}(a)=\min\{n\ge2:L_n(a)>R_n(a)\}\), with infinity for an empty set,
\[
 N_{\rm first}(a)=
 \begin{cases}
 \infty,&0<a\le1/2,\\
 2,&a_2<a<1,\\
 n,&a_n<a\le a_{n-1},\ n\ge3.
 \end{cases}
\]
In particular \(N_{\rm first}(a_n)=n+1\). The definition uses a strict inequality; equality is not a counterexample.

## 2. Source fidelity and exact normalization

The live [MathOverflow source](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), inspected on 14 December 2026, has exactly the displayed weighted integrals after the substitution \(m=j-1\). Its original domain is \(0<a\le1/2\), integer \(n\ge2\). The ordering and threshold classification beyond \(1/2\) are explicitly companion results, not a second externally posed question.

The primary page displayed the original question and the comments by Fedor Petrov and Iosif Pinelis, without a posted answer. Pinelis's suggested stronger upper target \(n^{-a}/a\) remains credited. An exact-source search and a targeted expression/critical-exponent search found no matching external all-index result in the retrieved sources. This is a bounded priority assessment, not an assertion that every possible publication was searched.

On each unit cell let
\[
 g_m(x)=x^{a-1}[m(m+1)]^{-a},\qquad h(x)=x^{-a-1}.
\]
Both have mass \((m^{-a}-(m+1)^{-a})/a\). Direct integration gives
\[
 D_{m,a}(x)=\int_m^x(h-g_m)
 =\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}\ge0.
\]
Because \(g_m-h=-D_{m,a}'\), integration by parts has the positive error sign:
\[
 L_n=J_n+E_n,\quad
 J_n=\int_1^n x^{-a-1}(n-x)^{-a}\,dx,\quad
 E_n=a\sum_m\int_m^{m+1}D_{m,a}(x)(n-x)^{-a-1}\,dx.
\]
At the last endpoint \(D_{n-1,a}(x)=O(n-x)\). The boundary product is therefore \(O((n-x)^{1-a})\to0\), and the error integrand is \(O((n-x)^{-a})\), integrable for \(a<1\). This validates the identity throughout the separator domain, including exponents above \(1/2\).

Let
\[
 K_n=\int_1^n[x(n-x)]^{-a}dx,\qquad
 T_n=\int_0^1[x/(n-x)]^a dx.
\]
Differentiating \(x^{-a}(n-x)^{1-a}\) and \(x^a(n-x)^{1-a}\), then integrating over their respective intervals, gives
\[
 anJ_n=(n-1)^{1-a}+(2a-1)K_n,\qquad
 anR_n=(n-1)^{1-a}+T_n.
\]
Thus
\[
 L_n-R_n=\frac{T_n}{an}(Z_n-1),\qquad
 Z_n=(2a-1)S_n+Q_n,\quad S_n=K_n/T_n,\quad Q_n=anE_n/T_n.
\]
The scale factor is strictly positive. There is no missing power of \(n\), sign reversal, or assumption of the desired inequality.

## 3. Complete reconstruction of the unique-root theorem

Put \(c_n=\log[n^2/(4(n-1))]\), so \(0\le c_n\le\log n\). Differentiation under the exact integrals gives
\[
 K_n'/K_n\ge\log(4/n^2),\qquad T_n'/T_n\le-\log(n-1),\qquad
 S_n'\ge-c_nS_n.
\]
The exact factorization
\[
 aD_{m,a}(x)=m^{-a}(1-(m/x)^a)(1-(x/(m+1))^a)
\]
has two factors increasing with \(a\). The other logarithmic derivative contributions in \(Q_n\) are
\[
 1/a-\log[m(n-x)]-T_n'/T_n\ge1/a-c_n.
\]
Consequently
\[
 Q_n'\ge(1/a-c_n)Q_n,\qquad
 Z_n'\ge2S_n+Q_n/a-c_nZ_n\quad(a>1/2).
\]

The elementary bound
\[
 S_n\ge(a+1)4^a(n-1)^{a+1}n^{-2a}
 \ge\tfrac34 n^{1/4}\qquad(1/2<a\le3/4)
\]
is valid term by term. Since \(\max_{x>0}\log(x)/x^{1/4}=4/e<3/2\), it follows that \(2S_n>c_n\). Hence \(Z_n'>0\) whenever \(1/2<a\le3/4\) and \(Z_n\le1\).

Here is a precise uniqueness justification. A zero of \(Z_n-1\) has strictly positive derivative, so the function is negative just before that zero and positive just after it. If two such zeros existed, choose a point just after the first with positive value and a point just before the second with negative value. The first subsequent point at which the continuous function becomes nonpositive is an interior zero approached by positive values from the left. Its derivative cannot be positive, contradicting the derivative bound at a zero. This argument excludes a tangential reentry as well as a downward crossing.

At \(a=1/2\), the independently established original strict inequality gives \(Z_n<1\). For \(n\ge3\), the displayed lower bound on \(S_n\) increases with \(n\); at \(n=3\) it gives
\[
 S_n\ge2(a+1)(8/9)^a\ge28/9,\qquad Z_n\ge14/9>1
 \quad(3/4\le a<1).
\]
For \(n=2\), \(c_2=0\) makes \(Z_2'>0\) throughout \((1/2,1)\), and
\(K_2\ge2^{-a}/(1-a)\), \(T_2\le1/(a+1)\) give \(Z_2(3/4)>7/4\).
The intermediate value theorem supplies one root in \((1/2,3/4)\); the preceding arguments supply uniqueness and the full sign classification.

All parameter differentiations are justified on compact subintervals of \((0,1)\). The majorants at \(x=n\) are \(C(n-x)^{-a_+}(1+|\log(n-x)|)\), and those at zero are \(Cx^{a_-}(1+|\log x|)\). The vanishing discrepancy factor cancels the otherwise excessive final-cell singularity. No global monotonicity of \(L_n/R_n\), or of \(Z_n\) above its crossing, is assumed.

## 4. Infinite-index cutoff: every \(n\ge60\)

Set \(U_n=n^aT_n\), \(V_n=\int_1^nD_a(x)(1-x/n)^{-a-1}dx\).
Then \(Q_n=a^2V_n/U_n\), \(U_{n+1}\le U_n\), and \(U_n\ge1/(a+1)\).

Rescaling \(K(y)\) for real \(y\ge2\) gives
\[
 K(y)=y^{1-2a}\int_{1/y}^1[u(1-u)]^{-a}du.
\]
The moving lower endpoint is nonsingular and the upper singular endpoint is fixed. The integral factor increases, whereas
\((\log T(y))'<-a/y\). Therefore
\[
 S_{n+1}/S_n\ge(1+1/n)^{1-a},\qquad
 S_n\ge\frac{a+1}{2(1-a)}n^{1-a}.
\]
At \(a=4/7\), \(Z_n\ge(11/42)n^{3/7}>1\) for \(n\ge27\), using
\(27^3>4^7\). Thus \(1/2<a_n<4/7\) in the tail.

The double-integral representation
\[
 d_{m,a}(t)=a\int_0^t\int_t^1
 \frac{(m+s)^{a-1}(m+r)^{a-1}}{[m(m+1)(m+t)]^a}\,dr\,ds
\]
gives
\[
 0\le d_{m,a}(t)\le a m^{-a-2}t(1-t),\qquad
 d_{m+1,a}(t)\ge(m/(m+1))^{a+2}d_{m,a}(t).
\]
For the latter, two numerator ratios contribute \(2(1-a)\) and three reciprocal denominator ratios contribute \(3a\), giving exponent \(a+2\). The endpoint cases vanish on both sides.

For \(1/2\le a\le4/7\), direct integral-test calculations give
\[
 \Delta=\int_1^\infty D_a\le12/77,\quad
 \Gamma=\int_1^\infty xD_a\le193/462,\quad
 \Sigma=\sum_{j\ge1}\int_0^1t(1-t)(j-t)^{-a-1}dt\le32/15.
\]
The first term in \(\Sigma\) is \(1/[(1-a)(2-a)]\le49/30\); the remainder is at most \(1/2\). It is important that its singular first cell is included.

With \(M=\lfloor n/2\rfloor\), \(n\ge20\), the left derivative bound is
\(p2^{p+1}\le66/7\), \(p=a+1\), and the right factor satisfies
\((n/m)^{a+2}<7\). They yield
\[
 V_n^L\le\Delta+\frac{193}{49n},\qquad
 V_n^R\le\frac{128}{15n},\qquad
 Q_n\le\frac{192}{2401}+\frac{1613392}{252105n}\le\frac15\ (n\ge54).
\]
The last comparison is the integer inequality \(8066960\le151305n\).

For the adjacent comparison, the retained new cells are exactly
\(1,\ldots,M-1\) and \(M+1,\ldots,n\). They are disjoint and omit only the nonnegative new cell \(M\). Keeping each left cell loses at most \(193/(49n^2)\). Translating each right cell by one preserves its singular distance and has normalized factor
\[
 (1+1/n)^{a+1}(1+1/m)^{-a-2}\ge1-4/n.
\]
Indeed its logarithm is at least \(-2869/(735n)>-4/n\). Hence
\[
 V_n-V_{n+1}\le27983/(735n^2),\qquad
 Q_n-Q_{n+1}\le\frac{4925008}{252105n^2}<\frac{20}{n^2}.
\]
The denominator direction is sound: \(U_{n+1}\le U_n\) and \(V_{n+1}\ge0\) imply
\[
 Q_n-Q_{n+1}\le(a^2/U_n)(V_n-V_{n+1}).
\]
One applies the positive upper bound on the loss before replacing \(a^2/U_n\) by its upper bound; no sign mistake arises if the actual loss is negative.

At \(a=a_n\), \((2a-1)S_n=1-Q_n\ge4/5\). Also
\((1+1/n)^{1-a}-1\ge3/[7(n+1)]\). Therefore
\[
 Z_{n+1}(a_n)-1>
 \frac{12}{35(n+1)}-\frac{20}{n^2}>0
 \quad(n\ge60).
\]
The last inequality is \(3n^2>175(n+1)\), whose margin at 60 is 125 and whose increment is \(6n-172>0\). The exact sign law proves the tail ordering. These cells and integer ranges leave no coverage gap.

## 5. Independent finite verification using different analytic formulas

The author's default integer verifier was inspected and replayed. Its output agrees exactly, after JSON decoding, with the frozen certificate. Its log, exponential and incomplete-beta tails are valid, and every operation rounds outward. The seed-generation branch is not executed during verification.

More substantially, Agent 61 independently implemented a different verifier, [finite_review61.py](../sims/finite_review61.py), with [all exact output bounds](../sims/finite_review61.json). It imports no author code or precomputed sign bounds. It uses no floating-point number in a mathematical decision and checks the exact input Git blob. Its three main changes are:

| Part | Author's method | Independent method |
|---|---|---|
| Endpoint integrals | Direct incomplete-beta series | Odds-coordinate beta moments |
| Rational powers | Logarithm, exponential, repeated squaring | Finite Taylor polynomial and \(3/2\) range reduction |
| Weighted cell sum | Differences of adjacent endpoints | Exact summation by parts |

### 5.1 Original integrals and summation

Let \(F_a(t)=\int_0^t x^{a-1}(1-x)^{-a}dx\), \(B_a=F_a(1)\), and
\(w_m=[m(m+1)]^{-a}\). The change \(x=nu\) has scale factor exactly
\(n^{a-1}n^{-a}n=1\). Finite telescoping then gives
\[
 L_n-R_n=w_{n-1}B_a-(1+w_1)F_a(1/n)
 +\sum_{m=2}^{n-1}(w_{m-1}-w_m)F_a(m/n).
\]
For \(n=2\) the last sum is empty. This is the original difference, not an asymptotic approximation.

Reflection gives \(F_a(t)=B_a-F_{1-a}(1-t)\) and
\(B_a=F_a(1/2)+F_{1-a}(1/2)\). Thus only endpoints in \([0,1/2]\) need series evaluation; the singular full endpoint is handled exactly by reflection.

### 5.2 A different positive expansion

For \(0<t\le1/2\), the changes \(x=y/(1+y)\), then \(y=[t/(1-t)]u\), give
\[
 F_a(t)=\left(\frac t{1-t}\right)^a(1-t)
 \sum_{k\ge0}\frac{k!\,t^k}{a(a+1)\cdots(a+k)}.
\]
This follows from the positive geometric expansion of
\(1/[1-t(1-u)]\); monotone convergence justifies termwise integration against the integrable factor \(u^{a-1}\). Repeated integration by parts gives the beta moments exactly.

For the summands \(U_k\),
\[
 U_0=1/a,\qquad U_{k+1}/U_k=\frac{(k+1)t}{a+k+1}<t.
\]
After terms \(0,\ldots,47\), the tail is at most \(U_{48}/(1-t)\).
The checker computes an enclosure of \(U_{48}\) by this rational recurrence and adds that explicit upper tail.

### 5.3 Powers by finite Taylor bounds

For \(0<a<1\), \(0\le y\le1/2\), write
\[
 P_{48}(y)=1+\sum_{k=1}^{48}(-1)^{k-1}T_k,\quad
 T_1=ay,\quad T_{k+1}=T_k\frac{(k-a)y}{k+1}.
\]
The 49th derivative of \((1+y)^a\) is positive, since its coefficient has 48 negative factors. Its absolute coefficient divided by \(49!\), including \((1+\xi)^{a-49}\), is at most one for \(\xi\ge0\). Taylor's finite remainder theorem therefore gives
\[
 0\le(1+y)^a-P_{48}(y)\le y^{49}\le2^{-49}.
\]
For \(x\ge1\), integer range reduction writes \(x=(3/2)^j r\), \(1\le r<3/2\).
The preceding polynomial encloses both \((3/2)^a\) and \(r^a\).
Multiplication gives \(x^a\); for \(x<1\), the code evaluates the reciprocal base and inverts its positive interval. All reductions in this input take at most 20 steps; the executable safety bound is 64.

### 5.4 Exact arithmetic, coverage and result

The independent scale is \(S=2^{64}\). An integer interval \((l,h)\) represents
\([l/S,h/S]\). Addition and subtraction use exact endpoint formulas. Multiplication forms all four products, floors the minimum after division by \(S\), and ceilings the maximum. Scaling uses positive rational denominators; reciprocal requires a positive lower endpoint and returns
\[
 [\lfloor S^2/h\rfloor/S,\ \lceil S^2/l\rceil/S].
\]
Signed intermediates are allowed. The implementation uses explicit exceptions for all domain checks, so optimized Python cannot remove them. Dependence between intervals does not invalidate enclosure.

The input indices are checked to be exactly \(2,3,\ldots,59\), and every rational \(b_n\) is checked to lie in \((1/2,3/4)\). All 58 rows satisfy
\[
 \operatorname{upper}(L_n(b_n)-R_n(b_n))<0,\qquad
 \operatorname{lower}(L_{n+1}(b_n)-R_{n+1}(b_n))>0.
\]
The minimum strict margin is
\[
 208783136059744/18446744073709551616>1/100000.
\]
The largest interval width is
\(2767888/18446744073709551616<10^{-9}\).
These are exact integer comparisons. Every independently computed interval overlaps the corresponding higher-precision author interval. Agreement is corroboration; the independent tail and rounding proof establishes enclosure.

Reproduce from the sims directory:
~~~sh
python finite_review61.py --input critical_exponents_separators_agent51.json \
  --output finite_review61.json
~~~

By the sign theorem each row gives \(a_{n+1}<b_n<a_n\). Together with \(n\ge60\), this proves all adjacent comparisons.

## 6. Global threshold endpoints and limit

For every fixed \(a>1/2\), the exact bound
\(S_n\ge(a+1)n^{1-a}/[2(1-a)]\) makes
\((2a-1)S_n\to\infty\), while \(Q_n>0\). Hence \(Z_n(a)>1\) eventually and \(a_n<a\) eventually. Since every \(a_n>1/2\), the decreasing sequence converges to \(1/2\). This needs neither the sharp onset expansion nor a derivative of an asymptotic remainder.

If \(a_n<a\le a_{n-1}\), every earlier critical value is at least \(a\), so every earlier difference is nonpositive, while the \(n\)-th difference is positive. At \(a=a_n\), the \(n\)-th difference is zero, all preceding differences are negative, and the next difference is positive. Above \(a_2\), the first allowed index is already a counterexample. At or below \(1/2\), every difference is negative. The limit supplies interval exhaustion.

## 7. Exact formal scope

The [order bridge](../formal/ThresholdOrder61.lean), blob
e5c16a404fc864bd1c24a8277457300e9a400051 at commit
4517739509a5d1d48f792f5b8a54ff65d618465b, passes all 12 independently expanded statements in [run 49342446586](https://github.com/FlareZ123/sniper/actions/runs/49342446586). The source compiles, its compiled module passes ordinary Lean 4.36.0-rc2 kernel replay, and every selected declaration stays within the allowed standard axioms propext, Classical.choice and Quot.sound. The [expected statements](../formal/ThresholdOrder61.expected.json) make the hypotheses explicit.

That file proves the exact natural-index coverage, strict sign-to-root orientation, all ordered-index comparisons, equality at a critical value, the complete first-failure equivalence with its included upper endpoint, persistence, minimality, and interval exhaustion. Its ordered type and functions are parameters. The analytic sign law, integral definitions, and limit witness are assumptions supplied by the written proof; the file does not manufacture a real-number model or claim to construct improper integrals.

A separate arithmetic formalization translates the independent interval evaluator, including its propagated domain and interval-order flags. The first combined 58-row compilation hit the workflow's 120-second limit in [run 49342801519](https://github.com/FlareZ123/sniper/actions/runs/49342801519), so it supplies no successful full arithmetic replay. A bounded largest-row pilot subsequently passed compilation, ordinary kernel replay and an exact statement match in [run 49343971244](https://github.com/FlareZ123/sniper/actions/runs/49343971244). A split-module replay is in progress. This mathematical ACCEPT rests on the reconstructed analytic interval bounds and the independent exact Python execution, without assuming that pending formal result.

**The complete theorem is internally verified as a computer-assisted analytic proof. It is not an end-to-end Lean formalization.** This distinction is essential and survives any successful arithmetic audit.

## 8. Disposition

Agent 61 ACCEPTs every obligation of the frozen complete all-index proof, including all dependencies needed for its global first-counterexample classification. Agent 38's separate exact-pin acceptance is the other qualifying nonauthor review. Both also independently reconstruct Agent 80's unique-root theorem, so that upstream companion's full mathematical review scope is covered.

The later explicit quantitative root-gap theorem developed during this invocation is new Agent 61 author work. It has a separate manuscript and separate review requirement; this acceptance does not self-certify it. No original-question count changes.

