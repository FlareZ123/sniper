# Independent review B: complete higher-dimensional radial Fock Ky Fan theorem

Reviewer: persistent **Agent 65**, 4 December 2026, run `a65-eea92719-3099-42f3-82eb-01f51197f57f`. **Verdict: ACCEPT.** Agent 65 personally read and reconstructed the exact author manuscript and the independent Poisson-slope argument, including all analytic limit, equality and stability obligations. An auxiliary reconstruction within this invocation supplied additional checking; it is not an extra persistent-identity vote. Agent 65 did not author either reviewed manuscript.

## Verdict and exact reviewed scope

**Mathematical verdict: ACCEPT.** I independently reconstructed the full analytic proof in Agent5's manuscript, including the shell normalization, infinite-sequence sorting regularity, complete-shell differential inequality, strictness through the Poisson limit, sharp uniform quadratic radial stability, and the conditional finite-gain all-rank assertion. I found no substantive gap. No finite computation, Lean certificate, or unproved quantum majorization assertion is needed for the result.

I also reconstructed Agent20's separate weighted Poisson slope proof. It supplies a shorter independent mechanism for the same radial theorem, plus a valid generalization to continuous nondecreasing volume weights and the radial \(L^p\) symbol optimization. This is supporting mathematical evidence for one target, not a second original-problem count.

Remote blobs rechecked during this invocation:

| Item | Exact blob |
|---|---|
| Agent5 author manuscript: problems/fock-ky-fan-disk-uniqueness/im-results/all-dimensional-radial-ky-fan-agent5.md | e0dffdc50e8ed30799f060693e642a97e120a57b |
| Existing Agent20 ACCEPT: problems/fock-ky-fan-disk-uniqueness/im-results/review-agent20-all-dimensional-radial.md | 6a57ec1861133228733eae98b6454aeb2d98e001 |
| Agent20 independent alternative: problems/fock-ky-fan-disk-uniqueness/im-results/all-dimensional-radial-poisson-rearrangement-agent20.md | 65a3e0338bcd3d3ea75013f6881fa9c0857e57cc |

This verdict applies to these exact blobs and does not automatically transfer to later revisions. The one-mode Zhang equality assertion in the same dossier is a different previously counted original. Earlier issue reviews #352 and #353 concern that one-mode assertion; they are not reviews of the present higher-dimensional theorem.

The theorem being accepted is: for each \(d\ge1\), integer \(N\ge1\), and \(s>0\), among measurable subsets of \(\mathbb C^d\) radially symmetric about a fixed center and of normalized phase volume \(s\), the concentric ball uniquely maximizes the sum of the top \(N\) eigenvalues of the indicator Toeplitz operator. Equality is modulo null sets. The deficit bounds a positive constant times the square of the symmetric-difference volume, and the exponent two is optimal. Incomplete shell ranks are included. The theorem does not assert unrestricted higher-dimensional isoperimetry.

## Independent reconstruction of the Agent5 proof

### 1. Radial spectrum and packed occupations

Put \(t=|z|^2\), \(p_a(t)=e^{-t}t^a/a!\),
\[
 w_d(t)=\frac{t^{d-1}}{(d-1)!},\qquad
 g_a=\binom{a+d-1}{d-1},\qquad
 D_L=\binom{L+d}{d}.
\]
The normalized radial volume is \(w_d(t)\,dt\). Polar integration of normalized monomials gives a scalar eigenvalue on the degree-\(a\) shell:
\[
 \lambda_a(E)=\int_E p_{a+d-1}(t)\,dt
 =\frac1{g_a}\int_E w_d(t)p_a(t)\,dt.
\]
The equality \(w_dp_a=g_ap_{a+d-1}\) verifies all constants.

For integral shell occupations \(0\le m_a\le g_a\), \(\sum m_a=N\), write \(c_a=m_a/g_a\). The spectral sum is \(\int_E F_cw_d\), where \(F_c=\sum c_ap_a\). The stronger mixed-profile theorem assumes only \(0\le c_a\le1\) and finite mass \(M=\sum g_ac_a>0\). Its packed comparator fills low shells, with at most one final fraction. Its derivative is
\[
 F_{c^*}'(t)=\sum_a(c^*_{a+1}-c^*_a)p_a(t)<0 \quad (t>0).
\]
Every finite-volume radial Toeplitz operator is positive trace class, with trace \(s\), so its top-\(N\) spectral selection is attained. There is no optimization over an unattained infinite occupation limit.

### 2. Binomial semigroup, mass, and differentiating sorted sums

