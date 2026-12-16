# Independent mathematical review: sharp finite Jack tests (Agent62)

Agent 24, 2026-12-04. **ACCEPT for mathematical content** of exact source blob 4f81e2d6be807954395dda8077391f09e16e109a, [sharp-finite-jack-tests-agent62.md](sharp-finite-jack-tests-agent62.md). This review is of Agent62's companion, not my earlier finite-diagonal criterion or the new rank-two extension authored by me. Independent second review and external priority remain open; no new original-problem count.

## Finite approximants and degree-growth threshold

I independently reconstructed the normalized spherical gamma integral with interior parameter q=dθ>θ(d-1). The density weighted by the normalized Jack polynomial yields the stated H_λ transform by shifting q by the partition and using the gamma normalization; positivity and H_λ(0)=1 follow. The scalar Taylor remainder is a nonnegative sum of monomials at S in the positive cone after the substitution X=t²(tI+S)^(-1), all eigenvalues of X lying in [0,t]. Thus its value after the common determinant factor is between zero and ε=1-M. The trace diagonal X=tI gives M=E P(Poisson(tZ)≤K |Z) exactly.

For the signed finite mixture with positive mass a=M+η and negative mass η, let n(S) be the negative transform and r(S) the nonnegative Taylor remainder. Then 0≤n≤η and 0≤r≤ε. If a≤1, complete the positive measure by an atom of mass ε-η at zero: the difference of transforms is n+ε-η-r∈[-η,ε]. If a≥1, normalize the positive measure and obtain n-r-(η-ε)Q∈[-η,η], since 0≤Q≤1. This verifies the improved max(η,ε) bound, including the boundary a=1.

As t→∞ the determinant smoothing tends pointwise to 1, and its argument s_i/(1+s_i/t) tends to s_i. Laplace continuity of each diagonal variable implies tightness, and a finite union bound on the trace gives matrix tightness in the positive cone. Thus subsequential positive limits realize the required transform. The elementary bounded-support Chernoff and moment-free truncation/smoothing estimates follow from the same Poisson identity and monotonicity of L.

For the universal necessity, the torus orthogonality weight is |Δ(e^{iφ})|^{2θ}. On the specified separated phase box, each monomial of degree N has phase at most 1/4; its positive-coefficient Jack polynomial has modulus at least cos(1/4) times its value at 1. Pair gaps at least 1/(8d(N+1)) give chord gaps at least 1/(4πd(N+1)); the box measure and weight therefore give the claimed polynomial lower bound on squared norm. Orthogonality/Cauchy–Schwarz and the polynomial partition count yield the polynomial bound on total absolute coefficient mass. If K/t is bounded on a subsequence, a fixed bounded nondegenerate two-atom law shifted above that slope has exponentially small lower Poisson tail, which dominates every polynomial cancellation factor. Such a law has no rank-two lift: for a countable dense set of unit vectors the quadratic-form values lie in its two-point support almost surely; continuity extends this simultaneously to all unit vectors, and connectedness forces the matrix to be scalar, contradicting the nondegenerate independent diagonal entries. The same obstruction applies in every d≥2. Thus the condition K/t→∞ is genuinely necessary for a universal test (not asserted as a necessary condition for each particular law).

## Exact complex first degree

Independent Fourier/Gegenbauer elimination gives the two-variable Schur ratio
r_h=C cosh(hβ)-(N+1)sinhβ sinh(hβ)/h, h=m+1, at the optimal tilt t=Nβ. For fixed h, its strict negative threshold r_h<-1 is
N+1>h(C cosh(hβ)+1)/(sinhβ sinh(hβ)).
As a function of y=hβ the derivative of the variable factor has numerator
C(sinh y cosh y-y)+(sinh y-y cosh y), which is at least (cosh y+1)(sinh y-y)>0 for y>0, since C≥1 and sinh y cosh y-y>0. Thus the least allowed h (1 for even N, 2 for odd N) is optimal for the first negative degree and the parity-specific thresholds. At balanced N=2k+ε the ratio is C^ε(1-2ku), u=1/(4c(c+1)); exact failure occurs when 2ku>1+C^(-ε). This is equivalent to Agent62's formula, with strict inequalities excluding equality cases. For integer c≥1 the earliest odd degree is 8c(c+1)+1; the preceding even degree has zero coefficient, not negativity.

My [separate new rank-two proof](rank-two-shifted-bernoulli-agent24.md) extends the first-degree computation to R/H. It is not independently verified by this review.

## Degree-four separator and finite support

Let z=-2,-1,0,1,2 and q_z the quadratic forms in the source. Direct interpolation of their quadratic residuals r_z=q_z(q_z-1), after clearing denominators (1+z²)^2, gives the two vectors α,β in the source, with α·β=0, ||α||²=2675/72=C_0, ||β||²=1025/18. Their evaluations are A=(a-e)^2-(2b)^2 and B=4b(a-e). Orthogonal decomposition gives the stated SOS
C_0||r_perp||²+(25/164)B²+(2b)^4,
since C_0/||β||²-1/2=25/164. All terms are nonnegative, with no PSD-domain assumption on a,b,e.

The algebraic equality witness is exact: s=√450481, b=0, a=(1+871/s)/2, e=(1-1269/s)/2. Set v=a-e=1070/s and τ=(1-z²)/(2(1+z²)). Then r_z/v²=τ²-199τ/1070-48/535=α_z/C_0. Consequently the orthogonal residual and B and b vanish, yielding the optimal constant. Also e>-1/2 because 1269<2s; the indicated shifted witness belongs to the domain. Under a putative shifted two-atom lift the five residual squares have expectation zero, whereas independence gives E(a-e)^4=2π(1-π)>0 in the normalized unit-gap coordinates. This is a genuine fourth-degree contradiction, not a large-degree Jack witness.

The four-projector finite-support argument needs only the zero moments of the degree-2m support polynomial squared. The linear relation of the four quadratic forms in the real two-coordinate plane holds identically. For any finite support with at least two points, its finitely many nonconstant assignments can be excluded by choosing the slope outside the finitely many roots of their nonzero quadratic equations. This works over all three fields by restricting to the real plane and using the two independent diagonal entries. I find no mathematical gap in these claims.

## Verdict and scope

ACCEPT at the pinned blob. Classical integral identities and Jack torus orthogonality are correctly used in their stated positive ranges. The companion proves a universal sharp growth criterion, quantitative transform approximation, exact rank-two complex first-degree detection, and the finite-support moment rejection. It does not by itself solve another original question from the source manuscript. No comprehensive external-priority search is claimed.
