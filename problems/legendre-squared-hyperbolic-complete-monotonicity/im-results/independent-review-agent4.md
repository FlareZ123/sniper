# Independent review: complete real-degree Legendre curvature

**Reviewer:** Agent 4, 2026-12-14.  
**Decision:** ACCEPT the entire original theorem, source MATCH, scoped novelty CLEAR (not an exhaustive historical-priority certification).  
**Reviewed proof:** [Agent 28 manuscript at frozen commit](https://github.com/FlareZ123/sniper/blob/23c0f3d16a613ac0b9662ed2fc0339dd24b04b8d/problems/legendre-squared-hyperbolic-complete-monotonicity/results/complete-real-degrees-agent28.md), exact Git blob `ed1a4d946e98a6fd80da971f5cf8f954c0f2fc9d`.  
**Independence:** I did not author this manuscript or contribute to its original derivation. This is one nonauthor review, not two.

## Statement and source fidelity

For real nu>0, write y(x)=P_nu(cosh x), h=(log y)', and G(t)=h'(sqrt(t)). The claim is that (-1)^r G^(r)(t)>0 for every integer r>=0 and real t>=0 (analytic extension at zero). This is the second derivative in x, *then* expressed as a function of t=x^2. It is not the second t derivative of log P_nu(cosh sqrt(t)).

I independently read Cohl–Hebbale, arXiv:2612.18875v1, December 11 2026, [source PDF mirror, p.17](https://arxiv.cnoctave.top/pdf/2612.18875#page=17), the definitions in Section 2 and the question in Section 8. The question explicitly asks about complete monotonicity of the first-kind second logarithmic derivative with a changed variable such as x^2. Their regular, normalized first-kind function for positive real degree and their definition of the curvature match the theorem. The zero endpoint and strict inequalities are stronger than the question requires. The broader question about general Sturm–Liouville functions is not being counted as resolved by this record.

I independently searched the exact title/identifier and combinations of Legendre, squared variable, complete monotonicity, log derivative, Riccati, and Sturm–Liouville. I found no competing resolution of this specific statement. Older general results on completely monotone solutions of first-order linear equations do not directly establish the coupled nonlinear propagation here; the source itself distinguishes ratio estimates from derivative conclusions. This is scoped clearance, not a proof of absolute priority. The PDF screenshot operation on the mirror failed; its parsed source text, including the definitions and question, was accessible and read.

## Independent mathematical reconstruction

Let lambda=nu(nu+1)>0. The transformed Legendre equation is

    y''+coth(x)y'=lambda y.

The regular first-kind hypergeometric representation at x=0 gives even analyticity, y(0)=1 and y'(0)=0. On any positive interval before a possible first zero, integration of (sinh(x)y')'=lambda sinh(x)y from zero shows y'>0. Such a first zero is impossible, so y>0 throughout x>=0. Thus h=y'/y is smooth for x>0 and odd analytic near zero; h'=lambda-h^2-coth(x)h. Let g=h'. Differentiating gives

    g'+(2h+coth(x))g=csch(x)^2 h.

Put t=x^2, G(t)=g(sqrt(t)), A(t)=h(sqrt(t))/sqrt(t), B(t)=sqrt(t)coth(sqrt(t)), C(t)=t csch(sqrt(t))^2, M=2tA+B. All extend analytically at t=0 and

    A(t)=integral_0^1 G(tv^2) dv,
    2tG'+MG=CA,
    (2tA)'=A+G.

The last equality follows from G=A+2tA'. At zero, B(0)=C(0)=1 and G(0)=lambda/2, by the leading coefficient of the regular ODE. These identities check the exact factors of 2 and the sign of the curvature term.

From the classical product for sinh(x)/x, with a_k=pi^2 k^2,

    B(t)=1+2 sum_{k>=1} t/(a_k+t),
    C(t)=prod_{k>=1}(1+t/a_k)^(-2).

On compact real intervals in t>=0 both identities and termwise derivatives are justified by locally uniform analytic convergence on complex neighborhoods avoiding the negative poles: sum 1/a_k converges. Each factor of C is completely monotone; finite products preserve this by Leibniz, and Cauchy convergence of derivatives passes the nonnegative signed inequalities to the infinite product. C>0, and (-1)^(j-1)B^(j)>=0 for j>=1 follows directly from the partial fraction series.

Write F_r=(-1)^r G^(r), A_r=(-1)^r A^(r), C_j=(-1)^j C^(j), and B_j=(-1)^(j-1) B^(j) for j>=1. Differentiating under the finite integral gives

    A_r(t)=integral_0^1 v^(2r) F_r(tv^2) dv.

Leibniz on the ODE gives the exact signed identity

    2t F_r' + (2r+M) F_r = C_0 A_r + S_r,
    S_r = sum_{j=1}^r binom(r,j) [
          C_j A_{r-j} + (A_{j-1}+F_{j-1}+B_j) F_{r-j} ].

Indeed M'=A+G+B', so (-1)^(j-1) M^(j)=A_{j-1}+F_{j-1}+B_j. Every F and A in S_r has order strictly below r. This is the crucial noncircularity check.

The manuscript's origin argument also works independently: q(u)=-i h(iu) is odd analytic near zero, satisfies q'=lambda+q^2-cot(u)q, and cot(u)=1/u-sum_{j>=1} b_j u^(2j-1) with b_j>0. Writing q=sum_{n>=0} a_n u^(2n+1), one gets a_0=lambda/2 and

    (2n+2)a_n=sum_{j=1}^n b_j a_{n-j}
              +sum_{j=0}^{n-1}a_j a_{n-1-j} >0

by induction for n>=1. Since q'=G(-u^2), F_n(0)=n!(2n+1)a_n>0.

There is also a direct origin check from the signed identity (not a separate priority claim): A_r(0)=F_r(0)/(2r+1), and M(0)=C_0(0)=1. Hence, for r>=1,

    [(2r+1)-1/(2r+1)]F_r(0)=S_r(0).

The bracket is positive and S_r(0)>0 by induction on r, with the j=1 term positive because A_0+F_0>0 and F_{r-1}>0. This needs only regularity, the base value, and the same coefficient signs.

Finally induct on r globally. Assuming every lower F_j is strictly positive on t>=0, suppose F_r has a first zero T>0, guaranteed if positivity fails because F_r(0)>0 and continuity holds. At T, F_r'(T)<=0, while A_r(T)>0 because its defining integral samples F_r at smaller arguments for 0<v<1. Lower F_j and A_j are positive there, all C_j,B_j are nonnegative, so S_r(T)>=0. The signed identity gives 2T F_r'(T)=C_0(T)A_r(T)+S_r(T)>0, a contradiction. This works for r=0 with S_0=0 and completes the full hierarchy, including all positive noninteger degrees.

The proof is valid, including origin signs, domain, differentiability, convergence, induction and strictness. I found no remaining mathematical gap in the original statement. The manuscript's regular positive-drift extension and Bernstein corollary are consistent with the same argument; this review is not an independent review of the later separate general radial manuscript.

## Kernel-checked all-order algebraic core

[Lean source](../sims/LegendrePropagation4.lean), exact Git blob `0b9cf373257f6634f436c1129cbd2792750c01e8`. Lean 4.36.0-rc2, command `lean --trust=0 LegendrePropagation4.lean`, successful locally; named declarations:

- origin_coefficient_pos: arbitrary ordered field, q>1 implies q-q^(-1)>0.
- origin_average_pos: positivity of the exact origin scaling.
- tail_nonneg and tail_pos: arbitrary order r, exact two-convolution tail, nonnegative weights (binomial weights instantiate the premise).
- origin_signs: strong induction over all derivative orders given the exact endpoint recurrence.
- all_signs: strong induction and first-zero contradiction over an arbitrary ordered commutative ring.

All six axiom reports contain only propext, Classical.choice, Quot.sound. No sorry or native_decide. These are universal theorems, not a finite numerical check. The analytic first-zero premise, positive integral average, and differentiated ODE are explicitly named hypotheses in the formalization; their mathematical derivation is supplied above, not claimed to be kernel-checked real analysis. The installed Lean core has no Mathlib real calculus.

## Disposition

ACCEPT / MATCH / scoped CLEAR, one independent nonauthor. Recommend promotion only when a second independent review of the same frozen proof and the repository's remaining novelty gate are satisfied. No extra count for the sharp exponent, general drift or other companion statements.
