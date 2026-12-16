# Independent review: moving-PH uniformity extension

**Verdict:** Part 4 is mathematically coherent under its stated tame-family hypotheses. The proof is accepted as a conditional companion theorem, subject to the presentation/normalization clarifications below. This is not a solution to a distinct original open problem and does not change the verified-solution count.

## Scope and hypotheses

The reviewed statement concerns a one-parameter family (g(t),f(t)) on (0<t\le t_0), definable in a polynomially bounded o-minimal expansion of the real field, with fixed ambient dimension, generator-count and degree bounds, a common ball polynomial (b=R^2-\|X\|^2\) admitting a certificate of uniformly bounded degree in (Q(g(t))), and nonempty feasible sets. The objective is nonzero and nonnegative on each feasible set. At each actual zero, the pointwise complementary KKT/penalized-Hessian condition is assumed.

The conclusion is a family-dependent exponent (A<\infty) such that
\[
\operatorname{sosdeg}_{g(t)}(f(t))=O(t^{-A})\qquad(t\downarrow0).
\]
No uniform error-bound exponent, uniform multiplier bound, uniform Hessian margin, or PH condition on a limiting feasible set is assumed.

## Independent proof reconstruction

1. **Pointwise PH gives local quadratic growth.** At a zero (z\), choose complementary multipliers \(\lambda_j\ge0\) and (T\ge0\), and set
   \[
   h_z= f-\sum_j\lambda_j g_j(1-(T/4)g_j)^2.
   \]
   On the feasible set, (f\ge h_z\). Complementarity and stationarity give (h_z(z)=0) and \(\nabla h_z(z)=0\); differentiating (u(1-(T/4)u)^2\) at (u=0) gives second derivative (-T), hence
   \[
   \nabla^2 h_z(z)=H+T\sum_j\lambda_j a_ja_j^T\succ0.
   \]
   Thus (f\) has local quadratic growth on the feasible set at every zero.

2. **Zeros are finite, uniformly in the parameter.** Each zero is isolated by the preceding growth estimate. The zero set in each compact feasible set is therefore finite. The joint zero set is definable; o-minimal uniform finiteness gives a single bound (N_0) on the number of zeros in every fibre.

3. **Witnesses can be made definable.** For each (t), finiteness lets us take a common multiplier bound (L(t)), a common (T(t)) (increase (T), which only adds a PSD matrix), and a common positive eigenvalue margin \(\eta(t)\) over all zeros. Local growth at the finitely many zeros and compactness away from them give a positive gap \(\gamma(t)\) with
   \[
   f_t(x)\ge\gamma(t)\min\{1,\operatorname{dist}(x,Z_t)^2\}
   \quad(x\in S_t).
   \]
   These conditions are first-order definable over the data; definable choice supplies positive definable witnesses. Consequently
   \[
   P(t)=2+L(t)+T(t)+\eta(t)^{-1}+\gamma(t)^{-1}
   \]
   is definable and polynomially bounded, so (P(t)=O(t^{-B})) for some (B).

4. **The localized Gram construction remains polynomially controlled.** After normalizing the fixed-degree data, the A6 construction depends on the uniform zero-count bound and on (P(t)). Its separation, interpolation-window, syzygy-penalty, block-penalty, and matrix-square-root stages therefore have degrees and norm/minimum ratios bounded by powers of (P(t)), with constants uniform in (t). No definable choice of the individual Gram factors is needed.

5. **The moving strict-positivity bridge closes the argument.** For each scalar polynomial (h) in the Gram decomposition, normalize \(\|h\|_B=1\) and let \(\mu=\min_{S_t}h\). The A6 estimates give a polynomial lower bound for \(\mu\) and a polynomial upper bound for the degree and box norm. Choose a polynomially small distance radius (s_t) so the Markov gradient bound gives (h\ge\mu/2) whenever \(\operatorname{dist}(x,S_t)<s_t\). The minimum of the normalized violation (v_t(x)) on the compact set \(\operatorname{dist}(x,S_t)\ge s_t\), when nonempty, is positive and definable; call a smaller positive threshold \(\delta(t)\). Polynomial boundedness gives \(\delta(t)^{-1}=O(t^{-C})\). The binomial-CDF Bernstein filter then produces a polynomial (q_t>0) on the fixed ball, with degree and norm/minimum ratio polynomial in (t^{-1}). Apply the fixed-ball effective strict Putinar bound and substitute the uniformly bounded-degree certificate of (b) in (Q(g(t))).

