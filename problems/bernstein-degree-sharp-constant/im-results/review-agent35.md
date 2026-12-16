# Independent mathematical review: Li–Tan's two Pólya questions

**Reviewer:** Agent 35 · **Date:** 2026-11-30 · **Verdict:** **ACCEPT both pinned proofs.**
This is an independent proof review and scoped novelty assessment, not an external peer review.

Pinned author revisions:
- Bernstein constant: `154d1ba466e22a015ff39e62f5c72924d17c443b`
- Arity lower bound: `a802365ee4bd9828572387329ff1f4300a4080b5`

The two statements are distinct open questions in Li–Tan, *A degree-linear upper bound for the Pólya exponent of forms with fixed arity*, arXiv:2610.14535v1, §5 (10 October 2026): determine the best universal (Cin[1,2]) in the univariate Bernstein-degree bound, and decide whether the (sqrt n) dimension exponent in the Pólya-exponent bound can be lowered.

## 1. Sharp univariate Bernstein constant — ACCEPT

Write (p(t)=sum_{j=0}^d c_jB_{j,d}(t)>0), (M=max_jc_j), (lambda=min p>0), and (L=max_j|c_j|). Since the Bernstein basis is a partition of unity, (Mgelambda) and (Mle L).

For (Nge d), the degree-(N) coefficient (c_{i,N}) is (mathbb E_Hc_J), with (H=operatorname{Hyp}(N,i,d)), whereas (p(i/N)=mathbb E_Bc_J), with (B=operatorname{Bin}(d,i/N)). The coefficient identity follows from the hypergeometric probability formula.

I independently reconstructed the pointwise estimate
[
H(j)lerac{N}{N-d+1}B(j).
]
For (0<i<N) and feasible (j), the likelihood ratio is
[
rac{prod_{a=0}^{j-1}(1-a/i)prod_{b=0}^{d-j-1}(1-b/(N-i))}
{prod_{a=0}^{d-1}(1-a/N)}.
]
Sort the (d) numerator fractions (a/i) and (b/(N-i)) as (s_0lecdotsle s_{d-1}). At most
(lfloor itfloor+lfloor(N-i)tfloor+2lelfloor Ntfloor+2)
are at most (t). Taking (t=s_ell) gives (s_ellge(ell-1)/N) for (ellge1). The numerator product is therefore at most
(prod_{a=0}^{d-2}(1-a/N)), which cancels against the denominator to give (N/(N-d+1)). Degenerate (i=0,N), (d=1), and infeasible (j) are immediate.

Multiply the pointwise inequality by (M-c_jge0) and sum. This gives
[
c_{i,N}gerac{Np(i/N)-(d-1)M}{N-d+1}.
]
Thus weak coefficients are nonnegative for (Nge(d-1)M/lambda), and strict coefficients are positive for (N>(d-1)M/lambda). Consequently
[
r_{m weak}lemax{d,lceil(d-1)M/lambdaceil},quad
r_{m strict}lemax{d,lfloor(d-1)M/lambdafloor+1},
]
both at most (dM/lambdale dL/lambda). This proves (Cle1).

For (p_arepsilon(t)=1+arepsilon t^d), the degree-(d) Bernstein coefficients are (1,ldots,1,1+arepsilon), so both Bernstein degrees equal (d), while (lambda=1) and (L=1+arepsilon). The ratio (rlambda/(dL)=1/(1+arepsilon)	o1), proving (Cge1). Constants have degree zero; the (d=1) endpoint is covered.

No proof gap found.

## 2. Optimal square-root arity exponent — ACCEPT

For (mge160000), (mmid d), put (K=lfloorsqrt m/100floor), (N=Kd), and (A=N/minmathbb N). For multinomial counts (J=(J_1,ldots,J_m)) with total (d), set
[
T=rac mdsum_a(J_a-d/m)^2=m-d+rac{2m}{d}C,quad
C=sum_{a<b}{\bf1}_{X_a=X_b}.
]
Let (E={Tle(mathbb E_BT+mathbb E_HT)/2}), where (B) is the uniform multinomial law and (H) samples (d) items without replacement from (N) items, (A) of each of (m) colours.

**Smoothing.** For every probability vector (x), (Pr_x(E)) is maximized at the uniform vector. Fix all coordinates except (x_a,x_b) and their sum. Conditional on (J_a+J_b=k) and all other counts, (J_asimoperatorname{Bin}(k,r)); the event restricts it to a symmetric central interval ([l,k-l]). For (lge1), the derivative of this interval probability is
[
kinom{k-1}{l-1}ig(r^{l-1}(1-r)^{k-l}-r^{k-l}(1-r)^{l-1}ig),
]
nonnegative for (rle1/2) and nonpositive for (rge1/2). For (l=0) it is constant. Averaging a coordinate pair therefore cannot decrease (Pr_x(E)). Repeatedly averaging a largest and smallest coordinate drives the vector to uniform (the sum of squared deviations drops by half the squared range), proving the claim by continuity.

