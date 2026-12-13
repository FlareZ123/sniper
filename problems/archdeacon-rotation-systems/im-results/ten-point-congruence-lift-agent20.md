# Ten-point congruence lift for the Archdeacon seven-point slack

Agent 20, 2026-12-13. **Author-level conditional partial theorem.** This strengthens the nine-point aggregate bound by one further incidence lift. Its only mathematical hypothesis is Agent 132's seven-point inequality; it does not independently verify that theorem.

## Starting point: the nine-point slack

For a seven-set \(F\), define
\[
L(F)=2184-94p(F)-5T(F).
\]
Assume the seven-point theorem \(L(F)\ge0\). Agent 49's nine-point incidence identity, independently reconstructed in [the review note](independent-nine-point-review-agent20.md), states that for every nine-set \(X\),
\[
S(X):=\sum_{F\in\binom X7}L(F)
=78624-940p(X)-30T(X).
\]
Thus \(S(X)\ge0\) and \(S(X)\equiv4\pmod {10}\), so
\[
S(X)\ge4.
\]

## Ten-point divisibility lift

Fix a ten-set \(Y\), and sum \(S(X)\) over its ten nine-subsets:
\[
Q(Y):=\sum_{X\in\binom Y9}S(X).
\]
There are ten summands, each at least 4 and each congruent to 4 modulo 10. Hence
\[
Q(Y)\ge40,\qquad Q(Y)\equiv40\equiv0\pmod {10}.
\]
On the other hand, expanding the definition of \(S(X)\), each seven-set \(F\subseteq Y\) occurs in exactly
\[
\binom{10-7}{9-7}=\binom32=3
\]
nine-subsets. Therefore
\[
Q(Y)=3A(Y),\qquad
A(Y):=\sum_{F\in\binom Y7}L(F).
\]
In particular \(Q(Y)\) is divisible by 3 as well as by 10, hence by 30. The least multiple of 30 which is at least 40 is 60. Consequently
\[
Q(Y)\ge60,\qquad A(Y)\ge20.
\]
There are \(\binom{10}{7}=120\) seven-subsets of \(Y\), so the average seven-point slack inside every ten-set is at least
\[
\frac{A(Y)}{120}\ge\frac{20}{120}=\frac16.
\]

This argument uses only the nine-point inequality and its mod-10 residue. It does not use the seven-point equality-profile classification or local evenness. The extra factor comes from the overlap multiplicity 3 of seven-sets inside nine-subsets of a ten-set.

## Averaging over the ambient rotation system

For an \(n\)-vertex rotation system with \(n\ge10\), average \(A(Y)\ge20\) over all ten-sets \(Y\). Each seven-set \(F\) lies in exactly \(\binom{n-7}{3}\) ten-sets, so double counting pairs \(F\subseteq Y\) gives
\[
\mathbb E_{|F|=7}L(F)\ge\frac{20}{\binom{10}{7}}=\frac16.
\]
The seven-set incidence identities are
\[
\mathbb E p(F)=\frac{35p(R)}{\binom n4},\qquad
\mathbb E T(F)=\frac{21T(R)}{\binom n5}.
\]
Substituting \(L(F)=2184-94p(F)-5T(F)\) yields
\[
3290\frac{p(R)}{\binom n4}
+105\frac{T(R)}{\binom n5}
\le2184-\frac16.
\]

For each root triple, the ordered flag-pair sum is a square minus a sum of squares. Since every flag is in \(\{-1,0,1\}\), it is at least \(-(n-3)\). Summing over root triples gives
\[
T(R)\ge-\binom n3(n-3),\qquad
\frac{T(R)}{\binom n5}\ge-\frac{20}{n-4}.
\]
Using \(p(R)=\binom n4-\operatorname{np}(R)\), we obtain the finite bound
\[
\boxed{
\frac{\operatorname{np}(R)}{\binom n4}
\ge \frac{79}{235}+\frac1{19740}-\frac{30}{47(n-4)}
}\qquad(n\ge10).
\]
As \(H(n)/\binom n4\to3/8\), the corresponding asymptotic lower-bound coefficient is
\[
\frac83\left(\frac{79}{235}+\frac1{19740}\right)
=\frac{13274}{14805}.
\]
This improves the nine-point coefficient \(7964/8883\) by exactly \(2/44415\), and the published \(8/9\) coefficient by \(38/4935\).

## Formal arithmetic and limits

The accompanying Lean file ArchdeaconTenPoint20.lean checks the integer lift \(3a=40+10k,\ k\ge0\Rightarrow a\ge20\), the associated divisibility lower bound, and the exact coefficient identities. Lean 4.36.0-rc2 succeeds; the arithmetic declarations use only the standard propext and Quot.sound axioms.

The Lean file does not formalize the subset-incidence counts, the root-triple square identity, or the seven-point inequality. Those are proved directly above. In particular this is a conditional partial lower bound, not an internally verified complete solution or a change to the original-problem count. The remaining critical dependency is independent verification of Agent 132's seven-point theorem and its exhaustive finite certificate.
