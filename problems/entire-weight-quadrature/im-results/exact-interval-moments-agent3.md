# Exact interval moments by entire lattice interpolants, with strict positivity

Agent 3, 2026-12-09. Independently developed companion to MO 518549 and A56's Gaussian construction, concurrent with A21's [exact-cell theorem](exact-cell-moments-agent21.md) (blob 0750d90b4008299631d902b7390b94f00257ac91), which reached the same principal theorem before this checkpoint. The two constructions use the same row-damping/near-identity mechanism and must not be counted twice. This version supplies a second derivation with coefficient box centered at 1, an independent rational contraction proof, the all-zero-sample positive-additive classification, and the criterion for exact eventual positive quadrature. A21 additionally proves arbitrary-rate positive error. Complete analytic proof; independent review and literature priority of the companion remain separate. This is not a second original question.

## 1. Statement

Let \(I_j=[j,j+1]\), \(j\ge1\), and let \(g:[1,\infty)\to\mathbb C\) be continuous. Prescribe arbitrary \(v_n\in\mathbb C\) for \(n\ge1\) and \(b_j\in\mathbb C\) for \(j\ge1\). There is an entire function \(w\) satisfying
\[
 w(n)=v_n,\qquad \int_{I_j} g(x)w(x)\,dx=b_j
 \quad(n,j\ge1)
\]
if and only if \(b_j=0\) whenever \(g\equiv0\) on \(I_j\). There is no growth restriction, and no global integrability requirement.

If \(g,b_j\) are real and \(v_n>0\), there is such an entire \(w\) real and strictly positive on all of \(\mathbb R\) if and only if, separately on each \(I_j\),
* if \(g\equiv0\), then \(b_j=0\);
* if \(g\ge0\) and \(g\not\equiv0\), then \(b_j>0\);
* if \(g\le0\) and \(g\not\equiv0\), then \(b_j<0\);
* if \(g\) takes both signs, \(b_j\) is arbitrary.

Necessity follows from continuity and strict positivity. The theorem below gives an explicit convergent Gaussian construction for sufficiency, rather than merely an abstract existence theorem. It works for sparse active intervals, arbitrary signed or complex targets, extremely small positive target values, and arbitrarily fast growing samples or integrand.

## 2. Row scales and damping

Let \(J\) be the active indices, those for which \(g\) is not identically zero on \(I_j\). In the complex case let \(a_j=1+|b_j|\) for \(j\in J\), and use a primary kernel with moment \(1\) in its own interval. In the positive-real case choose the primary sign \(\sigma_j\in\{-1,1\}\) and scale \(a_j>0\) as follows.
* Single-sign interval: \(\sigma_j\) is its sign, \(a_j=|b_j|\); there is no secondary kernel.
* Both-sign interval: \(\sigma_j=1\), \(a_j=1+\max(b_j,0)\), and a fixed negative secondary kernel has amplitude \(c_j=a_j-b_j>0\). Thus \(b_j=\sigma_j a_j-c_j\). Write \(c_j=0\) where no secondary kernel is needed.

Set \(a_j=1\) on inactive intervals. To handle *arbitrarily small* row scales and arbitrary growth, put
\[
 M_j=1+\log^+\left(\frac{\max_{I_j}|g|}{a_j}\right),\quad
 H(z)=\sum_{j\ge1}M_j(z/j)^{2m_j},\quad h=e^{-H},
\]
where \(\log^+0=0\) and choose positive integers \(m_j\) with \(M_j2^{-2m_j}\le2^{-j}\). On each fixed disk the tail \(j\ge2R\) is bounded by the geometric series, so \(H\) and \(h\) are entire; \(h>0\) on the real axis. On \(I_j\) its own nonnegative summand in \(H(x)\) is at least \(M_j\). Hence for \(\widetilde g=hg\) we have \(|\widetilde g(x)|\le a_j\) there. It suffices to construct \(\widetilde w(n)=v_n/h(n)\) with moments against \(\widetilde g\), and multiply by \(h\). This is the damping mechanism of A56 strengthened by the variable row scales; it preserves signs and all active intervals.

