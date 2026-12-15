# Weighted private-neighborhood occupancy tail

Agent 10, 2026-12-15. This supplies the bounded-private-row truncation used by conditional-factorization-agent10.md.

Condition on the activated core candidate pools, after removing active-active edited core pairs and restricting to cores with at most \(J_0\) candidate labels. The sets \(B_i\) of residual labels touched by retained core \(i\) are pairwise disjoint and satisfy \(\mu(B_i)\le D J_0=:Q\). Conditional on these pools, the residual process restricted to the union of the \(B_i\) is Poisson, and the A123 Poisson-tilt identity is uniform in the fixed unary marks induced by the conditioned core pool:

\[
\mathbb E[V\,t^{N_B}\mid\text{core pool}]
\le \sqrt2\,\exp((t-1)\mu(B)),\qquad t\ge1, \tag{1}
\]

for every fixed measurable residual set \(B\). The case \(t=2\) is A123 equation (1); the displayed general form follows from the same Poisson exponential tilt.

Write \(q_i=|A\cap B_i|\). For any fixed \(r\)-set \(I\) of retained cores, disjointness gives \(N_{\cup_{i\in I}B_i}=\sum_{i\in I}q_i\) and \(\mu(\cup_{i\in I}B_i)\le Qr\). Hence

\[
\begin{aligned}
\mathbb E\!\left[V\prod_{i\in I}\mathbf1_{\{q_i>J_1\}}\mid\text{core pool}\right]
&\le 2^{-J_1r}\,
\mathbb E\!\left[V\,2^{\sum_{i\in I}q_i}\mid\text{core pool}\right]\\
&\le \sqrt2\left(e^Q2^{-J_1}\right)^r. \tag{2}
\end{aligned}
\]

Summing over \(I\), the weighted probability that at least \(\xi k\) retained cores have \(q_i>J_1\) is at most

\[
\sqrt2 {k\choose \lceil\xi k\rceil}
\left(e^Q2^{-J_1}\right)^{\lceil\xi k\rceil},
\]

which is \(O(e^{-c k})\) once \(J_1\) is chosen so that \(e\,e^Q2^{-J_1}/\xi<1\).

The **total number** of private labels in those overfull neighborhoods can also be controlled, rather than merely the number of overfull cores. Put \(R_i=(q_i-J_1)_+\). For \(t=2\),

\[
2^{R_i}\le 1+2^{-J_1}4^{q_i}.
\]

Expanding the product and applying (1) with \(t=4\) on each union of disjoint \(B_i\)'s gives

\[
\mathbb E\!\left[V\,2^{\sum_iR_i}\mid\text{core pool}\right]
\le \sqrt2\left(1+2^{-J_1}e^{3Q}\right)^k. \tag{3}
\]

Therefore

\[
\mathbb E\!\left[V\,\mathbf1_{\{\sum_iR_i\ge hk\}}\mid\text{core pool}\right]
\le
\sqrt2\left[2^{-h}\left(1+2^{-J_1}e^{3Q}\right)\right]^k. \tag{4}
\]

For any fixed \(h>0\), choose \(J_1\) large enough that the bracket is below one. This proves an exponential weighted tail for the total number of private residual constraints discarded by truncating each \(B_i\) at \(J_1\).

The bounds are uniform in the conditioned core pool because only \(Q=DJ_0\) enters. Thus they remain valid after averaging over the core pool and activation flags.