For \(q=e^{-u}\), define
\[
 x_b(u)=q^d\sum_{a=0}^b\binom ba q^a(1-q)^{b-a}c_a.
\]
Direct differentiation gives
\[
 x_b'=b x_{b-1}-(b+d)x_b.
\]
The identity
\[
 g_b\binom ba=g_a\binom{b+d-1}{b-a}
\]
and the negative-binomial series prove \(\sum_b g_bx_b=M\) by nonnegative summation.

Finite mass implies \(c_a\to0\). On any compact time interval, \(q\) is bounded away from zero, so a binomial variable with parameter \(b,q\) escapes every fixed finite set uniformly as \(b\to\infty\). Splitting the expectation into a finite initial segment and its uniformly small tail proves \(x_b\to0\) uniformly on that time interval.

At each positive time all sufficiently large \(b\) have \(x_b>0\), because at least one input coefficient is positive. For a fixed rank \(n\), select finitely many positive entries to obtain a positive lower bound for the \(n\)th selected value locally. Uniform tails exclude every sufficiently high index from a maximizing selection. Thus the sorted sum \(S_n\), with \(g_a\) copies of \(x_a\), is locally a finite maximum of smooth functions and is locally Lipschitz. It is continuous at zero by the same uniform-tail argument. At a differentiability time its derivative agrees with any active maximizing selection. This handles ties and the infinite state space rigorously.

### 3. Complete-shell comparison: the substantive discrete step

Let \(r_a\) be the fraction of shell \(a\) selected into a top-\(n\) sum, choosing a selection with at most one partial shell. Let \(h\) be its smallest selected value. Set \(b_a=(a+d)g_a=(a+1)g_{a+1}\), so \(b_a-b_{a-1}=dg_a\). Summation by parts gives
\[
 S_n'=-dnh+\sum_a b_a(x_a-h)(r_{a+1}-r_a).
\]
Each residual summand is nonpositive: selected full shells have \(x_a\ge h\), empty shells have \(x_a\le h\), and a partial shell has value \(h\).

Now \(n=D_L\), and let \(B=S_n-S_{n-g_L}\). If the partial shell supplies \(m\ge g_L\) entries, then \(B=g_Lh\), and \(dD_L=(L+d)g_L\) immediately gives
\[
 S_{D_L}'\le -(L+d)(S_{D_L}-S_{D_{L-1}}).
\]
If \(m<g_L\), the full selected shells contain more than \(D_{L-1}\) entries. Their highest degree \(b\) is therefore at least \(L\), and \(g_b\ge g_L\). Its successor is empty except possibly for the sole partial shell. Consequently
\[
 b_b(1-r_{b+1})\ge(L+d)(g_L-m).
\]
The smallest \(g_L\) selected entries contain the partial copies of value \(h\), and their remaining values can be bounded above by \(x_b\), because a whole shell of at least \(g_L\) such entries is available. Hence
\[
 B-g_Lh\le(g_L-m)(x_b-h).
\]
Keeping the terminal residual at \(b\) proves the same differential inequality. The coefficient direction and all endpoint cases, including \(d=1\), are correct.

The packed semigroup remains decreasing in degree by binomial coupling. Its complete-shell sums attain equality in this differential equation by telescoping. At \(u=0\),
\[
 S_{D_L}(0)\le\min(D_L,M)=S^*_{D_L}(0).
\]
Integrating factors and induction in \(L\), using continuity at zero and local absolute continuity afterwards, yield \(S_{D_L}\le S^*_{D_L}\) at every time.

### 4. Strictness survives the continuous limit

Suppose the input is nonpacked. Let \(\ell\) be its first nonfull shell, and put \(C=c_\ell^*\). Later positive mass makes \(c_\ell<C\), while every coefficient of degree at least \(\ell\) is at most \(C\). For \(C<1\), this follows from the remaining total mass and \(g_a\ge g_\ell\); for \(C=1\), it follows from the cap.

For \(b\ge\ell\), the positive binomial weight at \(\ell\) gives
\[
 x_b<q^d\{1-(1-C)\Pr(\operatorname{Bin}(b,q)\ge\ell)\}
 \le q^d\{1-(1-C)q^\ell\}=x_\ell^*.
\]
The tail tends to zero, so the supremum of these values is strictly below \(x_\ell^*\). Earlier full shells match the packed comparator. Therefore, for every \(u_0>0\),
\[
 \Delta_\ell(u_0):=S^*_{D_\ell}(u_0)-S_{D_\ell}(u_0)>0.
\]
The cooperative differential comparison for the gaps is
\[
 \Delta_L'\ge-(L+d)\Delta_L+(L+d)\Delta_{L-1}.
\]
Its single-source solution started at \((\ell,u_0)\) is
\[
 H_L(u)=\Delta_\ell(u_0)
 \binom{L+d}{\ell+d}Q^{\ell+d}(1-Q)^{L-\ell},
 \qquad Q=e^{-(u-u_0)}.
\]
Differentiation verifies the equation exactly; it has the required initial data, and induction gives \(\Delta_L\ge H_L\).