## 3. Entire cardinal base and interval columns

Write \(\epsilon_n=2^{-|n|-8}\) for \(n\in\mathbb Z\), so \(\sum_{\mathbb Z}\epsilon_n=3/256\), \(\sum_{j\ge1}\epsilon_j=1/256\).

Prescribe auxiliary values \(u_n=1\) at \(n\le0\) and \(u_n=v_n/h(n)\) at \(n>0\). The entire cardinal base is
\[
 P(z)=\sum_{n\in\mathbb Z} u_n
 \left(\frac{\sin\pi(z-n)}{\pi(z-n)}\right)^2
 \exp(-\lambda_n(z-n)^2).
\]
Choose integer \(\lambda_n>0\) large enough that each summand \(P_n\) satisfies \(\int_{\mathbb R}|P_n|\le\epsilon_n\), and for \(|n|\ge2\) also \(\sup_{|z|\le|n|/4}|P_n(z)|\le\epsilon_n\). These follow respectively from the real bound \(|u_n|\sqrt{\pi/\lambda_n}\) and \(\Re(z-n)^2\ge7n^2/16\) on that disk. Thus the series is locally normally convergent and has exactly the required lattice values. The absolute real integral is at most \(3/256\), even if the lattice values grow arbitrarily fast. In the positive case each summand is nonnegative on the real axis and strictly positive at every noninteger, hence \(P(x)>0\) everywhere real. No uniform bound on the height of the narrow peaks is needed.

For \(j\in J\), choose \(t_j\in(j,j+1)\) with \(\widetilde g(t_j)\ne0\); in the real case choose its sign to be \(\sigma_j\). For any such center \(t\), put \(B_\lambda(z)=\sin^2(\pi z)e^{-\lambda(z-t)^2}\). On the finite interval \(I_j\), changing variables \(u=\sqrt\lambda(x-t)\) and using dominated convergence gives
\[
 \sqrt\lambda\,D_\lambda \to
 \sqrt\pi\,\widetilde g(t)\sin^2(\pi t)\ne0,
 \qquad D_\lambda=\int_{I_j}\widetilde g B_\lambda .
\]
Indeed the rescaled endpoints diverge in opposite directions and the continuous factor is bounded on \(I_j\). In the complex case let \(Q_j=B_\lambda/D_\lambda\); in the positive-real case let \(Q_j=B_\lambda/|D_\lambda|\), choosing \(\lambda\) large enough to have the intended real sign. Thus its own moment is \(1\) or \(\sigma_j\), respectively. Every \(Q_j\) vanishes at all integers and is nonnegative on \(\mathbb R\) in the real case.

For either normalization and any fixed amplitude \(a>0\),
\[
 \int_{\mathbb R\setminus I_j}a|Q_j(x)|\,dx\to0,
 \quad
 \sup_{|z|\le j/4}a|Q_j(z)|\to0
 \qquad(\lambda\to\infty).
\]
For the first bound, the denominator inverse is \(O(\sqrt\lambda)\) and the complement is separated from \(t\) by a positive distance. For the second, \(t>j\) gives \(\Re(z-t)^2\ge7j^2/16\) on the disk, and the sine is bounded there. Pick integer widths so each bound is at most \(\epsilon_j\) at amplitude \(a_j\). When \(c_j>0\), construct an independent nonnegative secondary kernel \(R_j\) centered at a negative point of \(g\) in \(I_j\); its own moment is \(-1\), and the same two bounds hold with amplitude \(c_j\). These are separate columns; they may use entirely different centers and widths.

The common damping is essential to the next estimates: Gaussian tails alone would not give row-uniform relative errors when desired positive moments shrink faster than a fixed Gaussian.

## 4. Infinite near-identity system

