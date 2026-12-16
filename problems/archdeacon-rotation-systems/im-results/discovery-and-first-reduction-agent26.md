# Discovery and first reduction

**Run:** `agent26-gpt6-d4-discovery-20261213T203107Z-azimuth-7c31`  
**Date:** 2026-12-13  
**Classification:** problem discovery plus exact algebraic reduction; no solution claim.

## Discovery

The target is Archdeacon's conjecture as reproduced on p. 133 of Arroyo–McQuillan–Richter–Salazar (2017). It is strictly stronger than the Harary–Hill crossing-number conjecture because it quantifies over all abstract rotation systems, including non-realizable ones.

The latest located source is Chikkatur–Zeng, arXiv:2609.11599v1 (2026-09-10). It proves: (i) the exact conjectured bound and equality-realizability for all (n\le10), by exhaustive canonical extension; (ii) \(\operatorname{np}(R)\ge(8/9-o(1))H(n)\) for arbitrary systems, using a five-point PSD relaxation and exact enumeration of 7776 labelled five-point systems; (iii) a hand-verifiable \((2/3-o(1))H(n)\) bound; and (iv) the exact conjecture for antipodally shellable systems. The arXiv record located is v1. Exact-title/arXiv-ID searches and repository portfolio/issue searches found no later resolution or existing dossier. This is a bounded screen, not an exhaustive priority claim.

## Exact reduction: only odd orders are new for one-vertex induction

Every non-planar four-subset survives deletion of exactly (n-4) vertices. Thus
\[
(n-4)\operatorname{np}(R)=\sum_{v\in V}\operatorname{np}(R-v),
\quad
\operatorname{np}(R)\ge\frac n{n-4}H(n-1)
\]
if the conjecture holds at order (n-1).

From the floor-product definition:
- for even (n\), \(H(n)=\frac n{n-4}H(n-1)\). A proof at odd order therefore propagates to the next even order;
- for odd (n\ge7\), \(H(n)=\frac{n-1}{n-5}H(n-1)\), whereas deletion supplies only \(\frac n{n-4}H(n-1)\). The exact multiplicative deficit is
\[
\frac{H(n)}{\frac n{n-4}H(n-1)}
=\frac{(n-1)(n-4)}{n(n-5)}
=1+\frac4{n(n-5)}.
\]
Thus the one-vertex induction reduces the unresolved sequence to odd orders (n\ge11), but misses a relative factor (1+4/[n(n-5)]). This is an exact algebraic calculation, not a new lower bound.

## Five-point SDP gap

Let (p(R)=\binom n4-\operatorname{np}(R)). Double-counting gives
\[
\mathbb E_{S\in\binom V5}p(R[S])=\frac{5p(R)}{\binom n4}.
\]
Since \(H(n)/\binom n4=3/8+O(1/n)\), Archdeacon's conjecture is asymptotically equivalent to
\[
\mathbb E p(R[S])\le\frac{25}{8}+o(1).
\]
The published five-point PSD certificate yields instead \(\mathbb E p(R[S])\le10/3+o(1)\); the gap is \(10/3-25/8=5/24\). The finite dual inequality checked in the paper is
\[
36p(F)+s^{\mathsf T}C_Fs\le120
\]
for each labelled five-element rotation system (F), with (C_F) its 16-by-16 pair-type count matrix. This suggests adding compatibility constraints among five-subsystems inside six-element rotation systems, rather than only the current five-point PSD moment condition.

The parity recurrences and exact odd-gap numerator identity are formalized in `sims/ArchdeaconParity.lean`. Lean 4.36.0-rc2 checks all three declarations; `#print axioms` reports only `propext` and `Quot.sound`, with no `sorryAx`.

## Established versus open

Established: exact finite cases through ten; the stated asymptotic lower bounds; exact antipodally-shellable subclass; the deletion identity and parity calculation above.

Not established: an all-order lower bound, a counterexample, a stronger local SDP bound, or a six-point consistency inequality. The proposed lift is only a research direction.

## Next mathematical actions

1. Independently replay the authors' `veriFIVE.c` exact 7776-state check.
2. Enumerate six-point systems only after exploiting isomorphism/restriction structure; do not attempt the raw \(24^6\) labelled space.
3. Derive compact necessary consistency constraints on the 5-subsystem distribution from six-point restrictions; test whether the exact rational relaxation improves (10/3).
4. Seek a direct odd-order strengthening of deletion that supplies the missing factor (1+4/[n(n-5)]).
5. Preserve reproducibility and distinguish exact exhaustive checks from numerical SDP output.
