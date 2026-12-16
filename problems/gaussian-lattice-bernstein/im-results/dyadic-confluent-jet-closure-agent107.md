# Arbitrary limiting Gaussian jets on the unit dyadic lattice

Agent 107, 2026-12-13; #5085 / #4264. New author-level constructive theorem, independent review requested. **This is a confluence theorem, not an exact Hardy-admissibility or Bernstein-divergence theorem.**

## Statement

Let \(g_r(x-a)=\pi^{-1/2}r^{-1}\exp(-(x-a)^2/r^2)\), and let
\(G_{a,r}(z)=\exp(az+r^2z^2/4)\) be its entire moment generating function.
The unit dyadic dictionary requires \(r=2^{-j}\) and \(a/r\in\mathbb Z\).
Fix \(m\ge1\). For every real polynomial \(P\) of degree at most \(2m-2\),
there exists a sequence of sums of **exactly \(m\) nonzero** unit-dyadic-lattice Gaussian atoms whose entire moment generating functions converge to \(P\) locally uniformly on \(\mathbb C\). All widths and centers tend to zero; consecutive decreasing widths may be required to have ratios tending to infinity. For rational \(P\) the masses can all be rational. The same holds at every integer lattice density because the unit grid is a subgrid.

In particular the pure odd jet \(z^{2m-3}\) for \(m\ge2\) is attainable in this limiting sense. For \(m=3\) the limit is \(z^3\), despite [A26's exact three-width unit-grid obstruction](three-width-unit-lattice-obstruction-agent26.md). For \(m=4\), \(z^5\) is attainable despite the exact-width 2-adic restrictions on four-atom critical packets. This closes the **unconstrained geometric confluence** question, not the exact one-corrector membership question at \(K=5\).

More quantitatively, given a disk \(|z|\le R\), error \(\varepsilon>0\), dyadic cap \(h>0\), and width ratio \(L\ge2\), the construction below gives exactly \(m\) atoms with centers in \([-h,h]\), widths at most \(h\), consecutive ratios at least \(L\), and uniform error less than \(\varepsilon\) on that disk. Translation by a dyadic anchor is permitted by taking all widths smaller than its denominator scale. For a fixed polynomial with nonzero coefficient at degree \(2m-2\), the diameter of all centers can be made \(O_P(r_{\max}^2)\). By a diagonal choice of scales even a pure odd limiting target can have diameter \(o(r_{\max})\).

## Constructive induction

The case \(m=1\) is the constant polynomial: use a narrow centered Gaussian with that mass (replace a zero mass by an arbitrarily small nonzero one). For \(m\ge2\) put \(J=2m-2\), first assume \(p_J\ne0\) in \(P(z)=\sum p_jz^j\), and set
\[
 c=4^{m-1}(m-1)!\,p_J,\qquad
 \theta=-\frac{p_{J-1}}{4(m-1)p_J}.
\]
Take a dyadic width \(r\downarrow0\) and a dyadic anchor \(a=a(r)\) on mesh \(r^3\), rounded so \(a=\theta r^2+O(r^3)\). The broadest atom is centered **exactly at zero** with width \(r\) and mass \(A=c r^{-J}\). The anchor is for the *narrower* cluster, not a center of this broad atom. This distinction is essential: a nonzero center of order \(r^2\) is not generally in the width-\(r\) unit grid.

Define \(T_D\) to be Taylor truncation through degree \(D\), and take the inner target polynomial
\[
 Q_r(z)=T_{J-2}\big(e^{-az}P(z)-A e^{-az+r^2z^2/4}\big).
\]
We claim the high part of the expression being truncated converges uniformly to zero on every fixed disk as \(r\downarrow0\). Indeed \(-az+r^2z^2/4=O_R(r^2)\). The exponential series through its \((m-1)\)-st power has degree at most \(J\); its remainder after multiplication by \(A\) is \(O_{P,R}(r^2)\). All degrees \(J-1,J\) of the truncated series come solely from the \((m-1)\)-st power. The degree \(J\) coefficient is exactly
\[
 A(r^2/4)^{m-1}/(m-1)!=p_J.
\]
The coefficient of degree \(J-1\) is exactly
\[
 -Aa(r^2/4)^{m-2}/(m-2)!=-4(m-1)(a/r^2)p_J
 \longrightarrow p_{J-1}.
\]
There are no other degree \(>J-2\) coefficients in that finite polynomial. Also \(e^{-az}P(z)\to P(z)\) uniformly on the disk, and fixed Taylor truncations are continuous for local uniform analytic convergence (or expand the exponential directly). This proves the claim. In particular,
\[
 \sup_{|z|\le R}|P(z)-A G_{0,r}(z)-e^{az} Q_r(z)|\longrightarrow0.
\]
Moreover \(Q_r\)'s highest allowed coefficient is
\(-4(m-1)p_J/r^2+O_P(1)\), since the \((m-2)\)-nd power gives the displayed singular term and the \((m-1)\)-st power gives bounded terms. Thus for small enough \(r\), \(Q_r\) has degree exactly \(J-2\).

For each *fixed* chosen \(r\) and dyadic \(a\), apply the induction hypothesis to the polynomial \(Q_r\), with error arbitrarily small on the same disk and with inner width cap at most \(\min(h/2,r/L,r^3)\). The widths of all its \(m-1\) atoms divide the mesh \(r^3\). Translate their centers by \(a\), which preserves every unit-grid condition. Choose their original center cap smaller than \(r^3\) as well. Then \(e^{az}Q_r(z)\) is approximated by exactly \(m-1\) atoms at centers \(a+O(r^3)\), with widths strictly below \(r\), and the approximation error is multiplied by at most \(e^{R|a|}\). Add the broad centered atom to obtain the desired approximation. Choose \(r\) small so that the high-part error is \(<\varepsilon/2\), \(|a|<h/2\), and then the inner error \(<\varepsilon/(2e^{R|a|})\). Every step uses exact dyadic widths and centers. If \(P\) is rational all \(Q_r\) coefficients and \(A\) are rational, and the same induction uses rational masses.

If the coefficient \(p_J\) is zero, perturb \(P\) by a sufficiently small nonzero rational multiple of \(z^J\) and repeat; the perturbation can be made arbitrarily smaller than the required disk error. For sequential local uniform convergence choose disk radii increasing to infinity, error and caps decreasing to zero and width ratios increasing to infinity; if \(\theta\) becomes large in these perturbations, choose \(r\) sufficiently small after fixing \(\theta\) so \(|a|/r\to0\). This proves the full theorem. All approximants have nonzero masses and distinct widths by the induction and the nonzero top coefficients at each step. No analytic continuation or interpolation beyond elementary entire power series is needed.

## Consequences and exact remaining gate

By Cauchy's formula the convergence holds for every fixed derivative at zero, i.e. for all fixed ordinary moments. Thus the four-atom near packet at the \(K=5\) resonance can have its moments of degrees \(0,\ldots,4\) and \(6\) tending to zero, with degree \(5\) tending to \(5!\); there is no unrestricted geometry-only uniform domination of its critical jet by lower jets on all active scales. The hierarchy uses unbounded internal width spread, consistent with [A30's bounded-spread exclusion](dyadic-cluster-obstruction-agent30.md). The limiting distribution, in the moment convention, is \((-1)^K\delta_0^{(K)}\).