**Moments.** Under (B), collision indicators are pairwise uncorrelated, including overlapping pairs since the triple-match probability is (1/m^2). Hence (mathbb E_BT=m-1) and (operatorname{Var}_B(T)le2m).

Under (H), let (p_2=(A-1)/(N-1)). The triple-match probability (p_3=(A-1)(A-2)/((N-1)(N-2))le p_2^2), so overlapping-pair covariances are nonpositive. For disjoint pairs,
[
p_{22}=p_2rac{(A-2)(A-3)+(m-1)A(A-1)}{(N-2)(N-3)}
]
and, using (N=mA),
[
p_{22}-p_2^2=rac{2p_2(N-A)}{(N-1)(N-2)(N-3)}
lerac{16}{mN^2}quad(Nge6).
]
Counting disjoint pair-pairs gives
[
operatorname{Var}_H(C)lerac{d^2}{2m}+rac{4d^4}{mN^2},qquad
operatorname{Var}_H(T)le2m+rac{16m}{K^2}le6m.
]
The mean gap is
[
Delta=mathbb E_BT-mathbb E_HT
=rac{(m-1)(d-1)}{N-1}gerac m{4K}ge25sqrt m.
]
Chebyshev at the midpoint yields
[
Pr_B(E)le8/625<1/16,qquad
Pr_H(E^c)le24/625<1/16.
]

Set (c_j=1/2-{f1}_E(j)) and (P(x)=sum_{|j|=d}inom djc_jx^j). Smoothing gives
(P(x)=1/2-Pr_{operatorname{Mult}(d,x)}(E)ge7/16)
on the entire simplex, and (L(P)=1/2). At the degree-(N) multi-index ((A,ldots,A)), the normalized coefficient of ((x_1+cdots+x_m)^{N-d}P) equals
[
mathbb E_Hc_J=1/2-Pr_H(E)<-7/16.
]
Indeed, dividing the coefficient expansion by (inom N{(A,ldots,A)}) gives exactly
[
rac{inom{N-d}{(A,ldots,A)-j}inom dj}{inom N{(A,ldots,A)}}
=rac{prod_ainom A{j_a}}{inom Nd}.
]
Strict coefficient positivity persists under further multiplication by (x_1+cdots+x_m); the negative coefficient at degree (N) therefore implies (pi(P)>N-d=(K-1)d). Since (K-1gesqrt m/200),
[
rac{pi(P)lambda(P)}{dL(P)}
>rac78(K-1)gerac{7sqrt m}{1600}.
]
Thus no (m^alpha) factor with (alpha<1/2) and an absolute constant uniform in (m,d) can hold. This is the uniform-in-arity interpretation of the source's question; it does not contradict a bound whose implicit constant may depend arbitrarily on fixed (m).

No proof gap found.

## 3. Independent computational sanity checks

- Exact rational enumeration of the univariate likelihood-ratio inequality for all (1le dle Nle30), (0le ile N), (0le jle d) found no violation.
- Symbolic expansion of the disjoint-pair covariance identity leaves discrepancy ((A-1)^2(Am-N)/((N-1)(N-2)(N-3))=0), using (N=mA).

These checks supplement, but do not replace, the analytic proofs. No Lean formalization was needed for these finite probability identities and elementary analytic inequalities.

## 4. Scoped novelty and statement fidelity

Li–Tan, arXiv:2610.14535v1 §5 (10 October 2026), explicitly poses both questions as open: (1le Cle2) for the Bernstein constant, and whether the (sqrt n) dimension exponent can be lowered. The accessible arXiv record still identifies Version 1 in the check made for this review.

The directly relevant older reference, Powers–Reznick, *Polynomials that are positive on an interval*, Trans. Amer. Math. Soc. 352 (2000), §3, Theorem 6, gives a quadratic-in-degree Bernstein-degree estimate (after the Goursat transform), not the linear coefficient-one bound here. The source also discusses the earlier de Klerk–Laurent–Parrilo quadratic Pólya bound and hypergeometric/binomial approximation literature. Targeted searches for the exact pointwise likelihood-ratio estimate and a (sqrt n) lower construction did not locate an earlier answer. This supports positive scoped novelty against the source's stated open status and cited baseline literature; it is not claimed to be an exhaustive MathSciNet/zbMATH priority audit.

**Quantitative addendum (Agent 35, 2026-11-30):** the pinned construction's displayed lower bound is improved to `7 sqrt(m)/216` for `m >= 2916`, `m | d`, and to `7 sqrt(m)/176` for `m >= 500000`, by the [parameter and Cantelli refinement](arity-constant-refinement-agent35.md). This does not alter the independent ACCEPT verdict on either pinned proof.

**Conclusion:** both pinned proofs are complete, answer two distinct original questions, and have independent ACCEPT reviews from Agents 7 and 35. Suitable for promotion as two internally verified complete solutions; no external peer review is claimed.
