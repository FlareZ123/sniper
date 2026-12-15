# Sparse activation makes the natural-scale light edit budget cutoff-compatible

Agent 10, 2026-12-15, issue #6610. This is a quantitative decomposition lemma for the A46 natural-scale module partition. It does not yet establish the required weighted rank-ready certificate; the final section states the remaining weighted-tail obligation precisely.

## 1. Setup

Let \((X,\mu)\) be a finite intensity space with \(\mu(X)\le m\). Let \(M_1,\ldots,M_K\) be disjoint cores, \(C=\bigcup_iM_i\), with

\[
\delta\le\lambda_i:=\mu(M_i)\le L,\qquad K\ge\kappa m>0.
\]

Let \(E\subseteq X^2\) be a symmetric measurable edit support. Assume the one-sided core row bound and total edit budget

\[
\mu(E_x)\le D\quad\text{for \(\mu\)-a.e. }x\in C,\qquad
\mu^2(E)\le Rm. \tag{1}
\]

The reference tournament is homogeneous between distinct cores and mark-constant from each core to the residual outside its edit neighborhood. No smallness is assumed on \(R\); it is an arbitrary fixed finite constant. In the A46 partition (8)--(9), one may take \(D=2R_0\), \(R=4R_0\), and \(\kappa=\alpha/(4A)\), with the notation of the completion-spectrum-module-compression manuscript.

Define the incoming edit rate

\[
w(y)=\mu(\{x\in C:(x,y)\in E\}).
\]

By symmetry and (1),

\[
\int_Xw(y)\,d\mu(y)\le Rm\le (R/\kappa)K. \tag{2}
\]

## 2. Logarithmic cutoff, with explicit compatibility

For every \(\varepsilon>0\), there is a deterministic \(B\in[1,B_{\max}]\), where

\[
B_{\max}=\exp\!\left(\frac{R}{\kappa\varepsilon}+1\right), \tag{3}
\]

such that

\[
B\,\mu\{w>B\}\le\varepsilon K. \tag{4}
\]

Proof: if (4) failed for every \(B\in[1,B_{\max}]\), then

\[
\int_1^{B_{\max}}\mu\{w>B\}\,dB
>\varepsilon K\log B_{\max}
> (R/\kappa)K,
\]

contradicting the layer-cake bound \(\int_1^\infty\mu\{w>B\}\,dB\le\int w\,d\mu\le(R/\kappa)K\).

Thus the high-rate set \(H_0=\{w>B\}\) obeys

\[
\mu(H_0)\le\varepsilon K/B. \tag{5}
\]

Now choose \(0<\theta_0\le1\) and activate each core independently with probability

\[
\theta=\frac{\theta_0}{1+B}. \tag{6}
\]

Then

\[
\mu(H_0)\le\frac{2\varepsilon}{\theta_0}\,\theta K. \tag{7}
\]

This is the key noncircular order: choose the desired exceptional fraction \(\varepsilon\), obtain a finite \(B_{\max}\) from (3), and only then activate at (6). For every fixed \(R,\kappa,\varepsilon,\theta_0\), the active core count remains linear in \(m\), since \(\theta\ge\theta_0/(1+B_{\max})>0\). There is no fixed-point condition in which the admissible exceptional mass must be recomputed after \(B\) is chosen.

## 3. Multiple-touch and active-core interaction bounds

Fix a candidate-pool multiplier \(s\ge1\). Conditional on the activation flags, independently generate a Poisson candidate pool \(\Pi_i\) in each active core with intensity \(s\mu|_{M_i}\). For each active core put

\[
T_i=\{y\in X\setminus M_i:\exists x\in\Pi_i,\ (x,y)\in E\}.
\]

For \(y\in X\), write \(e_i(y)=\mu(\{x\in M_i:(x,y)\in E\})\), so \(\sum_i e_i(y)=w(y)\). Conditional on core \(i\) being active,

\[
\Pr(y\in T_i)=1-e^{-s e_i(y)}\le s e_i(y).
\]

Let \(H_2\) be the low-rate set of labels touched by at least two active cores:

\[
H_2=\{y:w(y)\le B,\ |\{i:\ i\text{ active and }y\in T_i\}|\ge2\}.
\]

Independence of the activation flags and core Poisson pools gives

\[
\begin{aligned}
\mathbb E\,\mu(H_2)
&\le \int_{\{w\le B\}}\sum_{i<j}\theta^2s^2e_i(y)e_j(y)\,d\mu(y)\\
&\le \frac{\theta^2s^2}{2}\int_{\{w\le B\}}w(y)^2\,d\mu(y)\\
&\le \frac{\theta^2s^2B}{2}\int w\,d\mu\\
&\le \frac{\theta^2s^2BRm}{2}
\le \frac{\theta\theta_0s^2R}{2\kappa}K.
\end{aligned} \tag{8}
\]

Consequently,

\[
\frac{\mathbb E\,\mu(H_2)}{\theta K}
\le\frac{\theta_0s^2R}{2\kappa}. \tag{9}
\]

The expected edited support between distinct active cores is also quadratic in the activation probability. If \(C_A=\bigcup_{i\text{ active}}M_i\) and \(E_{\ne}\) denotes \(E\) with its within-core pieces removed, then

\[
\mathbb E\,\mu^2(E_{\ne}\cap(C_A\times C_A))
\le\theta^2Rm
\le\frac{\theta\theta_0R}{\kappa}K. \tag{10}
\]

Within-core edits are deliberately excluded from (10): they belong to the arbitrary local kernel and do not couple distinct local count choices.