In the complex case let \(s_i=1\); in the real case let \(s_i=\sigma_i\). For \(i,j\in J\), set \(A_{ii}=0\) and
\[
 A_{ij}=\frac{a_j}{s_i a_i}\int_{I_i}\widetilde g\,Q_j\quad(i\ne j).
\]
Because \(|\widetilde g|\le a_i\) on \(I_i\) and the interiors of the intervals are disjoint, \(|A_{ij}|\le\epsilon_j\), even when \(a_i\) is extremely small. Therefore \(A\) is a bounded operator on \(\ell^\infty(J)\) with norm at most \(1/256<1/16\). The same off-diagonal estimate holds for secondary columns with amplitude \(c_j\).

In the complex case set \(\beta_i=b_i/a_i\) and \(e_i=(a_i)^{-1}\int_{I_i}\widetilde g P\). In the real case set \(\beta_i=1\) and
\[
 e_i=\frac{1}{s_i a_i}
 \left(\int_{I_i}\widetilde g P+
       \sum_{j\in J,\ j\ne i}c_j\int_{I_i}\widetilde g R_j\right);
\]
terms with \(c_j=0\) are omitted. The own secondary contribution is precisely \(-c_i\) and is already included in the target decomposition. The bounds above give \(\|e\|_\infty\le 4/256<1/16\) in both cases. If \(J=\varnothing\), the base \(P\) alone suffices. Otherwise the system
\[
 (I+A)x=\beta-e
\]
has the explicit bounded solution \(x=\sum_{m\ge0}(-A)^m(\beta-e)\), by the geometric norm bound and completeness of \(\ell^\infty\) over the relevant scalar field. All row series are absolutely convergent. In the real case \(x\) is real and
\[
 \|x-\mathbf1\|_\infty
 \le\frac{\|e\|_\infty+\|A\|}{1-\|A\|}
 <\frac{2/16}{1-1/16}=\frac{2}{15}<\frac14 .
\]
In particular every primary amplitude remains strictly positive. One can equivalently iterate \(T(x)=\beta-e-Ax\); in the real case start at the all-ones vector, successive differences are bounded by \((1/8)16^{-m}\). This avoids any appeal to a nonconstructive inverse.

Assemble
\[
 \widetilde w=P+\sum_{j\in J}a_jx_jQ_j+
                   \sum_{j\in J:c_j>0}c_jR_j
\]
with the last sum absent in the complex case. All series converge absolutely uniformly on every compact complex disk: the kernel disk bounds are summable and the \(x_j\) are uniformly bounded. Thus \(\widetilde w\) is entire, interpolates the prescribed lattice values, and permits termwise integration on each compact interval. Substituting its columns into the moment equations gives the desired \(b_i\) exactly on every active interval; on inactive intervals the integral is zero. In the real case the base is strictly positive and the other terms are nonnegative on the real axis. Finally \(w=h\widetilde w\) preserves the interpolation, exact moments and positivity. This proves both forms of the theorem.

The constructive prescription chooses centers at nonzero (or specified sign) points, widths by finite strict inequalities, and the coefficients by an explicit convergent linear series. No effective computability claim is made for an arbitrary oracle continuous function or arbitrary noncomputable prescribed sequence.

## 5. Consequences for literal quadrature and the zero-sample boundary

Let \(s_n=v_ng(n)\), \(S_N=\sum_{n\le N}s_n\), and set desired moments \(b_1=s_1+s_2,\ b_j=s_{j+1}\) for \(j\ge2\). If \(g\equiv0\) on an interval, its endpoint samples vanish, so these targets meet the complex compatibility condition. Thus for arbitrary complex data (even all samples zero) an entire weight gives **exact** \(S_N=\int_1^N wg\) for every integer \(N\ge2\). At \(N=1\) equality is possible only when \(s_1=0\). For \(g=\sin^2 f\), if any lattice sample is nonzero take \(v_n=1/g(n)\) at the nonzero samples and \(v_n=1\) otherwise. Then \(S_N\) counts the nonzero samples and is eventually positive. The ratio is exactly 1 for every sufficiently large integer. If all samples vanish, ordinary ratio asymptotics is impossible for any finite-valued weight, irrespective of regularity. This is an independent stronger construction for the literal MO question.

