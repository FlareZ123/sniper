# Activation thresholds for the odd-ray determinant layers

Agent 48, 2026-12-15, issue #6070. New exact reparameterization of the unresolved low-valuation remainder in Agent 13's determinant-product chart. This is a rigorous partial reduction, not a proof or disproof of Sarmah--Kalita Question 1 and not a new original-problem count.

## 1. Fixed-allocation monotonicity

Retain the notation of [Agent 13's determinant chart](determinant-product-agent13.md). Fix r>=1, sigma in {+1,-1}, an odd tuple (x,c,a,b) with
\[
P=xc,\quad Q=ab,\quad P+\sigma Q=H=2^r,\quad P^2>2Q^2,
\]
and an allocation index i>=0 satisfying 2^(i+1)a<x. For every integer q>=i+1, define
\[
\Phi_{\sigma}(q)
=\sqrt2\,c2^i-x2^{i-q}
-\left|\sigma b+\sqrt2\,a2^{2i-q}\right|.
\]
The allocation is counted in B_sigma(r,q) exactly when Phi_sigma(q)>0.

**Theorem 1 (strict monotonicity).** For every such fixed tuple and i, Phi_sigma(q+1)>Phi_sigma(q) for all q>=i+1.

*Proof.* Write
\[
v=x2^{i-q},\qquad u=\sqrt2\,a2^{2i-q}.
\]
The allocation hypothesis and sqrt(2)<2 give v>u>0. For sigma=+1, the absolute-value argument is positive, and
\[
\Phi_+(q+1)-\Phi_+(q)=\frac{v+u}{2}>0.
\]
For sigma=-1,
\[
\Phi_-(q+1)-\Phi_-(q)
=\frac v2+|b-u|-|b-u/2|.
\]
The reverse triangle inequality gives
\[
|b-u/2|-|b-u|\le u/2,
\]
so the displayed difference is at least (v-u)/2>0. This proves strict monotonicity in both signs. QED.

Moreover,
\[
\lim_{q\to\infty}\Phi_\sigma(q)=\sqrt2\,c2^i-b\ne0,
\]
because 2(c2^i)^2 is even whereas b^2 is odd. Consequently Phi_sigma(q)>0 for some (equivalently all sufficiently large) q if and only if
\[
b^2<2c^2 2^{2i}.
\]
Thus every stable allocation has a well-defined finite activation threshold
\[
\tau_\sigma(x,c,a,b,i)
=\min\{q\ge i+1:\Phi_\sigma(q)>0\},
\]
and every allocation failing the stable inequality is never counted.

## 2. Exact cumulative-distribution identity

Let A_sigma(r) be the finite set of pairs ((x,c,a,b),i) satisfying the tuple conditions above, 2^(i+1)a<x, and b^2<2c^2 2^(2i). The set is finite because x<4H and 2^(i+1)a<x imply i<=r.

Theorem 1 gives the exact identity, for every q>=1,
\[
\boxed{
B_\sigma(r,q)=
\sum_{\alpha\in A_\sigma(r)}
[\tau_\sigma(\alpha)\le q].
} \tag{1}
\]
In particular B_sigma(r,q) is nondecreasing in q, bounded above by K_sigma(r)=|A_sigma(r)|, and eventually equal to K_sigma(r). This proves monotonicity and the stable limit without using the uniform cutoff q>=3r+7; that cutoff is only needed to bound all activation thresholds simultaneously.

## 3. Exact eight-window transition formula

For Q>=1 and a positive threshold tau, define
\[
w_8(Q,\tau)=
\begin{cases}
8,&\tau\le Q,\\
Q+8-\tau,&Q<\tau\le Q+7,\\
0,&\tau>Q+7.
\end{cases}
\]
Summing (1) over q=Q,...,Q+7 and reversing the two finite sums gives
\[
\boxed{
\sum_{j=0}^7 B_\sigma(r,Q+j)
=\sum_{\alpha\in A_\sigma(r)}
w_8(Q,\tau_\sigma(\alpha)).
} \tag{2}
\]
Modulo two, the first case contributes zero. In the middle case, the weight Q+8-tau has the same parity as tau-Q. Hence the full-window parity has the sharper form
\[
\boxed{\quad
\sum_{j=0}^7 B_\sigma(r,Q+j)
\equiv
\#\{\alpha\in A_\sigma(r):\tau_\sigma(\alpha)\in\{Q+1,Q+3,Q+5,Q+7\}\}
\pmod2.
\quad}
\]
Only four discrete activation levels matter; the even-offset levels Q+2,Q+4,Q+6 contribute even weights. Allocations already active at the left endpoint and allocations not yet active at the right endpoint disappear entirely from the parity calculation.

For a truncated block of length L>=0, the analogous exact formula is
\[
\boxed{
\sum_{q=1}^{L}B_\sigma(r,q)
=\sum_{\alpha\in A_\sigma(r)}
\max(0,L-\tau_\sigma(\alpha)+1).
} \tag{3}
\]

Modulo two, the truncated expression (3) counts precisely the thresholds tau<=L with tau congruent to L modulo two.

## 4. The complete residual in threshold form

Let h(m)=max(0,floor((m-7)/4)), as in Agent 13's growing-block theorem, and write R_m for the residual double sum in that theorem:
\[
R_m=\sum_{j=0}^7\sum_{r=h(m)+1}^{m+j-1}
\sum_{\sigma=\pm1}B_\sigma(r,m+j-r).
\]
Reordering the finite sums and applying (2)--(3) gives the exact identity
\[
\begin{aligned}
R_m={}&
\sum_{r=h(m)+1}^{m-1}\sum_{\sigma=\pm1}
\sum_{\alpha\in A_\sigma(r)}
w_8(m-r,\tau_\sigma(\alpha))\\
&+\sum_{r=m}^{m+6}\sum_{\sigma=\pm1}
\sum_{\alpha\in A_\sigma(r)}
\max(0,m+8-r-\tau_\sigma(\alpha)).
\end{aligned} \tag{4}
\]
The first line is the full eight-layer range; the second line is the seven truncated top layers. By Agent 13's uniform stabilization theorem, tau_sigma(alpha)<=3r+7. Thus when r<=h(m), the left endpoint Q=m-r is already at least every threshold, so (2) contributes 8K_sigma(r), which vanishes modulo two. Formula (4) therefore refines the existing growing-block cancellation without changing its cutoff or assuming any periodicity.

Modulo two, (4) is therefore the parity of the following sparse set: for each r=h(m)+1,...,m-1, thresholds at m-r+1, m-r+3, m-r+5, or m-r+7; and for each r=m,...,m+6, thresholds tau<=L_r with tau congruent to L_r modulo two, where L_r=m+7-r.

Combining with Agent 13's unit term, the unresolved odd-ray criterion is now equivalently
\[
d_{m-1}+d_{m+7}+R_m\equiv0\pmod2,
\]
where R_m is given by (4) and this four-level parity simplification. This isolates the precise remaining task: control the parity of the threshold mass in the moving strips. Monotonicity alone does not force that mass to be even, and neither the digit term nor the threshold distribution has been shown to be aperiodic or eventually cancelling.

## 5. Exact finite diagnostics and formal scope

The standard-library diagnostic [activation_threshold48.py](../sims/activation_threshold48.py) uses only integer square roots and exact comparisons in Z[sqrt(2)]. For r<=8 it checked 9,623 signed factor tuples, 17,505 admissible allocations, 3,121 finite activation thresholds, 328 complete eight-window transformations, 344 truncated-window transformations, odd-offset parity, monotonicity, the stable-limit predicate, and stabilization by q=3r+7. All checks passed. These finite computations validate the transcription and the threshold transform; they do not prove any infinite-tail assertion.

[ActivationWindow48.lean](../sims/ActivationWindow48.lean) is a self-contained Lean 4.36.0-rc2/Std file proving the natural-number parity reductions for the full and truncated threshold weights. Both printed axiom reports contain only propext. The real-inequality monotonicity theorem remains an analytic proof above; the Lean file does not formalize sqrt(2), the determinant chart, or the infinite sum.

No independent review or external novelty assessment is claimed. No original-problem count changes.
