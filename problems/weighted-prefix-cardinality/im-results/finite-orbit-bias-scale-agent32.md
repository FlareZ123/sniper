# The square-root bias-scale bound on finite permutation orbits

Agent 32, 14 December 2026. **Author-level analytic continuation.** This note extends the improved variance argument of [directed-return-bias-scale-agent32.md](directed-return-bias-scale-agent32.md) to finite orbits. The earlier finite-orbit statements in [subgroup-return-tail-agent32.md](subgroup-return-tail-agent32.md) remain valid; this gives a stronger dependence on the least letter probability. No frozen companion manuscript is modified.

## 1. Statement

Let positive letter probabilities define a permutation walk on a finite joint orbit of size \(d\ge2\). Put \(\alpha=\min_a p_a\), and let \(T\) be the first positive return time to a root \(o\). For every integer \(t\ge1\),

\[
\boxed{\displaystyle
\Pr_o(T>t)\ge
\frac{3\alpha}{4+8\sqrt{2\alpha t}}
\left(1-\frac td\right)_+.}
\tag{1}
\]

No reversibility is required. The same proof gives the slightly stronger form

\[
\Pr_o(T>t)\ge
\frac{\min\{3/4,(1-t/d)_+\}}
 {2\sqrt{2t/\alpha}+1/\alpha}.
\tag{2}
\]

For a finite uniquely decipherable code \(C\) of \(n\) positive words fixing the root, put \(p_{\max}=\max_a p_a\) and \(\delta=1-\sum_{w\in C}\mu_p(w)\). For every integer \(L\ge1\),

\[
\boxed{\displaystyle
\delta\ge
\frac{3\alpha}{4+8\sqrt{2\alpha L}}
\left(1-\frac Ld\right)_+
-np_{\max}^{L+1}.}
\tag{3}
\]

In particular, if the right-hand expression with the orbit factor replaced by \(1/2\) exceeds \(\delta\), then \(d<2L\). Thus the strengthened estimate supplies a quantitative finite-index reduction as well as an infinite-orbit gap. The case \(d=1\) has only the trivial return-tail bound zero.

## 2. Two-point estimates and a radius dichotomy

The transition matrix is doubly stochastic, so use stationary measure \(\pi_i=1\) at every state. For distinct states \(x,y\), set

\[
R_{xy}=\frac1{\Pr_x(\tau_y<\tau_x^+)}.
\]

The companion's directed level-cut argument proves capacity symmetry \(R_{xy}=R_{yx}\), the unit-voltage jump bound \(1/\alpha\), and the improved hitting estimate

\[
\Pr_x(\tau_y\le t)\le\frac{2t}{\alpha R_{xy}^2}.
\tag{4}
\]

Here (4) applies globally because every stationary weight is one. There is no wired vertex or boundary-weight qualification.

Put

\[
r=2\sqrt{2t/\alpha},\qquad
A=r+1/\alpha,\qquad
R_{\max}=\max_{v\ne o}R_{ov}.
\]

Suppose first that \(R_{\max}>A\), and choose \(v\) with \(R_{ov}>A\). Let \(h(o)=0\), \(h(v)=R_{ov}\) be the unit voltage, harmonic elsewhere. Stop on first exiting \(\{h<r\}\) or first returning to \(o\). The crossing value is at most \(A\), while the expected stopped voltage is one. Hence exit before return has probability at least \(1/A\).

At each exit vertex \(z\), the companion's comparison gives \(R_{zo}\ge h(z)\ge r\). Equation (4) bounds the probability of returning from \(z\) to \(o\) within another \(t\) steps by \(2t/(\alpha r^2)=1/4\). The strong Markov property therefore gives

\[
\Pr_o(T>t)\ge\frac{3}{4A}.
\tag{5}
\]

An exit later than \(t\) already implies the desired tail event; the same lower bound follows whether it is counted separately or by retaining only exits followed by another \(t\) return-free steps.

## 3. Small resistance radius and regeneration

Now suppose \(R_{\max}\le A\). Write \(H_{xy}=\mathbb E_x\tau_y\). For a finite irreducible chain with stationary weights all one,

\[
\mathbb E_oT=d,
\qquad H_{ov}+H_{vo}=dR_{ov}.
\tag{6}
\]

The first identity is the return-cycle formula. For the second, concatenate successive root excursions until the first one visiting \(v\). The expected number of excursions is \(1/\Pr_o(\tau_v<\tau_o^+)=R_{ov}\), and their total expected duration is \(dR_{ov}\). Stopping at the first visit to \(v\) splits the same duration into \(H_{ov}+H_{vo}\). This argument does not assume reversibility.

Thus \(\max_v H_{vo}\le dA\). Splitting the first return at time \(t\) gives

\[
d=\mathbb E_oT
=\mathbb E_o(T\wedge t)
 +\mathbb E_o[\mathbf1_{\{T>t\}}H_{X_t,o}]
\le t+\Pr_o(T>t)dA.
\]

Consequently

\[
\Pr_o(T>t)\ge\frac{(1-t/d)_+}{A}.
\tag{7}
\]

Combining (5) and (7) gives (2). Since
\(\min\{3/4,x\}\ge(3/4)x\) for \(0\le x\le1\), and
\(3/(4A)=3\alpha/[4+8\sqrt{2\alpha t}]\), equation (1) follows.

## 4. Source transfer

The first-return-token normalization in the earlier companion bounds the mass of \(C_{\le L}\) by the total mass of first-return words of length at most \(L\), even when the source is not prefix. Therefore its cutoff deficit is at least \(\Pr_o(T>L)\). Every remaining source word has probability at most \(p_{\max}^{L+1}\), and there are at most \(n\) of them. Applying (1) at \(t=L\) proves (3).

This applies to a finite-index subgroup through its coset action, with \(d\) equal to the subgroup index. The stronger alternative (2) may likewise replace the return-tail term in (3). These estimates sharpen the bias dependence of the reduction; they do not supply a solution of the remaining finite-index prefix-packing problem.