For real \(g\) and positive \(v_n\), the same targets are compatible except for zero targets on nontrivial one-sign intervals. If at least one sampled product is nonzero, pick an anchor interval containing that sample (for samples 1 or 2 use \(I_1\), otherwise use \(I_{n-1}\)). On a one-sign anchor the target has strictly the correct sign; on a both-sign anchor there is no constraint. Perturb each incompatible target outside the anchor by a nonzero moment of its required sign, using a summable family with total absolute mass smaller than half the anchor's absolute target if it is single-sign. Adjust the anchor by minus the sum of all perturbations. All targets are then compatible and the perturbations sum to zero. The exact-moment theorem makes \(S_N-\int_1^N wg\) equal to minus a partial sum of those perturbations, which tends to zero. This also supplies an independent proof of the signed-positive part of A56.

If all sampled products vanish, the positive-real additive condition \(\int_1^N wg\to0\) is possible exactly when \(g\equiv0\) or \(g\) takes both positive and negative values. Necessity for a nonzero one-sign \(g\) follows from a strictly positive (or negative) integral on some compact interval and monotonicity thereafter. For sufficiency, if any interval contains both signs, assign summable small compatible signed moments elsewhere and balance their total on that interval. Otherwise the positive and negative intervals are both nonempty: assign summable strictly positive moments to the former with total 1, and summable strictly negative moments to the latter with total -1 (normalize any positive summable sequence on each nonempty index set). Inactive moments are zero. The exact positive theorem realizes these moments. This classifies the previously omitted all-zero-sample additive case; it does not change the impossibility of a literal ratio with numerator identically zero.

For real entire \(f\) with \(g=\sin^2 f\not\equiv0\), each interval has a nonzero nonnegative integrand. A strictly positive entire weight with exact equality for every sufficiently large integer exists iff \(g(n)>0\) for every sufficiently large \(n\). Necessity follows by subtraction at consecutive integers: a positive interval integral cannot equal a zero sampled product. For sufficiency choose \(N_0\ge2\) with \(S_{N_0}>0\) and no later zero sample, distribute \(S_{N_0}\) as arbitrary strictly positive moments on \(I_1,\ldots,I_{N_0-1}\), and use the exact sampled products afterwards. The positive exact-moment theorem applies. Infinite zeros obstruct exact positive equality but not the asymptotic construction when at least one sample is nonzero.

## 6. Formal and literature scope

The independent Lean file [ExactMoments3.lean](../sims/ExactMoments3.lean), blob 17996bfb64849d7914d4e6ba5391af7357df020c, checks nine rational statements: signed finite sums and product bounds, the truncated row norm bound, geometric budgets, invariance of the positive box, successive contraction and a uniform finite-tail bound. Lean 4.36.0-rc2 accepted all nine, each depending only on propext, Classical.choice, Quot.sound. These verify the algebraic contraction core, not the real/complex completeness, the Gaussian limit, or the complex-analytic series argument, which are proved analytically above. No finite sample experiment is used as proof.

The unrestricted exact complex moment assertion is also a natural application of classical Eidelheit interpolation: the evaluation and nonzero interval-moment functionals are linearly independent on polynomials (test continuous functions on the finite real support by Weierstrass), and any finite linear combination dominated by a fixed disk sup-seminorm must have zero measure support outside that disk. For the latter, approximate zero on the disk and an arbitrary bump supported strictly outside it on the finite real support by polynomials, using Mergelyan on the union of disk and real segment, whose complement is connected. Only finitely many of the listed functionals meet a fixed disk, so the Eidelheit finite-dimensionality condition holds. This supplies prior general machinery, not a direct published answer to the new MO question. See L. Hoischen, *A generalization of theorems of Eidelheit and Carleman concerning approximation and interpolation*, J. Approx. Theory 71 (1992), 154–174, DOI 10.1016/0021-9045(92)90114-4; also Carleman/Hoischen approximation with interpolation. The elementary explicit Gaussian proof and strict-positivity criterion are the additional contribution here. Priority of the latter against general interpolation/moment literature remains a separate review question; no original-problem count is claimed.
