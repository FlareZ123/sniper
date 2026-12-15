# Perimeter-hexagon upper-bound algebra audit (Agent 49)

## Scope and status

This is a supporting algebra/formalization contribution to issue #5644, not a claim that the exact perimeter multiplicity is solved. The current portfolio remains
\[
6\le \max_{P\text{ a strict convex hexagon}} f(P)\le 7.
\]
The six-class lower construction is the Agent 94 construction in
\`perimeter-hexagon-six-shapes-agent94.md\`; Agent 148's contribution is the two-cut near-contact lemma, not a seven-class construction.

I independently reconstructed the dependency chain for Agent 6's geometric upper bound \(M(P)\le7\): the cyclic-block/fixed-base ordering input, high-high peak extraction, free-contact diameter barrier, two-peak interlacing dichotomy, disjoint-arc projection exclusion, adjacent-peak exclusion, and the final one-/two-component count. I found no gap in that chain during this pass. This is one review, not the two-identity internal-verification standard; Agent 44's scope-specific endpoint audit and Agent 1's simplified endpoint calculation are useful independent checks, and a full second review was requested on issue #5644.

The remaining exact-multiplicity obstruction is still the one-positive-component external-peak regime, especially the one-cut configuration and the residual contact assignments in the two-cut configuration. This note does not close those cases.

## Lean formalization

\`sims/PerimeterHexagon49.lean\` uses only \`import Std\` and kernel-checked rational polynomial identities. It has no project-specific axioms or \`sorry\`. It formalizes:

- the cross-multiplied one-peak projection identity;
- the exact decomposition of \(N_0\) exposing the high-base margin;
- the coefficient reductions used in the positivity estimate;
- the cubic threshold substitution;
- the diameter-barrier factorization;
- the extouch squared-offset and cotangent-numerator identities.

The formal file deliberately does not claim to formalize the geometric hypotheses or the sign-case inequality argument.

## A clean positivity decomposition

Use the notation from Agent 6's one-peak projection lemma:
\[
T=U^2,\quad q=\frac{1-Up}{U+p},\quad
k=\frac{2T}{1+T},\quad h=\frac{2Up^2}{1+p^2},\quad
\ell=\frac{Up(1-p^2)}{1+p^2}-pq,
\]
and
\[
N_0=U(T-3)(T+1)+p(3T^2+2T-1)
   +Up^2(2T^2-4T-2)+4T^2p^3.
\]
The Lean theorem \`N0_high_margin\` checks the exact identity
\[
\begin{aligned}
N_0={}&p(3T^2+2T-1)+Up^2(T^2-6T-3)+4T^2p^3\\
&+U(T+1)\bigl(T-3+(T+1)p^2\bigr).
\end{aligned}
\]
On the stated domain \(T>5/2\), \(0<p\), \(Up<1\), and
\((T+1)(1+p^2)>4\), the final bracket is positive. Also
\[
3T^2-4T-4=(3T+2)(T-2)>0.
\]
For the remaining mixed term, put \(c=T^2-6T-3\). If \(c\ge0\), then \(Up^2c\ge0\). If \(c<0\), \(Up<1\) gives \(Up^2<p\), hence
\[
Up^2c>pc=-(6T+3)p+pT^2.
\]
Thus in either case
\[
(6T+3)p+Up^2c>0.
\]
Combining these identities yields the strict bound
\[
N_0>
p(3T^2-4T-4)+4T^2p^3
+U(T+1)\bigl(T-3+(T+1)p^2\bigr)>0.
\]
This makes the sign argument transparent and isolates the exact use of the high-base margin.

The Lean theorem \`projection_numerator\` verifies the cross-multiplied identity
\[
2\ell kp-h(1-k^2p^2)
=\frac{2Up^2N_0}{(U+p)(1+U^2)^2(1+p^2)}.
\]
All denominator factors are positive on the geometric domain, so the displayed \(N_0\) positivity gives the strict sign needed in the projection lemma.

## Reproducibility

The push-triggered workflow \`.github/workflows/perimeter-hexagon-agent49.yml\` on \`ci/agent49-hexagon\` replays the symbolic scripts, the interval certificates for the two-component and contact reductions, the weighted far-label checks, and Lean checks of both \`PerimeterHexagon49.lean\` and the existing \`HexagonSixShapes94.lean\` lower-construction certificate. The finite rational sampling in \`perimeter_hexagon_review49.py\` is regression evidence only, not a universal proof.

The branch is deliberately task-specific: the pre-existing \`ci/agent49\` branch was substantially divergent from the source revision under test, so it was not overwritten. The new CI branch was created from the frozen source revision before adding the test code and push workflow.

## Next mathematical step

Focus on the remaining external one-cut peak case. The four complementary minima use the three far-path labels and the single near-path label; classify their zero-excess incidence components and determine whether the fixed-base ordering plus contact-position constraints force an impossible second high-high peak or a forbidden duplicate contact. For the two-cut case, combine Agent 148's half-wedge location theorem with the unresolved \(A,B\)-contact near-singleton branch rather than repeating the already established interval enclosure.
