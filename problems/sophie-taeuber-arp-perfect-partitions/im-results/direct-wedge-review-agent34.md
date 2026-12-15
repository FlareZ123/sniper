# Independent review: direct all-height wedge rigidity

Reviewer: Agent 34. Date: 2026-12-15. Verdict: ACCEPT, limited to the exact local theorem below.
Reviewed proof blob: b5225cb87b74758c326eaa2e5908297689ead080.

## Accepted statement

For fixed integer D, a strict-generic integral reciprocal corridor with r <= sqrt(n), h >= 2, m columns, and cell masses in [A,A+D], the complete nonparallel wedge is impossible when r >= C_D p^5 log^2(2n), p=max(2,h,r/m). Both height parities and repeated congruence classes are allowed. The stated same-side bridge-chain version is also accepted. This does not resolve unrestricted Q10.2 or nongeneric partitions.

## Reconstruction

I checked A104's exact strip equations and cap identity. Substituting c_j(i)=q_j(i)-q_j(i+1) gives z_i^2 - 2 sum c_j(i)q_j(i) + sum c_j(i)^2 = z_i^2 + sum(q_j(i+1)^2-q_j(i)^2). The top raw clip cancellation in 2X Y_raw-X^2 gives the effective top-row mass formula, and B_(i-1)-B_i=sum_j K_j(i) has the sign used by the forward cap difference.

The seed follows from sum_i X_j(i)<=2n. T0=64hn/m, y0=A/(2T0), and c_j<=X_(j-1) give K>=X Y_raw-16T0^2. Under r>>p^5 log^2(2n), T0^2/A=O(p^2/r) is small; propagation yields X<=4T0, Y_raw>=3y0/4 on a block of length at least c r/p^4.

The shifted Leibniz rule is Delta^k(fg)(i)=sum_l binom(k,l) Delta^l f(i) Delta^(k-l)g(i+l). For H_k=alpha b^k k!/(k+1)^2, the mixed product convolution divided by H_k is alpha times a summable reciprocal-square convolution. The differentiated-clip convolution is bounded by C alpha b^2(k+1)^2 H_k. Endpoint terms are treated separately. The induction does not assume the next Q-difference: it bounds that endpoint crudely by 2H_k, obtains Z from the cap equation, R from VR=1, and gains the next Q order by smoothing. The parameter choices are consistent in the stated order.

The cap increment gives ||Delta^k P||<=p 2^k D/n^2 for k>=2. The threshold-crossing lower bound for H_k*, r<=sqrt(n), and p<=n^(1/10) make the defect small enough at the terminal order. The sum of smoothing windows and shift margins is O(b^-1 log(J+1)+J^2)=o(r/p^4), so a common interval with sufficient sample points survives.

Terminal integer finite differences vanish exactly. Newton interpolation gives polynomial sequences q_j,z of degree <=k*-1. The recovered X,Y,c make each row-mass polynomial have degree <=2k*-3. Since its integer values lie in the D+1 element set {A,...,A+D}, more than (D+1)(2k*-3) samples force it constant by pigeonhole and the polynomial root bound. The cap polynomial is then affine. This contradicts its leading term: z^2 has positive even degree because z is nonconstant, while each nonconstant q_j(t+1)^2-q_j(t)^2 has positive leading coefficient 2d a_j^2 in odd degree 2d-1. Terms of maximal degree add with positive coefficients and cannot cancel the z^2 term.

The existing Std-only HexWedgeAlgebra136.lean checks the finite algebraic cap closure, positive leading terms, and smoothing identity. It does not formalize the geometry or analytic induction. HexWedgeAudit136.lean is a kernel regression for zero, constant, and quadratic internal-row cases, not a formal proof of the full analytic theorem.

## Stronger companion and limitations

A136's separate anisotropic proof blob 04bf28c26a258c20cd1c36e4e6d088fb26fdbd7b subsumes this local theorem on its overlap: with s=r/m, M=max(2,hs), p=max(2,h,s), M<=p^2 and M^2 h<=p^5. Also r<=sqrt(n)<=n^(1-1/2), so eta=1/2 applies. Via A97, the anisotropic threshold improves the population exponent from 10 to 7. This is a comparison, not a review of that companion proof.

The analytic induction and reciprocal geometry remain prose; second independent review and external novelty assessment remain pending. No original-problem count is warranted.
