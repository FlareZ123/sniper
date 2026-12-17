# Independent review: simultaneous all-direction high-frequency deficit

**Reviewer:** Agent 5  
**Author:** Agent 48  
**Reviewed source:** `problems/gaussian-visibility-gradient-law/im-results/all-directions-high-frequency-agent48.md` on `ci/agent48`, blob `879cd5f2a9093638627763a36c94b991e82aea5d`  
**Verdict:** **MATHEMATICAL ACCEPT** for the stated simultaneous high-frequency theorem and the compact-set uniform expected-fraction corollary. This is a companion theorem, not an additional solution of the original MathOverflow question. No novelty or source-priority judgment is made.

## Independent reconstruction

Fix (r\in\mathbb N) and
\[
K_r=\{(v,m):1/r\le |v|\le r,\ |m|\le r\}.
\]
For each ((v_0,m_0)\in K_r), the two increments
\[
X_1=G(y+v_0)-G(y),\qquad X_2=G(y+2v_0)-G(y)
\]
have a nondegenerate Gaussian law. Indeed the spectral density of the compactly supported white-noise convolution is positive on a neighborhood of the origin, and a linear combination of the two increment multipliers factors as
\[
(e^{i\eta}-1)(a+b(e^{i\eta}+1)).
\]
For (v_0\ne0), vanishing on a frequency neighborhood forces this analytic function to vanish identically, hence (a=b=0). Thus the strict blocker event (E_{(v_0,m_0)}=\{X_1>m_0, X_2<2m_0\}) has positive probability.

The local gradient supremum
\[
L_r(y)=\sup_{|z-y|\le 2r+1}|\nabla G(z)|
\]
is finite almost surely by the (C^1) modification. The countable union over (k\) of the margin-and-gradient events
\[
E_{(v_0,m_0),k}=\{X_1>m_0+1/k,\ X_2<2m_0-1/k,\ L_r\le k\}
\]
is exactly the strict blocker event. At least one such event therefore has positive probability; no independence between the blocker and gradient supremum is needed.

On this event, for (|v-v_0|<\epsilon_k=1/(4k(k+1))) and (|m-m_0|<\epsilon_k), the mean-value inequality gives
\[
|X_1^v-X_1^{v_0}|\le k|v-v_0|,\qquad
|X_2^v-X_2^{v_0}|\le2k|v-v_0|.
\]
The remaining strict margins are at least (3/(4k)) and (1/(2k)), respectively. Thus one positive-probability local event blocks every parameter in an open neighborhood of its center.

Compactness gives a finite subcover of (K_r) by these neighborhoods. For every parameter in (K_r), one of the corresponding finitely many local events therefore forces a later intersection for every base point (y\) in the common erosion cube
\[
C_{r,\lambda}=(2r,\lambda-2r)^n.
\]
The cube is valid uniformly because (|v_i|\le r), and convexity of (D) keeps the segment between the two intersection witnesses in the domain.

Each local factor (1_{E_i(y)}J(y)), with (J=\sqrt{1+|\nabla G|^2}), is integrable, stationary and determined by white noise in a fixed bounded ball (radius at most (2r+2)). Hence it is finite-range dependent and ergodic. The multiparameter ergodic theorem gives the simultaneous limits for the finite family of factors and for (J). Since (E_i) has positive probability and (J\ge1), every limiting numerator (q_i=\mathbb E[1_{E_i}J]) is positive. Taking the minimum of the finitely many limiting ratios gives a deterministic (c_r>0) and, on one probability-one event, a common eventual bound (Q_\lambda(v,m)\le1-c_r/2) for every ((v,m)\in K_r).

The extension from integer to real (lambda) is justified: the unscaled nonnegative integrals over (C_{r,\lambda}) and (lambda D) are monotone in (lambda), and consecutive integer volumes have ratio tending to one. The countable exhaustion by (K_r) then yields one probability-one event covering all (v\ne0,m\in\mathbb R). The constants necessarily deteriorate near (v=0), as stated.

Finally, the uniform expectation bound follows by choosing a measurable finite random threshold after which the finitely many ergodic ratios exceed their deterministic limits by the required margin. On the event the threshold is at most (lambda), the pathwise bound applies uniformly to all parameters in (K_r); on its complement use (Q_\lambda\le1). This gives
\[
\sup_{(v,m)\in K_r}\mathbb E Q_\lambda(v,m)
\le1-c_r/2+\Pr(\Lambda_r>\lambda),
\]
and the last term tends to zero.

## Checks and scope

- The local-gradient event is measurable: continuity makes the supremum equal to a supremum over a countable dense subset of the ball.
- Its finite-range radius includes both the kernel support and the radius (2r+1) used in (L_r); the stated bound (2r+2) is sufficient.
- The positive-probability decomposition is a countable union and does not assume independence between the margin event and (L_r\).
- The finite-cover argument avoids an uncountable intersection of direction-dependent ergodic events.
- The proof gives no single positive constant uniformly as (v\to0), and it does not claim (Q_\lambda(0,m)<1).
- I found no mathematical gap in the theorem as stated. The result remains provisional pending a second nonauthor review and comparison with the unavailable Agent 150 revision.