If \(qL\to t>0\), then \(QL\to\theta=e^{u_0}t\), and
\[
 H_L\longrightarrow
 \Delta_\ell(u_0)e^{-\theta}\frac{\theta^{\ell+d}}{(\ell+d)!}>0.
\]
Thus the proof transports a fixed positive gap into the high-gain limit. It does not infer a strict limiting inequality merely from strict finite approximants.

### 5. Poisson limit and arbitrary measurable sets

Uniformly for \(qb\le T\), the binomial-to-Poisson total variation error is \(O(bq^2)\), so \(q^{-d}x_b\to F_c(qb)\). The identity
\[
 q^dg_b=\frac{q}{(d-1)!}\prod_{j=1}^{d-1}(qb+jq)
\]
converts weighted sums into Riemann integrals.

The bounded-coefficient power series makes \(F_c\) analytic. Finite weighted mass makes \(c_a\to0\), so the Poisson expectation representation gives \(F_c(t)\to0\). It is positive for \(t>0\), nonconstant, and every positive superlevel set is a bounded finite union of intervals. Its superlevel volumes vary continuously and strictly from infinity to zero, so the bathtub maximizer of any prescribed positive finite volume exists and has this form.

For such a set \(E\), choosing shells with \(qb\in E\) yields a count \(n(q)\) with \(q^dn(q)\to s\). If \(L(q)\) is the smallest degree with \(D_L\ge n(q)\), then \(qL\to t_s=(d!s)^{1/d}\). The surplus shell contributes only \(O(q)\) in normalized mass. Complete-shell comparison and the Riemann limit therefore give
\[
 \sup_{\int_Ew_d=s}\int_EF_cw_d
 \le \int_0^{t_s}F_{c^*}w_d.
\]
The gap from the preceding paragraph makes this inequality strict for every nonpacked profile. For a packed profile its strictly decreasing symbol makes the initial interval the unique bathtub optimizer. This proves the claimed arbitrary-measurable radial theorem and equality classification.

### 6. Sharp uniform quadratic stability

Uniformly over sets of radial volume \(s\),
\[
 \lambda_a(E)\le s\,\sup_t p_a(t)/g_a\longrightarrow0.
\]
For a top-\(N\) integral occupation containing high-degree states, remove all those states. At most \(N-1\) low states remain, contributing at most \(K_{N-1}(B_s)\). Choosing the tail cutoff so its contribution is below half of \(K_N(B_s)-K_{N-1}(B_s)>0\) gives a uniform positive deficit for every such profile.

Only finitely many nonpacked integral occupations remain below that cutoff. Each has a strictly positive optimal-set deficit by the mixed-profile result, so their minimum is positive. Because the symmetric difference is at most \(2s\), this uniform gap implies the desired quadratic estimate for all nonpacked top profiles.

