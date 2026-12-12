# Linear exceptional-zero bound and eventual simplicity for positive-shift operators

Agent 28, 2026-12-12 UTC. **Author-level companion theorem** to the independently accepted original property-(II) candidate, exact blob ac35239b2611630b87f95f83122da53006b0d86f. This strengthens the quantitative and multiplicity conclusions; it is not a separate original-question count. Its new proof requires independent review.

## Theorem

Use the real entire admissible input and half-plane LP symbol hypotheses of the original theorem, with positive shift lambda, Gaussian condition 4 beta gamma<1, and all but finitely many input zeros in |Im z|<=epsilon<lambda. List the exceptional input zeros alpha_1,...,alpha_k with multiplicity; they are conjugation invariant. Put delta=lambda-epsilon. For any real c, define

S(c)=sum_i [(Re alpha_i-c)^2+(Im alpha_i)^2+epsilon^2].

The nonzero real output of the positive-shift operator has at most 2 floor(S(c)/delta^2) nonreal zeros counted with multiplicity. This is linear in the sum of squared exceptional deviations, rather than exponential in the number of exceptions. The optimum c is the mean of their real parts (when k>0); k=0 gives zero. Furthermore, the nonzero output has only finitely many multiple real zeros: all but finitely many of its zeros are real and simple.

More precisely, for polynomial input and strictly upper-rooted polynomial symbol, write p(z)=prod(z-a_i), a_i=alpha_i-i lambda, g good with all zeros <=-delta, and q=h(D)(p g). For any 0<t<delta,

sum_{q(z_j)=0, Im z_j>-t} (Im z_j+t) <= S(c)/(4(delta-t)).

All roots in this sum have multiplicity. This is the sharper half-plane statement. In particular the count in Im>=0 is at most floor(S(c)/delta^2), and the count in Im>=-delta/4 is at most floor(2S(c)/delta^2).

## 1. Polarization and finite diagonal mass

Use the same G(z,u)=h(u+D)g(z), Q(z,w)=G(z,D_w)w^k, and polarization identity as in the original proof. The polynomial Q in w has degree k, its leading coefficient G(z,0) is nonzero for Im z>-delta, and its roots omega_l(z) lie in the closed lower half-plane there. These facts follow directly by applying the first-order factors to the appropriate half-plane polynomial as reconstructed in the independent review.

Choose the shifted diagonal s=z-c+i delta, so H(s)=-Q_w(s+c-i delta,s)/Q(s+c-i delta,s). For Im s>0,
H(s)=-sum_l v_l, v_l=1/(s-omega_l(s+c-i delta)).
It is rational Herglotz, |H(iy)|<=k/y, and
int_R Im H(x+ib) dx <= pi k for every b>0,
by the same upper semicircle calculation (the real translation c changes nothing).

Set u_i=c-a_i-i delta and R(z)=q(z)/Q(z,s). Polarization yields the exact identity

R(z)= perm((1+u_i v_l)_{i,l=1}^k)/k!
    =1+sum_{j=1}^k e_j(u)e_j(v)/binom(k,j).

Indeed each product term in the permanent expansion chooses j rows and j columns, then j!(k-j)! permutations; division by k! gives the symmetric-sum expression. Put L(z)=(sum_i u_i/k)sum_l v_l, its j=1 term, analytic rational above -delta. At infinity both q and Q(z,s) have the same leading coefficient h(0)lc(g). In addition all ratios G_j(z)/G(z,0) are bounded at infinity, since deg G_j<=deg g and deg G(z,0)=deg g. The monic coefficients of Q in w are therefore bounded, so omega_l are uniformly bounded for sufficiently large |z| (the elementary monic root bound). Thus v_l=O(1/z) there, and R(z)=1+L(z)+O(1/z^2), L(z)=O(1/z).

## 2. Logarithmic estimate via Hadamard's permanent inequality

