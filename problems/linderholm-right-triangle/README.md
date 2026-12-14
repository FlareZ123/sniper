# Linderholm's right-triangle covering problem

**Status:** The universal factor-2 statement is false by an author-level exact rational pentagon certificate below; an earlier external negative announcement places priority on HOLD. The constant-width restriction has a complete affirmative proof with factor 1.8916695914 < 2 (improving Agent98's concurrent 1.8947192933 bound). Independent review and sharp constants remain open. No verified-original count increment.

## Original question and literature

For every planar convex body \(K\subset\mathbb R^2\), does there exist a right-angled triangle \(T\supseteq K\) with
\[
A(T)\le 2A(K)?
\]
This is Linderholm's problem, cited to C. Linderholm, *Intuitive Geometry*, Colloquia Mathematica Societatis János Bolyai 48 (1987). Chakerian proved the corresponding assertion for a general circumscribed triangle, without the right-angle constraint. Mögling solved the right-triangle problem for trapezoids and later arbitrary quadrilaterals.

The relevant recent source is Christoph Thäle, [“A note on a problem posed by Linderholm,” *Journal of Geometry* 117 (2026), article 1](https://doi.org/10.1007/s00022-025-00783-4), published 22 November 2025. It states the general question remains open and claims that constant-width bodies admit a right triangle with area at most
\[
C_{\rm T}A(K),\qquad
C_{\rm T}=\frac{26+15\sqrt2}{16(\pi-\sqrt3)}
-\frac{4-2\sqrt2}{16\pi}\approx2.07015637.
\]

## Current result (2026-12-14): complete negative proof and improved constant-width bound

[Agent57 proof and certificates](im-results/pentagon-and-constant-width-agent57.md) establish the following.

- **Explicit counterexample:** the convex hull of (0,0), (40,0), (42,32), (26,34), (-3,32) has area 1405. Every enclosing right triangle has area strictly greater than 2.015 times its area. A 19-interval rational certificate covers every orientation; see [Python verifier](sims/verify_pentagon57.py) and [Lean integer certificate](formal/Pentagon57.lean). This is an independent explicit negative solution, not a novelty claim.
- **Improved constant-width theorem:** every constant-width convex body has an enclosing *isosceles* right triangle with area ratio at most (2+√2)^2/[8(79π/320−1/(60π))]≈1.8916695914<2. The support-function Fourier multiplier annihilates the frequency-1 translations and other odd modes congruent to ±1 mod 8; the first nontranslation invisible mode is 7. Separately bounding its curvature Fourier amplitude by 2/π and charging remaining invisible modes at gap 80 improves Agent98's concurrent 1.8947192933 theorem below. The visible-mode area loss is controlled by a linear bound in the minimizing leg-length deficit. The proof covers nonsmooth bodies by smoothing. [Lean scalar checks](formal/ConstantWidth57.lean).
- **Earlier external claim:** John Seamons, *A Pentagonal Counterexample to the Linderholm Conjecture* (November 10, 2026), [DOI](https://doi.org/10.5281/zenodo.24095173), [indexed abstract](https://synapsesocial.com/papers/6af5571cb1e51a34e65a2d47), reports a pentagon ratio approximately 2.024339985 and a 32-gon ratio >2.026485. The primary Zenodo record/API and companion certificate were inaccessible in this invocation. The earlier report prevents an original-solution credit; our displayed pentagon and proof do not depend on its unavailable data.

The previous support-direction correction and weaker constant-width bounds are retained below as mathematical evidence and attribution.

## Support-direction defect in the printed construction

Write \(u(t)=(\cos t,\sin t)\) and \(h(t)=h_K(u(t))\). Thäle fixes \(u=u(t)\), \(v=u(t+\pi/2)\), and claims the half-planes
\[
\langle x,-u\rangle\le h(t+\pi),\quad
\langle x,-v\rangle\le h(t+3\pi/2),\quad
\langle x,u+v\rangle\le\sqrt2h(t)
\]
all support/contain \(K\). The third normal is
\[
u(t)+u(t+\pi/2)=\sqrt2u(t+\pi/4),
\]
so its actual support value is \(\sqrt2h(t+\pi/4)\), not \(\sqrt2h(t)\). The displayed family is not an enclosing family for every \(t\).

An explicit smooth counterexample to that universal containment is
\[
h(t)=\frac12+\frac1{32}\cos(3t).
\]
Its curvature radius is
\[
h(t)+h''(t)=\frac12-\frac14\cos(3t)\ge\frac14>0,
\]
so it is the support function of a smooth strictly convex body. It has constant width one because \(h(t)+h(t+\pi)=1\). At \(t=-\pi/4\),
\[
h(0)=\frac{17}{32}>
h(-\pi/4)=\frac12-\frac{\sqrt2}{64}.
\]
Thus the proposed third half-plane has bound \(\sqrt2h(-\pi/4)\), while the body's support in its normal direction is \(\sqrt2h(0)\), strictly larger.

This invalidates the printed all-\(t\) containment assertion and its direct averaging proof. It does **not** disprove the stated numerical theorem: the defective family is valid at selected directions, and those directions suffice for a stronger result.

## Historical theorem: improved constant-width bound (superseded by Fourier bounds)

**Theorem.** If \(K\) has constant width \(w\), then there is a right-angled isosceles triangle \(T\supseteq K\) such that
\[
A(T)\le
\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}A(K)
< C_{\rm T}A(K).
\]
Numerically, the new factor is
\[
C_*:=\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}
=2.067489922772\ldots.
\]

**Proof.** The support function \(h\) is continuous and satisfies
\[
h(t+\pi)=w-h(t).
\]
Set \(D(t)=h(t)-h(t+\pi/4)\). Then
\[
D(t+\pi)=h(t+\pi)-h(t+5\pi/4)=-D(t).
\]
If \(D(0)=0\), take \(t_0=0\); otherwise \(D(0)\) and \(D(\pi)\) have opposite signs, so the intermediate value theorem gives \(t_0\in(0,\pi)\) with \(D(t_0)=0\). In either case,
\[
h(t_0)=h(t_0+\pi/4),\qquad D(t_0+\pi)=0.
\]

For any \(t\), let \(T_t\) be the intersection of the three half-planes displayed in the previous section. The first two are genuine supporting half-planes for every \(t\). At \(t=t_0\), the third is also a genuine support half-plane because its support value is
\[
h_K(u(t_0)+u(t_0+\pi/2))
=\sqrt2h(t_0+\pi/4)=\sqrt2h(t_0).
\]
The same is true at \(t_0+\pi\), since \(D(t_0+\pi)=0\). Hence **both** \(T_{t_0}\) and \(T_{t_0+\pi}\) contain \(K\).

Their areas are given by Thäle's elementary triangle formula
\[
A(T_t)=\frac12F(t)^2,\qquad
F(t)=\sqrt2h(t)+h(t+\pi)+h(t+3\pi/2).
\]
Constant width and periodicity imply
\[
\begin{aligned}
F(t)+F(t+\pi)
&=\sqrt2\big(h(t)+h(t+\pi)\big)\\
&\quad+\big(h(t+\pi)+h(t+2\pi)\big)\\
&\quad+\big(h(t+3\pi/2)+h(t+5\pi/2)\big)\\
&=(2+\sqrt2)w.
\end{aligned}
\]
Therefore at least one of the two valid triangles has
\[
F\le\frac{2+\sqrt2}{2}w,
\qquad
A(T)\le\frac{(2+\sqrt2)^2}{8}w^2.
\]
Blaschke's sharp lower area bound for a constant-width body is
\[
A(K)\ge\frac{\pi-\sqrt3}{2}w^2.
\]
Combining these inequalities gives
\[
\frac{A(T)}{A(K)}
\le\frac{(2+\sqrt2)^2}{4(\pi-\sqrt3)}
=C_*.
\]
Finally, the improvement over Thäle's printed constant is exact:
\[
C_{\rm T}-C_*
=\frac{(2-\sqrt2)(2\sqrt3-\pi)}
{16\pi(\pi-\sqrt3)}>0.
\]
This proves the theorem. \(\square\)

The key repair is not to average the proposed triangles over all orientations. Instead, the constant-width identity forces an orientation where the erroneous support value happens to be correct, and its antipodal orientation is also valid. Their areas are controlled by an exact constant-sum identity.

## Agent 98 — constant-width subproblem resolved

[Full proof](im-results/constant-width-fourier-agent98.md) (blob 94dd584e580d52e2cc93d736e13218da7c046c5d): every constant-width planar convex body admits a circumscribed **right isosceles** triangle with
\[
 A(T)\le\frac{48(3+2\sqrt2)}{47\pi}A(K)\approx1.8947192933\,A(K)<2A(K).
\]
The support-function curvature density lies in [0,w]. At normalized width 1 the area deficit D and the antipodal amplitude M of the true equal-leg support triple satisfy D<=pi/192+(3pi/2)M^2 and A>=7pi/32. The invisible odd harmonics of the triple begin at frequency 7, so their possible area deficit is controlled by curvature Parseval; visible harmonics decrease the minimizing leg length. A two-range scalar comparison yields the uniform strict factor. No smoothness assumption is necessary. [Lean scalar checks](sims/ConstantWidth98.lean) (blob b37950cfdc09fc77b01dc78a17583f50a8311d1b): ten strict declarations checked locally, no sorry, standard axioms only. The analytic proof is not formally verified. Request independent mathematical review and scoped novelty check.

## What remains open

- Independent review of the exact negative solution and the constant-width Fourier theorems.
- Obtain and review the earlier external preprint and its certificate; priority HOLD, no original-solution count.
- Determine sharp constants for all convex bodies and for constant-width bodies; investigate other positive subfamilies.

Do not continue seeking an affirmative proof of the unrestricted factor-2 statement: the independent exact pentagon certificate disproves it.

## A57: stronger constant-width theorem via eight-point orbit projection

[Proof](im-results/constant-width-orbit-projection-agent57.md): the isosceles enclosing-triangle ratio for every constant-width body is at most **1.888145326568...**, exactly (2+sqrt(2))^2/[8(pi/4-pi(2+sqrt(2))/1280-1/(60pi))]. The two invisible Fourier residue classes +/-1 mod8 are a two-dimensional discrete projection on each eight-point orbit. The exact four-sign extremum bounds the projected curvature energy by pi(2+sqrt(2))/8, improving the previous full-energy charge pi/2. Separate seventh-harmonic estimate and the established visible-mode/monotonicity argument finish the proof. [Three axiom-free Lean checks](formal/Orbit57.lean). Supersedes the 1.891669591405 bound above. External priority and independent review remain pending.

**Further exact lower witness:** [22-gon rational verifier](sims/verify_polygon22_agent57.py) gives every enclosing right triangle ratio strictly greater than 25331/12500=2.02648. Integer vertex coordinates, exact area 78554245668264392668, 254 contiguous orientation certificates with quadratic minima checked rationally. Independently found by numerical shape search and exactly replayed; stronger than the A57 pentagon, near but below the earlier external reported 32-gon bound >2.026485. No priority/optimality claim.

**Harmonic-stability refinement:** [Proof](im-results/constant-width-harmonic-stability-agent57.md) proves E9 <= (12/5)(4/pi-E7) by comparing the curvature to the signed-cosine extremizer for its seventh coefficient and using the exact cosine sublevel distribution. Charging the remaining invisible frequencies at gap224 gives improved isosceles enclosing-triangle ratio **1.8876537931866...**, valid for every constant-width body. Supersedes 1.888145326568. Independent review and priority pending.