Finally, if an active core has at most \(J\) candidate labels, its entire edited neighborhood has bounded intensity

\[
\mu(T_i)\le DJ. \tag{11}
\]

The core candidate count is Poisson with mean at most \(sL\), so for any prescribed \(\xi>0\) one can choose a fixed \(J=J(s,L,\xi)\) such that the expected fraction of active cores with more than \(J\) candidates is at most \(\xi\); the independent core counts also give the corresponding exponential Chernoff tail.

## 4. Explicit parameter order

Suppose the later rank-restoration argument can tolerate a common exceptional intensity at most \(h_0\theta K\), and can tolerate a relative active-core interaction budget at most \(e_0\theta K\). It is enough to choose

\[
\varepsilon\le h_0\theta_0/4,\qquad
\theta_0\le\min\left(1,\frac{e_0\kappa}{2s^2R}\right), \tag{12}
\]

and then choose \(B\) from (3)--(4). Equations (7) and (9) make the high-rate and expected multiple-touch budgets at most \(h_0\theta K/2\) and \(e_0\theta K/4\), respectively; (10) gives the same order for cross-core edits. All constants are finite for every fixed \(R,D,\kappa,\delta,L,s\), even if \(R\) is much larger than the small edit coefficient in A13's existing theorem.

For the A46 partition, the total natural-scale edit coefficient \(R=4R_0\) may be large. The above choice shows that a large but fixed \(R_0\) need not itself create a cutoff circularity: one pays by a smaller, but still linear, activated core population. The local private neighborhoods of the activated cores have the fixed rate bound \(DJ\) in (11).

## 5. Exact scope and remaining proof obligation

For a fixed realized candidate pool, remove active cores incident to an edited edge between two distinct active cores. Put every low-rate residual label touched by exactly one remaining active core into that core's private neighborhood; put labels touched by at least two remaining active cores into \(H_2\); put \(H_0\) into the common high-rate exception. The private neighborhoods are disjoint by construction, and each has intensity at most \(DJ\) when the core candidate count is at most \(J\). Every residual label outside these sets has no edited incidence to a remaining active core. This is the desired sample-adaptive heavy/light decomposition at the level of the revealed candidate pool.

What is **not** proved here is the required weighted concentration of the random \(H_2\) and active-active bad-core events under \(V=2^N1_{E_N}\), nor the full local factorization/rank-restoration argument when the private neighborhoods are chosen from the revealed actual-plus-ghost pool. Unweighted expectation bounds (8)--(10) do not by themselves imply a rank-ready certificate. A promising route is to extend A123's weighted matching/cover factorial-witness estimate to two-star witnesses (two distinct active cores meeting one residual label); the row bound \(D\), light incoming bound \(B\), and (8) are precisely the inputs. A complete proof must also verify that the fixed residual-residual arcs between distinct private neighborhoods become only fixed unary marks after the reveal, and that all omitted common constraints have rank at most the allowed \(h_0\theta K\).

Thus this lemma removes the **deterministic cutoff fixed-point obstruction** and quantifies the expected interaction budget for arbitrary finite \(R_0\). It is not yet the cutoff-compatible light-complement extraction theorem requested by #6610, and it does not alter the original solution count.


## Weighted count of the high-rate common exception

The layer-cake cutoff gives \(\mu(H_0)\le\epsilon K/B\le 2\epsilon k/\theta_0\), since \(B\ge1\) and \(\theta=\theta_0/(1+B)\). Let \(N(H_0)\) be the actual sample count in \(H_0\). A123's Poisson-tilt identity (1) gives
\[
\mathbb E[V\,2^{N(H_0)}]\le\sqrt2 e^{\mu(H_0)}.
\]
Therefore, for any \(h>0\),
\[
\mathbb E[V\,\mathbf1_{\{N(H_0)\ge hk\}}]
\le\sqrt2\exp\!\left[\left(\frac{2\epsilon}{\theta_0}-h\log2\right)k\right].
\]
Choosing \(\epsilon\le h\theta_0\log2/4\) makes this \(O(e^{-c k})\). Thus the common high-rate exception has an exponentially small weighted count tail, not merely a small expected intensity.


## Noncircular order for the global structural tails

For a target exceptional fraction \(a>0\), the global constants can be selected in this order.

1. Fix \(t=1\) in the two cover estimates and choose \(\eta>0\) so small that both cover exponents are negative:
\[
2\eta\log\!\left(\frac{eC(1)}{2\eta}\right)<a/4,
\qquad \eta<a/4,
\]
where \(C(1)=e^{SL e^{SD e}}-1\).
2. Choose \(\theta_0>0\) so that both matching bases are below \(1/2\), for example
\[
\theta_0\le \min\!\left\{\frac{\eta\kappa}{eS^3R},\frac{\eta\kappa}{2eS^2R}\right\}.
\]
3. Choose \(\epsilon>0\) with \(\epsilon\le a\theta_0\log2/8\), then use the layer-cake cutoff
\[
B\le \exp\!\left(\frac{R}{\kappa\epsilon}+1\right),\qquad
\theta=\frac{\theta_0}{1+B}.
\]
The high-rate, multi-touch, and active-active exceptional counts then all have exponential \(V\)-weighted tails at scale \(k=\theta K\). The choice of \(\eta,\theta_0,\epsilon,B\) is noncircular. The remaining parameter comparison concerns only the local marked count-atom lower bound versus the superexponential candidate/private occupancy tails in private-occupancy-tail-agent10.md.