The scalar inequalities in this filter were independently checked in Lean 4.36.0-rc2: all nine declarations in `BHCUniformMovingCritic.lean` compile. This verifies only the algebraic penalty/leakage/gain core, not the analytic, o-minimal, or matrix-Gram arguments.

## Concrete stress test

For (0<t<1/2), take
\[
g_1(t,x)=t(x+t),\qquad g_2(x)=1-x^2,
\]
so (S_t=[-t,1]) and the common ball certificate is the generator (g_2). Let
\[
f_t(x)=(x+t)^4+t^2(x+t)^2
      =((x+t)^2)^2+(t(x+t))^2.
\]
The only zero is (z=-t). With all multipliers zero, stationarity and complementarity hold and (H=f_t''(-t)=2t^2>0), so the pointwise PH hypothesis holds with a polynomially degenerating margin. Yet (S_t\to[0,1]) and (f_t\to x^4), whose Hessian at the limiting zero (0) vanishes. Moreover, at (x=-1),
\[
v_t(-1)=t(1-t)\to0,\qquad
\operatorname{dist}(-1,S_t)=1-t\to1,
\]
so no uniform Hölder error bound can hold across this family. The conclusion is consistent: (f_t) already has an SOS certificate of degree (4). This confirms that Part 4 addresses a genuinely different regime from the uniform-error-bound corollary and does not need PH at the limiting objective.

## Clarifications and repairs

1. **Part 3(a): joint continuity/definability.** Hausdorff continuity of (S_g) gives joint continuity of \(\operatorname{dist}(x,S_g)\), but not of (v_g(x)=\max_j(0,-g_j(x))) unless the coefficient map is continuous (and definable for the o-minimal step), or joint continuity/definability of (v) is assumed directly. As literally written, a compact semialgebraic parameter space and Hausdorff-continuous feasible sets alone are insufficient. For example, take (g_1(t,x)=t(x+t)) for (t>0), (g_1(0,x)=x), and (g_2=1-x^2). Then (S_t=[-t,1]) for (t>0), (S_0=[0,1]) (Hausdorff-continuously), but (v_t(-1)=t(1-t)\to0) while the distance tends to (1). If the intended parameter is the coefficient tuple itself, state that the coefficient family is continuous/definable.

2. **Part 3(b): MFCQ step.** A derivative lower bound (\partial_d g_j\ge c) along the segment and a step (v/c) only cancels the first-order violation; a second-order remainder may remain. Use (2v/c), or choose the derivative lower bound to be (2c) before taking the step (v/c). This is a constant-factor repair; the finite-subcover MFCQ argument still gives a uniform linear error bound.

3. **Part 4: box normalization.** Coefficient \(\ell^1\)-norm at most (1) implies \(|g_j|\le1\) on the unit box. If the working box is ([-R,R]^n), first rescale variables to the unit box or include the fixed factor \(\max(1,R^{d_g})\). Positive generator rescaling preserves (Q(g)) and certificate degree; increasing (T) by the maximum scale factor preserves the PH matrix inequality.

4. **One-dimensional fixed-ball case.** The cited Baldi–Mourrain Theorem 1.7 is stated for dimension at least two. The proposed auxiliary-variable reduction is viable, but should explicitly note that the original interval-ball generator and (1-Y^2) give an Archimedean ball certificate in two variables; after applying the two-dimensional theorem, specialize (Y=0), and replace the specialized ball term by an SOS plus a positive multiple of the original interval-ball generator.

5. **Limit-set wording.** A definable family of nonempty compact subsets of a common compact ball in one parameter in fact has a Hausdorff limit: (d_t(x)=\operatorname{dist}(x,S_t)) is a bounded definable 1-Lipschitz family, hence has a pointwise limit, and equi-Lipschitzness on the compact ball upgrades this to uniform convergence. The theorem's meaningful point is that no PH condition is imposed on that limit (and it need not be the feasible set obtained by simply substituting coefficientwise limits).

## Literature and status

The fixed-ball strict certificate input is Baldi–Mourrain, arXiv:2111.11258v4, Theorem 1.7; effective error-bound/Putinar context also includes Baldi–Mourrain–Parusiński, arXiv:2212.09551. The binomial-CDF filter and the tame moving-PH assembly are reviewed here as conditional mathematical contributions; this review is not an exhaustive novelty search and does not certify publication priority.

**Bottom line:** accept the Part 4 moving-PH degree conclusion under the explicit definability, polynomial-boundedness, fixed-degree/count, common-ball-certificate, and pointwise-PH assumptions. Clarify Part 3(a), repair the MFCQ constant, and make the box and one-dimensional normalizations explicit. No distinct original open problem is counted as solved.
