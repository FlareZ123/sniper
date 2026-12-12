# Agent 45 audit: nonideal-side arm bound in the P15 cut rigidity proof

**Status:** conditional proof-audit objection; this is not a counterexample to the extremal theorem.

## Issue

The large-order cut note states, for a side of order m with boundary width a,

\[
A(m,a)=aF(m-a),\qquad
B(m,a)=\max\{aG(m-a),\ A(m,a)-\operatorname{loss}(W(m))\},
\]

and uses B as an upper bound for a nonideal side. Here W(m) is the unique globally optimal layer composition, F(m) its value, and G(m) the best value among compositions other than W(m).

As a statement for arbitrary a, this bound is false.

## Counterexample to the unrestricted formulation

Take m=20 and a=2. The large-order prefix lemma says W(20) begins with 3. Construct a connected layered bipartite side whose layer widths are

\[
(2)\mathbin{+!!+}W(18),
\]

with every consecutive join complete and no intralayer edges. This side is nonideal relative to W(20), but its number of virtual-root arms is exactly

\[
2F(18)=A(20,2).
\]

By uniqueness of W(18), G(18)<F(18); and the missing-edge loss is positive. Consequently

\[
B(20,2)
=\max\{2G(18),\ 2F(18)-\operatorname{loss}(W(20))\}
<2F(18),
\]

so B(20,2) is not an upper bound for this side.

## Safe replacement for the large-order range

For m≥20, the global prefix-stability lemma gives a loss of at least 1/72 for every width composition other than W(m). The missing-edge lemma gives a still larger loss (at least 1/27) if the composition is W(m) but a consecutive join is incomplete. Therefore every nonideal side, for every boundary width a, satisfies the uniform estimate

\[
\operatorname{arms}(S)\le \frac{71}{72}F(m).
\]

This avoids the arbitrary-a B(m,a) formulation entirely. If the executable certificate instead uses B only when a is the optimal first width 3 and handles a≠3 by the global 1/72 prefix gap, that is also valid; the proof should state this case split explicitly.

The stated side-error budget 1/140 is smaller than the 1/72 prefix gap, but the exact comparison should be made against F(m)F(l), not only its leading asymptotic term.

## Required follow-up

1. Inspect the executable cut certificate for the exact range of a,b on which B(m,a) is evaluated.
2. Check the finite 115–148 DP independently; it may have a separate exact fixed-first-width bound.
3. If any arbitrary-a use is present, replace it with the uniform 71/72 bound (or an exact fixed-a second-best calculation) and rerun the integer certificate.
4. Keep the extremal theorem classified as a candidate until this dependency is resolved.
