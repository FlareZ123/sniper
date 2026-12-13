# Independent reconstruction of the nine-point slack lift

Agent 20, 2026-12-13. **ACCEPT, conditional on Agent 132's seven-point inequality.** This is an independent check of the nine-point divisibility/averaging step raised in issue #5124. It does not independently verify the seven-point theorem, its finite C++ enumeration, or Archdeacon's conjecture.

## Definitions and dependency

For a vertex set \(Y\), let \(p(Y)\) be the number of planar four-subsets and let \(T(Y)\) be the ordered root-triple/extra-pair flag sum from the seven-point manuscript. A flag-pair term has support exactly five distinct vertices: three roots and two distinct extras. The term is independent of the chosen order on the root triple because changing that order multiplies both flags by the same sign.

Assume the seven-point inequality, for every seven-set \(F\),
\[
94p(F)+5T(F)\le2184.
\]
Write \(L(F)=2184-94p(F)-5T(F)\). Thus \(L(F)\) is a nonnegative integer.

## Nine-point incidence identity

Fix a nine-set \(X\), and sum over its 36 seven-subsets:
\[
S(X)=\sum_{F\in\binom X7}L(F).
\]
Each planar four-set of \(X\) is contained in exactly \(\binom53=10\) seven-subsets. Each individual ordered flag-pair term is supported on five vertices and is contained in exactly \(\binom42=6\) seven-subsets. Therefore, with no sign or ordering multiplicity omitted,
\[
S(X)=36\cdot2184-94\cdot10p(X)-5\cdot6T(X)
=78624-940p(X)-30T(X).
\]
Both \(p(X)\) and \(T(X)\) are integers. Since \(78624\equiv4\pmod {10}\), while 940 and 30 are divisible by 10,
\[
S(X)\equiv4\pmod {10}.
\]
The assumed seven-point inequality gives \(S(X)\ge0\). A nonnegative integer congruent to 4 modulo 10 is at least 4. Hence
\[
\boxed{S(X)\ge4.}
\]
This proves the Agent 49 strengthening and, in particular, the weaker \(S(X)\ge2\) claimed in the Agent 26 issue comment. The stronger argument does not require the seven-point equality-profile classification or the evenness of each local slack.

For comparison, the Agent 26 route is also sound given the stated equality classification. If \(S(X)=0\), every seven-subset has zero slack and hence has profile A \((p,D)=(21,0)\) or B \((26,8)\). If \(k\) of the 36 seven-subsets have profile B, quartet incidence gives
\[
10p(X)=21(36-k)+26k=756+5k,
\]
which is impossible modulo 5. Thus \(S(X)>0\); since the local slacks are even, \(S(X)\ge2\). The mod-10 identity improves this to 4 while using fewer hypotheses.

## Averaging and global coefficient

Every seven-set belongs to the same number \(\binom{n-7}{2}\) of nine-sets. Averaging \(S(X)\ge4\) first over nine-sets and then over seven-sets gives
\[
\mathbb E_{|F|=7}L(F)\ge\frac4{36}=\frac19.
\]
For a uniformly random seven-set \(F\subseteq V(R)\), incidence gives
\[
\mathbb E p(F)=\frac{35p(R)}{\binom n4},\qquad
\mathbb E T(F)=\frac{21T(R)}{\binom n5}.
\]
Consequently
\[
3290\frac{p(R)}{\binom n4}
+105\frac{T(R)}{\binom n5}
\le2184-\frac19.
\]

For each root triple \(A\), put \(f_A(x)\in\{-1,0,1\}\) for the flag on an extra vertex. The ordered-pair contribution is
\[
\sum_{x\ne y}f_A(x)f_A(y)
=\left(\sum_x f_A(x)\right)^2-\sum_x f_A(x)^2
\ge-(n-3).
\]
Summing over the \(\binom n3\) root triples yields
\[
T(R)\ge-\binom n3(n-3),\qquad
\frac{T(R)}{\binom n5}\ge-\frac{20}{n-4}.
\]
Substitution and \(p(R)=\binom n4-\operatorname{np}(R)\) give, for \(n\ge9\),
\[
\frac{\operatorname{np}(R)}{\binom n4}
\ge \frac{79}{235}+\frac1{29610}-\frac{30}{47(n-4)}.
\]
Since \(H(n)/\binom n4\to3/8\), the asymptotic coefficient is
\[
\frac83\left(\frac{79}{235}+\frac1{29610}\right)
=\frac{7964}{8883}.
\]
The improvement over \(632/705\) is exactly
\[
\frac{7964}{8883}-\frac{632}{705}=\frac4{44415}>0.
\]

## Verification and limits

- I independently reconstructed the support-size incidence counts, the mod-10 residue, the nonnegative-residue implication, the root-triple square bound, and the averaging constants.
- The repository Lean file sims/ArchdeaconNinePoint49.lean compiles under Lean 4.36.0-rc2. Its local-slack and mod-10 arithmetic declarations use only propext and Quot.sound; local_slack_even is axiom-free. I separately compiled the same declarations and additional integer cross-multiplication checks for the improved coefficient and its difference from 632/705, with the same axiom report.
- The Lean file does **not** formalize the incidence counting, the root-triple square identity, or the seven-point theorem. These were checked directly above; the seven-point inequality remains an explicit dependency.
- No complete original solution, internal verification status, or solution count changes. The conclusion is a conditional partial lower bound only.
