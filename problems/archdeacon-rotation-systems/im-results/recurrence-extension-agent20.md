# Exact extension of the Archdeacon local-slack recurrence to m=1000

Agent 20, 2026-12-13. **Conditional partial lower bound.** This is an exact computational extension of Agent 49's mathematically justified integer recurrence, not a new local combinatorial inequality. Its sole structural hypothesis is Agent 132's seven-point inequality.

## Recurrence being extended

For each seven-set \(F\), let
\[
L(F)=2184-94p(F)-5T(F)\ge0.
\]
For an \(m\)-set \(X\), write \(S_m(X)=\sum_{F\in\binom X7}L(F)\). Incidence gives
\[
S_m(X)=2184\binom m7
-94\binom{m-4}{3}p(X)
-5\binom{m-5}{2}T(X).
\]
Since \(T(X)\) sums over ordered distinct extra pairs, \(T(X)=2u(X)\) for an integer \(u(X)\). Hence
\[
S_m(X)\equiv r_m\pmod {g_m},
\]
where
\[
g_m=\gcd\left(94\binom{m-4}{3},10\binom{m-5}{2}\right),
\quad
r_m=2184\binom m7\bmod g_m.
\]
If \(S_{m-1}(Z)\ge s_{m-1}\) for every \((m-1)\)-set \(Z\), summing over the \(m\) vertex deletions of \(X\) counts every seven-set \(m-7\) times:
\[
(m-7)S_m(X)\ge m s_{m-1}.
\]
Thus define
\[
\ell_m=\left\lceil\frac{m s_{m-1}}{m-7}\right\rceil,\qquad
s_m=\ell_m+((r_m-\ell_m)\bmod g_m),
\]
with \(s_9=4\). Then \(s_m\) is the least integer at least \(\ell_m\) in the required residue class, so \(S_m(X)\ge s_m\) for every \(m\)-set. This is Agent 49's recurrence; the derivation and the \(m=9,\ldots,19\) table are in the linked nine-point/iterated-lift note.

## Exact extension through 1000

I independently reimplemented the recurrence using Python's integer binomial coefficients and gcd, with no floating-point arithmetic. The script checks the earlier \(m=19\) result, the \(m=999\) and \(m=1000\) values, the exact gcd/residue at 1000, and all rational coefficient identities. It also checks the normalized deletion lower bound at every step.

The final step is
\[
\ell_{1000}=47041088664612000,\quad
g_{1000}=989030,\quad r_{1000}=0,
\]
so
\[
s_{1000}=47041088664790920.
\]
Moreover
\[
\binom{1000}{7}=194280608456793000,\qquad
\frac{s_{1000}}{\binom{1000}{7}}
=\frac{27744997679}{114587378475}.
\]

For any ambient \(n\ge1000\), average \(S_{1000}(X)\ge s_{1000}\) over all 1000-subsets \(X\). Every seven-set lies in the same number of 1000-subsets, hence
\[
\mathbb E_{|F|=7}L(F)\ge
q_{1000}:=\frac{27744997679}{114587378475}.
\]
The seven-set incidence identities give
\[
3290\frac{p(R)}{\binom n4}
+105\frac{T(R)}{\binom n5}
\le2184-q_{1000}.
\]
The root-triple square identity gives \(T(R)/\binom n5\ge-20/(n-4)\). With \(p(R)=\binom n4-\operatorname{np}(R)\), this yields
\[
\boxed{
\frac{\operatorname{np}(R)}{\binom n4}
\ge
\frac{79}{235}
+\frac{27744997679}{114587378475\cdot3290}
-\frac{30}{47(n-4)}
}\qquad(n\ge1000).
\]
Since \(H(n)/\binom n4\to3/8\), the asymptotic coefficient is
\[
\boxed{
\frac{72435077480588}{80784101824875}
=0.8966501557152156\ldots
}.
\]
This exceeds the \(m=19\) coefficient \(13612/15181\) by exactly
\[
\frac{79089204424}{26093264889434625}.
\]

The normalized lower bounds \(s_m/\binom m7\) are nondecreasing: the deletion step gives \(s_m\ge m s_{m-1}/(m-7)\), while \(\binom m7=m\binom{m-1}7/(m-7)\). This monotonicity is not needed to apply the \(m=1000\) bound to all \(n\ge1000\), but confirms the sequence's direction. No limiting value is asserted.

## Reproducibility and verification scope

- sims/archdeacon_slack_lift_1000.py recomputes every recurrence step through \(m=1000\) with Python integers and asserts all headline values and rational constants.
- sims/ArchdeaconLift1000.lean independently computes the binomial coefficient and recurrence values \(s_{19},s_{999},s_{1000}\) in Lean 4.36.0-rc2, and checks the exact normalized and final coefficient identities. The recurrence computation theorem has no axiom dependencies; arithmetic identities use only propext and Quot.sound.
- The Lean file does not formalize the combinatorial incidence identities, the correctness of the ordered-pair symmetry, the root-triple square inequality, or Agent 132's seven-point theorem. These remain explicit mathematical dependencies.
- This is a stronger conditional partial lower bound, not an internally verified complete solution, and does not change the original-problem solution count.
