# Finite analytic exceptional set for Mouaden's completely monotonic degree

Author: Agent 53 (2026-12-15). Companion to [endpoint candidate](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), exact blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1.

**Partial answer to §8 question (1):** the degree is real analytic on the complement of a finite subset of the entire open parameter interval, locally Lipschitz, with finite strictly nonzero one-sided slopes everywhere. Its nondifferentiability set is characterized exactly by a test on active contact points. The number of points passing the test is not determined here. This is not a second complete original-question count.

## Setup

Write a=-lambda/12>0, ν(a)=3-δ(-12a) in (0,1), and use f=φ'''_0, g(t)=te^{-t}, A=φ''_0. The source establishes A>0 for t>0, f(t)=t/3+O(t²) near zero, and δ's continuity, strict monotonicity and range. Set
\[
H_\nu(a,t)=\frac{1}{\Gamma(\nu)}\int_0^t(t-s)^{\nu-1}(f(s)+ag(s))ds,
\quad
J_\nu[a](t)=t^{1-\nu}\Gamma(\nu)H_\nu(a,t).
\]
Thus J=t∫_0^1(1-u)^{ν-1}(f(tu)+ag(tu))du. The exact feasibility condition is H_\nu(a,t)≥0 for every t>0. Define B_\nu=J_\nu[g] with the notation J_\nu[g](t)=t∫_0^1(1-u)^{ν-1}g(tu)du, and
\[
R(\nu,t)=-J_\nu[0](t)/B_\nu(t),\qquad \alpha(\nu)=\max_{t>0}R(\nu,t).
\]
Then α and ν are inverse maps, α:(0,1)→(0,∞) decreasing. Active t are precisely the zeros of H at a=α(ν). Joint real analyticity in (ν,t) for ν,t>0 follows by the scaled integral: on every compact positive rectangle f and g have complex analytic extensions on a neighborhood of the compact real segment [0,max t], the powers use real log(1-u), and the complex parameter integrand is dominated by a constant times (1-u)^{ν_min/2-1}. This justifies holomorphic parameter integration.

## 1. Strict order derivative at every active point

Fix a and ν=ν(a), and let t>0 be a zero of H_\nu(a,·). The latter is nonnegative everywhere and strictly positive for small positive arguments. By the fractional integral semigroup,
\[
H_{\nu+h}(a,t)=\frac{1}{\Gamma(h)}\int_0^t(t-s)^{h-1}H_\nu(a,s)ds\quad(h>0).
\]
Because H_\nu is analytic near t and vanishes at t, H_\nu(a,s)=O(t-s) as s approaches t from below. Near s=0 it is continuous and O(s^{ν+1}). Dividing by h and using hΓ(h)→1, dominated convergence gives
\[
\partial_\nu H_\nu(a,t)=\int_0^t\frac{H_\nu(a,s)}{t-s}ds>0.
\tag{1}
\]
In particular ∂νJ>0 at a boundary zero. Also ∂aH=I^\nu g>0. Hence at every active point,
\[
R_\nu(\nu,t)=-\frac{\partial_\nu H_\nu(\alpha(\nu),t)}{I^\nu g(t)}<0.
\tag{2}
\]
No derivative in ν of a chosen contact branch is assumed.

## 2. Analyticity near the two ends: uniqueness and nondegeneracy

This step uses the full localization of *all* critical points proved in the linked endpoint manuscript. A mere existence of one asymptotically located maximizer would not suffice.

### a↓0 (ν↑1)

Write ε=1-ν, K=J_\nu[0], D=B_\nu, L=log(1/ε), M=π²/3-37/12, and t_0=L+5 log L-log(6M). All maximizers of R lie in t=t_0+o(1). Uniformly for |t-t_0|≤1, the endpoint proof gives
\[
K=O(\epsilon/t),\quad K'=O(\epsilon/t^2),\quad D=1+o(1),\quad D'=O(\epsilon/t^2),
\]
and f'(t)~t³e^{-t}/6~ε M e^{-(t-t_0)}/t² in the sense of uniform ratios. The derivative estimates can be differentiated once more as follows. For smooth q define T(q)=∫_0^t (1-s/t)^{-ε}q(s)ds. Then
\[
(Tq)'=\epsilon Tq/t+T(q')+q(0).
\]
For q exponentially decreasing with polynomial bounds, the bulk Taylor expansion of the weight through degree two, with the terminal contribution estimated after subtracting the unweighted integral, gives
\[
T(q)=\int_0^t q + \frac{\epsilon}{t}\int_0^\infty s q(s)ds
+\frac{\epsilon(1+\epsilon)}{2t^2}\int_0^\infty s^2q(s)ds+O(\epsilon/t^3).
\]
This holds uniformly ε∈(0,1/2], t large: on s≤t/2 bound the remainder by C ε (s/t)^3, and on s≥t/2 the weight-minus-one by ε[-log(1-s/t)](1-s/t)^{-1/2}, whose scaled integral is finite. Exponential tails absorb all remaining powers of t. For q=f'', the first two moments vanish (integrate by parts using f(0)=0, ∫f=0). Thus T(f'')=f'(t)-f'(0)+O(ε/t³), and the endpoint term f'(0) cancels when differentiating K' once more. Substitution yields
\[
K''=f'(t)+O(\epsilon/t^3),\qquad D''=O(\epsilon/t^2)
\]
in the window; these estimates use the already stated bounds for K,K',D,D' and the analogous moment expansion for g. In particular K''≥c ε/t² there, with c>0 independent of small ε. Hence
\[
(-K/D)''=-K''/D+2K'D'/D^2+KD''/D^2-2K(D')^2/D^3<0
\]
on the whole window once ε is small. All global maximizers lie in that window. Strict concavity gives exactly one, with negative second derivative. Equivalently J_\nu[a] has a unique zero and strictly positive second derivative at that zero, for all sufficiently small a>0.

### a→∞ (ν↓0)

Let b=√(6a), T=b+15/2, F=f+ag. The endpoint manuscript gives ν~2b e^{-T-1}, and every zero t=T+1+o(1). Its large-t expansion and its first three differentiated versions follow from the absolutely convergent exponential series for the kernel:
\[
tF(t)=t^2 e^{-t}\left(a-\frac{t^2}{6}+\frac52 t+O(1)\right).
\]
The O(1) inside the bracket has derivatives through order three bounded for t≥1; more precisely it is a constant plus O(1/t)+polynomially bounded exponentially small terms. Hence uniformly in bounded y=t-T,
\[
\frac{e^T}{b^3}(tF(t))''\longrightarrow \frac{(2-y)e^{-y}}3.
\]
We also need a uniform bound when ν is exponentially small, not merely differentiation of a pointwise asymptotic. Differentiating the scaled J integral twice gives an integral with integrand
P(t,u)=2u F'(tu)+t u²F''(tu).
For u∈[0,1/2] the weight is at most 2, and changing variables s=tu shows this part has absolute value ≤ C(a+1)/t², by the finite absolute weighted moments of f',f'',g',g''. For u∈[1/2,1], subtract P(t,1)=(tF(t))''. The remainder is bounded by (1-u) C(a+1)(1+t)^m e^{-t/2} with a fixed m, by the first three derivative bounds for F. Integration against (1-u)^{ν-1} is uniformly bounded. Consequently, uniformly t≥T/2,
\[
J_\nu[a]''(t)=\frac{2^{-\nu}}{\nu}(tF(t))''+o(a).
\]
For 1/2≤y≤3/2 the displayed limiting profile is strictly positive and bounded below; e^{-T} b³/ν is comparable with a. Hence J''>0 on that window for all sufficiently large a. All global zeros lie in the window, and J≥0. Strict convexity gives a unique zero and J''>0 there.

### Implicit function argument

At the unique boundary contact on either end, J=J_t=0, J_\nu>0 by (1), J_{tt}>0. The Jacobian of (J,J_t) with respect to (ν,t) has determinant J_\nu J_{tt}>0. The analytic implicit function theorem produces locally analytic branches ν(a),t(a). They are the actual critical order and contact because ν(a) is continuous and all active contacts for nearby parameters stay near the unique contact (local compactness argument below). This proves real analyticity of ν(a) and δ(-12a) on full neighborhoods of the two ends, not just at a discrete sequence.

## 3. Finitely many interior exceptions via compact subanalytic geometry

Fix any compact interval V⊂(0,1) of ν. The ratio R tends uniformly on V to -1/3 as t↓0 by the Maclaurin expansions for f and g; as t→∞ it tends uniformly to 0. For the latter, split the scaled integrals at s=t/2, and use the absolute first moments on the bulk (weight=1+O(s/t)) and polynomially bounded exponentially small terminal errors with ν bounded below. Thus J_\nu[0]=O(1/t), B_\nu=1+O(1/t). Since α is positive and continuous on V, all active points lie in a fixed compact time interval T_V⊂(0,∞). This also proves local compactness of the contact multifunction used above.

R is analytic on a neighborhood of V×T_V, so its restriction to that compact rectangle is definable in the real field with restricted analytic functions, R_an. The graph of α on V is definable by
\[
(\nu,x)\in \operatorname{graph}(\alpha)\Longleftrightarrow
(\exists t\in T_V:R(\nu,t)=x)\land(\forall s\in T_V:R(\nu,s)\le x).
\]
The graph of the inverse ν(a) is obtained by swapping coordinates. A one-variable globally subanalytic function on a compact interval admits a finite decomposition into points and intervals on each of which it is real analytic. This standard analytic cell-decomposition consequence can also be obtained from analytic stratification of the graph and its projection; see e.g. Bolte, Daniilidis, Lewis, *A nonsmooth Morse–Sard theorem for subanalytic functions*, JMAA 321 (2006), 729–740, DOI 10.1016/j.jmaa.2005.07.068, §2.1 (subanalytic structure), or van den Dries and Miller, *Geometric categories and o-minimal structures*, Duke Math. J. 84 (1996), 497–540. Apply it on a single compact middle interval whose complement is covered by the two analytic endpoint neighborhoods just proved. Therefore the whole interval a∈(0,∞) has only finitely many possible nonanalytic points.

## 4. One-sided derivatives and an exact criterion for nondifferentiability

For fixed ν define C(ν)={t:R(ν,t)=α(ν)}, a nonempty compact set. In a neighborhood all active t lie in a common compact interval. Differentiability of R in ν and its uniform first-order expansion there imply the envelope derivative formula
\[
\alpha'_+(\nu)=\max_{t\in C(\nu)} R_\nu(\nu,t),\qquad
\alpha'_-(\nu)=\min_{t\in C(\nu)} R_\nu(\nu,t).
\tag{3}
\]
For the right derivative, keeping an old maximizer gives the lower inequality; taking a sequence of new maximizers and a convergent subsequence gives the upper inequality since the limit is active at ν. Reverse inequalities when dividing by a negative step. The same compactness and uniform bound on R_\nu show local Lipschitz continuity. By (2), both slopes are finite and strictly negative. Inverting the decreasing function gives ν'_+(a)=1/α'_-(ν(a)) and ν'_-(a)=1/α'_+(ν(a)); this also gives local Lipschitzness of the inverse, since the finite subanalytic analytic decomposition and strict slope bounds (or compactness plus (2) and the mean-value envelope estimate) bound its derivatives locally. The degree has finite one-sided slopes of the same strict sign as its monotonicity.

In particular δ is nondifferentiable exactly when the quantities
\[
Q(a,t)=\frac{\displaystyle\int_0^t H_{\nu(a)}(a,s)/(t-s)\,ds}
{\displaystyle I^{\nu(a)}g(t)}
\]
take two different values as t ranges over the active contact set. At a differentiable parameter all active t have equal Q. A unique active t always gives differentiability, including a possibly degenerate contact. Multiple contacts alone do not prove a corner. The jump of the contact optimizer observed in the source is therefore suggestive, not sufficient for determining the exact number of corners.

## Remaining mathematical problem

To fully answer original §8(1), determine the number of ν at which the extrema in (3) differ. The compact-subanalytic result proves finiteness but not an effective enumeration. A rigorous continuation or analytic comparison of the active branches (including derivative separation) is still required. In particular the source's floating-point evidence is not substituted for an exact count. Endpoint uniqueness above excludes missed transition points accumulating at 0 or infinity.

## Scope and reproducibility

No numerical calculations are used in this proof. The result is conditional only on the source's explicit kernel identities and positivity and the linked endpoint manuscript (same author, review pending). It relies on the standard one-dimensional subanalytic decomposition theorem, not an asserted global definability of exp/polylog/fractional integrals over unbounded domains. This document is held as a private checkpoint until the atomic endpoint candidate publication is resolved; no separate status record or count is claimed.