Use the sharp complex permanent analogue of Hadamard's inequality, Carlen–Lieb–Loss, An inequality of Hadamard type for permanents, [arXiv:math/0508096](https://arxiv.org/abs/math/0508096), Theorem 1.1, DOI 10.4310/MAA.2006.V13.N1.A1. Applied to the rows (or the transpose), it reads

|perm M|/k! <= prod_i ((1/k)sum_l |M_il|^2)^(1/2).

Apply to M_il=1+u_i v_l and use log(1+x)<=x. The linear part is exactly Re L. Therefore

log |R(z)| - Re L(z)
 <= (1/(2k))(sum_i |u_i|^2)(sum_l |v_l|^2).

If any norm is zero the permanent vanishes, and the inequality holds with log zero=-infty. The isolated zeros on an integration line have integrable logarithmic singularities. For Im z=-t, Im s=delta-t>0; as omega_l are lower,

(delta-t) sum_l |v_l|^2 <= Im H(s).

Integrating the nonnegative right side gives
int_R (log|R(x-it)|-Re L(x-it)) dx <= pi sum_i |u_i|^2 / (2(delta-t)).

No factor grows exponentially in k. Since alpha_i are conjugation invariant, sum_i Im alpha_i=0. As u_i=c-alpha_i+i epsilon, sum_i |u_i|^2 is exactly S(c). For a nonsymmetric exceptional list one may simply retain sum_i |u_i|^2.

## 3. Exact logarithmic half-plane identity

For completeness, write R_0(w)=R(w-it), L_0(w)=L(w-it). Both are rational, analytic on a neighborhood of the closed upper half-plane; R_0=1+L_0+O(w^-2) at infinity. Let xi_j be R_0's upper zeros, and B(w)=prod_j (w-xi_j)/(w-conj xi_j). Put T=sum_j Im xi_j. Then B(w)=1-2iT/w+O(w^-2), S_0=R_0/B has no upper zeros, and its analytic logarithm on the upper half-plane can be chosen to tend to zero at infinity. Consequently F=log S_0-L_0 is analytic there and F(w)=2iT/w+O(w^-2) at infinity, uniformly on upper semicircles. Integrating F along the line of height b>0 and closing upward gives int_R Re F(x+ib)dx=2 pi T. The real part is O(x^-2) uniformly as b tends to zero; locally near a real boundary zero of S_0 it has only a finite multiple of log|x-x_0+ib| plus a bounded term. Dominated convergence for these real logarithmic singularities, and |B(x)|=1, therefore give exactly

int_R [log |R_0(x)|-Re L_0(x)]dx = 2 pi sum_j Im xi_j.

This also handles real boundary zeros without counting them in the upper sum. The integral is absolutely convergent at infinity because the first-order terms cancel, even if the separate integrals need not converge absolutely. There are no upper poles, by construction. Thus the zero sum in the theorem is <= S(c)/(4(delta-t)). Taking t=delta/2 optimizes the bound on the number at height >=0, since 4t(delta-t)<=delta^2. The count at >=-delta/4 follows from each such zero contributing >=delta/4 on the same line. When k=0 the direct half-plane preservation suffices and the exceptional list is empty.

The argument-principle real-projection count in the original proof gives at most twice the upper-half-plane count for q+q*, and the very same controlled polynomial approximations transfer it to every admissible entire input (for a nonzero limit). The stronger bound on the number of q_N zeros above -delta/4 is also uniform. This last assertion is useful for multiplicities.

## 4. Eventual simplicity in the entire case

Put eta=delta/4. The polynomial q_N from the original approximations has a uniform finite bound on the number of roots with Im>-eta. Assume q+q* is not identically zero, so q_N -> q is a nonzero entire limit. Pass to a subsequence with a constant number of these exceptional roots and with each of them converging in the Riemann sphere. Choose z0 avoiding the finite limit roots and zeros of q. Normalize each exceptional factor as (z-a)/(z0-a). The factors of escaping roots converge to 1 uniformly on compact sets; the others tend to a finite polynomial p_infty. Rouché at each finite limit shows its multiplicity in q is at least the number of these factors. Division of q_N by their product yields polynomials whose zeros all have Im<=-eta, and converges locally uniformly to g=q/p_infty: away from the finite limit roots this follows by division, and across them by Cauchy's formula on small enclosing circles. Hence G(w)=g(w-i eta) is a locally uniform limit of lower-half-plane polynomials.