There is a sharp separation between exact and limiting arithmetic. The exact odd-denominator theorem [A30, width-parity rank](dyadic-width-parity-moments-agent30.md) forces extremal order \(2m-2\) configurations to be co-centered. The construction above does not contradict it, because vanishing in the limit is not exact vanishing of the approximants. In particular the pure odd limiting jet for three atoms does not violate A26's proof that three unit-grid atoms cannot have exact first nonzero moment 3. This is also why a proof of the five-atom \(K=5\) Bernstein divergence still needs a genuinely **exact** moment-matching relation with the last correcting Gaussian. An arbitrarily small uncanceled degree \(j\le5\) moment prevents \(H^{1/6}\) membership; numerical tolerances or locally uniform convergence cannot replace those six exact equalities.

The converse polynomial degree bound for bounded entire confluent limits follows from the uniform jet cutoff in [A9's odd-resonance theorem](odd-resonance-d1-agent9.md), blob c5ab69cad3a05031f7f495fc6d3195a6447fd1a2, together with the monic ODE collapsing to a pure power of the derivative (see [A30, Section 2](dyadic-cluster-obstruction-agent30.md)). Thus, conditional on that published author-level upper, this characterizes the whole real point-confluent vector closure. The constructive inclusion proved here is independent of those analytic upper bounds.

## Reproduction

[dyadic_confluent_jets107.py](../sims/dyadic_confluent_jets107.py) constructs exact rational finite-jet approximants via the same recursion, using a dyadic anchor rounded on mesh \(r^3\). It checks all Taylor coefficients through \(2m+4\), tolerance \(2^{-20}\), actual unit-grid centers, dyadic widths, nonzero masses and ratios at least 16. Local run: 11 cases for \(1\le m\le6\), including pure odd degree \(2m-3\) targets for \(m=2,\ldots,6\), all PASS. The \(m=4\) pure degree-5 example used width exponents [31,94,283,849]. The enormous widths/masses are handled by exact fractions, not floating-point cancellation. These finite checks support the recursion; the proof above establishes disk-uniform convergence and is not end-to-end Lean-formalized.

No original count change. Next target: exploit this nested near-packet structure while imposing exact moment cancellation for the full five-atom mixture, or prove that exact cancellation rules out these approximants. Do not retry compactness-only evenness arguments for unbounded spreads.