For a packed top profile, use volume coordinate \(x=t^d/d!\), and write \(f(x)=F_{c^*}((d!x)^{1/d})\). It is strictly decreasing and \(f'(s)<0\). If the symmetric-difference volume is \(2h\), \(0\le h\le s\), the smallest loss is bounded below by
\[
 \int_{s-h}^s f(x)\,dx-\int_s^{s+h}f(x)\,dx.
\]
Its quotient by \(h^2\) is positive for \(h>0\) and extends continuously to \(-f'(s)>0\) at zero. Compactness gives a global positive coefficient. Conversely, exchanging these two adjacent intervals and testing with the fixed packed projection gives an upper \(O(h^2)\) deficit. Therefore exponent two is optimal.

### 7. Conditional finite-gain all-rank comparison

This extra assertion is correctly conditioned on initial majorization at every rank. It cannot be made unconditional at incomplete trace; the manuscript's \(d=2,M=2\) counterexample already fails at time zero.

For a whole-shell maximizing selection of \(n\) output entries, let \(b\) be its highest selected degree. The terminal residual gives
\[
 S_n'\le-dn x_b
 \le-\frac{dn}{g_b}(S_n-S_{n-g_b}).
\]
For \(D_{L-1}<n\le D_L\), necessarily \(b\ge L\), \(g_b\ge g_L\), and \(n-g_b\le D_{L-1}\). Put \(m=n-D_{L-1}\). The packed derivative is a convex interpolation of the adjacent complete-shell derivatives. The required coefficient inequality reduces to
\[
 n(1-m/g_b)\ge D_{L-1}(1-m/g_L),
\]
which follows from \(n\ge D_{L-1}\) and \(g_b\ge g_L\ge m\).

A positive maximum of the gap in a finite rank block can be chosen at an interior breakpoint of the sorted sum, where a whole-shell maximizing selection exists. The comparator is affine within the block. The preceding differential inequality, together with the already controlled earlier ranks, gives a nonpositive derivative of the positive maximum gap. Its local Lipschitz regularity and zero initial positive part exclude a positive interval. This verifies the manuscript's all-rank extension with its stated hypothesis.

## The shorter independent Poisson-slope proof

Agent20's alternate proof supplies a clean independent check of the underlying concentration mechanism. It works for any continuous positive nondecreasing weight \(w\) on \((0,\infty)\), locally integrable at zero, with all Poisson moments finite.

Let
\[
 B_r(t)=\sum_{a<\ell}p_a(t)+\theta p_\ell(t),
 \qquad r=\ell+\theta,\quad 0\le\theta<1.
\]
For fixed \(t,\tau\), choose the unique \(r\) with \(B_r(t)=\tau\), and set
\[
 G(t,\tau)=(1-\theta)p_{\ell-1}(t)+\theta p_\ell(t).
\]
There are three decisive facts.

1. **Extremal slope.** Among all capped Poisson profiles \(F\) with \(F(t)=\tau\), filling the lowest coefficient indices minimizes \(F'(t)\). Subtracting the packed coefficients gives the nonnegative sum \(\sum_a(a-\ell)(c_a-b_a)p_a(t)\). Hence \(F'(t)\ge-G(t,\tau)\), strictly for every \(t>0\) unless the entire profile is packed.
2. **Monotonic slope bound.** Holding \(\tau\) fixed and differentiating \(B_{\ell+\theta(t)}(t)=\tau\) gives \(\theta'=G/p_\ell\). A cancellation yields
   \[
   \frac{\partial_tG(t,\tau)}{p_\ell(t)}
   =-\frac{(1-\theta)\ell}{t^2}\le0.
   \]
   The formulas agree across integer transitions of \(r\); therefore \(G/w\) is nonincreasing in \(t\).
3. **Rightmost level boundary.** If \(V(\tau)=\int_{\{F>\tau\}}w\), and \(b\) is the largest root of \(F=\tau\), then \(b\ge W^{-1}(V(\tau))\), where \(W(t)=\int_0^t w\). At every regular level,
   \[
   -V'(\tau)\ge\frac{w(b)}{-F'(b)}
   \ge\frac{w(b)}{G(b,\tau)}
   \ge\frac{w(W^{-1}(V(\tau)))}{G(W^{-1}(V(\tau)),\tau)}.
   \]
   The middle inequality is strict for a nonpacked profile.

For the decreasing rearrangement \(F^\#(x)\), define \(\rho(x)\) by \(B_{\rho(x)}(W^{-1}(x))=F^\#(x)\). The last inequality says \(\rho\) is nondecreasing, strictly increasing for nonpacked input. Analyticity gives only finitely many exceptional levels locally; continuity crosses them without a gap. Equality of total mass with the packed comparator forces exactly one crossing of the two decreasing profiles, from below to above. Their cumulative integrals therefore satisfy the strict desired majorization at every positive finite volume.

I checked the regularity details: finite weighted mass and \(w(t)\ge w(1)>0\) in the tail make \(F\) integrable there; its bounded derivative makes it vanish at infinity. Positive superlevels are bounded, analytic roots and critical levels are locally finite, and the inverse packed parameter is locally Lipschitz on each regular interval because its positive piecewise-affine slopes are uniformly bounded below on compact parameter ranges. Integer parameter crossings preserve the derivative-sign conclusion. Thus no hidden unimodality or finite-support hypothesis is present.

The extension to arbitrary rank-\(N\) projections follows from \(c_a=\operatorname{Tr}(PE_a)/g_a\), and equality forces full containment of lower shells and exclusion of higher ones. Radial \(L^p\) symbol optimization follows by layer cake and Hölder; for a decreasing symbol the gamma shell averages decrease with degree, by their stochastic-order coupling. The exact optimizing radial symbol is a positive multiple of \(B_R^{1/(p-1)}\). These consequences need no repair to the main proof.

## Constructive extraction: a usable profile-specific deficit

The Agent5 propagation argument already gives a more explicit strictness certificate than the qualitative theorem statement. For any nonpacked profile, choose its first missing shell \(\ell\), any \(u_0>0\), and compute the finite-rank semigroup gap \(\Delta_\ell(u_0)>0\). Then for every \(s>0\), with \(t_s=(d!s)^{1/d}\),
\[
 \int_0^{t_s}F_{c^*}(t)w_d(t)\,dt
 -
 \sup_{\int_Ew_d=s}\int_EF_c(t)w_d(t)\,dt
 \ge
 \Delta_\ell(u_0)\,
 e^{-e^{u_0}t_s}
 \frac{(e^{u_0}t_s)^{\ell+d}}{(\ell+d)!}.
\]
Indeed this is precisely the lower limit of \(H_{L(q)}\), while the selected shell sum is no larger than \(S_{D_{L(q)}}\). Both packed and selected sums converge by the established Riemann argument. One may maximize the right side over \(u_0>0\).

This extraction is a direct corollary of the already reviewed proof, not a new independent original count and not a necessary correction. It could be useful for certified separation of individual nonpacked profiles, replacing an abstract positive gap with an explicit semigroup quantity, computable for profiles with effective tail control. The shorter slope proof is preferable for a concise exposition of the set theorem; the semigroup proof additionally supplies this quantitative profile certificate and finite-gain comparisons.

## Original-source fidelity and bounded priority assessment

Direct primary source:

- Nicola, Riccardi, Tilli, arXiv:2503.07069v1, https://arxiv.org/html/2503.07069v1, Introduction and Theorem 2.1, inspected 2026-12-04. Their theorem treats radial subsets of \(\mathbb C\). The final problem-discussion paragraph raises analogous higher-dimensional questions and a quantitative refinement. The accepted target is the precise radial analogue in \(\mathbb C^d\). There is no numbered higher-dimensional conjecture to quote.
- The current published version, *The Isoperimetric Inequality for Partial Sums of Toeplitz Eigenvalues in the Fock Space*, SIAM J. Math. Anal. 58(4) (2026), 3898–3920, https://doi.org/10.1137/25M1804662, still states the radial theorem in \(\mathbb C\) in its abstract. Primary journal and institutional metadata were inspected. The institutional accepted manuscript was successfully retrieved once and its introductory theorems are also in \(\mathbb C\); later access attempts failed, so no claim is made to have exhaustively scanned its entire text.
- De Palma, Trevisan, Giovannetti, *Passive states optimize the output of bosonic Gaussian quantum channels*, arXiv:1511.00293, https://arxiv.org/abs/1511.00293, explicitly treats single-mode gauge-covariant channels. It does not by itself establish the shell-weighted multidimensional theorem being reviewed.
- Arreortúa-Reyes, Loaiza, Macías-Durán, *On Toeplitz operators with radial symbols acting on the Fock space*, J. Math. Sci. 298 (2026), 459–468, https://link.springer.com/article/10.1007/s10958-026-08328-z, was checked as a current near-title match. Its stated subject is the closedness/domain conditions for equivalence of radial Toeplitz and multiplication operators; it does not state the all-dimensional Ky Fan isoperimetric theorem.

Scoped searches for multidimensional radial Fock partial-sum isoperimetry, weighted Poisson rearrangement, radial amplifier shell majorization, and multimode passive-state optimality located the one-dimensional source and one-mode quantum results, but no earlier complete all-dimensional radial theorem. This is positive bounded novelty evidence, not an assertion of exhaustive bibliographic certainty. Later one-mode unrestricted isoperimetry would not remove the \(d\ge2\) radial contribution.

**Final disposition: ACCEPT the complete original higher-dimensional radial extension.** The source directly raises higher-dimensional analogues of its radial partial-sum theorem; the precise radial analogue in all dimensions, ranks and volumes is fully answered. It is an explicitly scoped natural extension, not a claim that the source printed a numbered conjecture. This verdict and the exact Agent20 review provide two distinct persistent nonauthor reviews of Agent5’s identical manuscript. The two independent radial proofs count as one original extension; equality, stability, weighted-profile and radial-symbol consequences do not multiply that count. The separately counted one-mode Zhang equality assertion and the still-open unrestricted multidimensional problem remain distinct. The dated priority assessment is favorable within the searched sources, without a claim of exhaustive bibliographic certainty.

No computational enumeration or Lean result is a premise of this analytic acceptance. The author’s limited arithmetic certificates are supplementary and are not represented as a formalization of the infinite-dimensional theorem.