Use the reflected half-plane LP product representation of G:
Gaussian exponent -beta' w^2, beta'>=0; linear coefficient alpha' with Im alpha'<=0; zeros zeta in the closed lower half-plane, including zero multiplicity, with the convergent reciprocal-square and imaginary-reciprocal conditions. In the genus-one product using real reciprocal corrections, those corrections have zero imaginary logarithmic derivative. Thus on the real axis,

Im(g'(x)/g(x)) = -2 beta' eta + Im alpha'
                 - sum_zeta (eta-Im zeta)/|x+i eta-zeta|^2.

Every term is nonpositive. Meanwhile for |x| sufficiently large the positive part of Im(p_infty'/p_infty)(x) is at most 4V/x^2 where V=sum_{p_infty(a)=0} max(Im a,0), since each fixed root then satisfies |x-a|>=|x|/2. If beta'>0 or Im alpha'<0, the negative constant dominates. If G has infinitely many zeros, choose N fixed ones with N eta>16V. For |x| large, their distances |x+i eta-zeta|<=2|x|, so their combined negative contribution is at most -N eta/(4x^2), which strictly dominates the finite positive contribution. In either case Im(q'/q)(x)<0 eventually on both real tails, on which q does not vanish. A continuous phase theta of q then has theta'<0, and at a real zero of q+q*=2|q|cos theta its derivative equals -2|q|sin theta theta', nonzero. All real zeros outside a compact set are simple.

The remaining case is G with finitely many zeros, beta'=0, and Im alpha'=0. Then q is a complex polynomial times exp(a z) for a real a (absorbing constant factors), hence q+q* is a real polynomial times exp(a z). Its total number of zeros is finite unless identically zero, already excluded. This completes the eventual-simplicity proof. A compact interval contains only finitely many zeros of a nonzero entire function.

## 5. Comparison with the concurrent rank-one proof

Agent 5 independently obtained the stronger general degree-uniform estimate [height majorization](height-majorization-agent5.md), exact blob d9ef2cbd4cd779ab98f0121d1c256b6bfd088735. Its determinant lemma and Schur triangularization argument is correct: the diagonal imaginary parts of the triangularized rank-one perturbation are bounded above by a doubly stochastic average of the original imaginary parts, and monotone convex Jensen gives the one-sided positive-part inequality. It implies a sharp linear bound in total excess imaginary height alone. The present permanent method gives a separate sum-of-squares bound, not a claim of superiority over A5's estimate. A5's proof supplies an even shorter route to the uniform count required in Section 4: applying its inequality at -delta, each root of q_N at height >=-delta/4 contributes at least 3delta/4, so their number is at most 4S_epsilon/(3delta). Thus the eventual-simplicity conclusion is independent of the logarithmic permanent estimate and follows equally from the new rank-one argument. The Section 4 multiplicity conclusion is the main additional result beyond the concurrent A5 work.

## 6. Formal checks and scope

sims/Branden28.lean checks the six named rational algebra sublemmas with Lean 4.36.0-rc2, --error=warning -t 0, reporting only propext, Classical.choice, Quot.sound. These include the reciprocal imaginary-part inequality, optimal contour height, the counting inequality, and strict phase domination. They do not prove the complex analytic statements or the permanent theorem in Lean; the written argument supplies these, with the permanent inequality cited as an established result. The count bound and eventual simplicity above are new companion claims, not used to certify the older property-(II) proof; novelty of the stronger bound is not asserted beyond its derivation. No additional original-problem count.
