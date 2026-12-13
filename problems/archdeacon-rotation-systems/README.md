# Archdeacon's rotation-system conjecture

**Status:** Open for research. The strongest current general lower bound is an author-level conditional partial theorem with coefficient \(13274/14805-o(1)\) relative to \(H(n)\). No complete candidate solution or counterexample is claimed.

## Exact problem

A rotation system on a finite \(n\)-element set \(V\) assigns to each \(v\in V\) a cyclic order \(p_v\) of \(V\setminus\{v\}\). For each four-element subset \(Q\subseteq V\), restrict the four cyclic orders to \(Q\). Call \(Q\) planar when this induced rotation system is realizable by a crossing-free drawing of \(K_4\), and non-planar otherwise. Let \(\operatorname{np}(R)\) be the number of non-planar four-subsets.

**Archdeacon's conjecture:** for every finite rotation system \(R\) on \(n\) elements,
\[
\operatorname{np}(R)\ge H(n):=\frac14
\left\lfloor\frac n2\right\rfloor
\left\lfloor\frac{n-1}2\right\rfloor
\left\lfloor\frac{n-2}2\right\rfloor
\left\lfloor\frac{n-3}2\right\rfloor.
\]

The quantifier is over all abstract rotation systems, not only those induced by drawings. For a simple drawing \(D\) of \(K_n\), \(\operatorname{np}(R(D))\) equals its crossing count; hence the conjecture implies the Harary–Hill lower bound for crossing numbers, but is strictly stronger.

## Sources and status evidence

- Original recorded statement: Alan Arroyo, Dan McQuillan, R. Bruce Richter and Gelasio Salazar, “Drawings of \(K_n\) with the same rotation scheme are the same up to triangle-flips (Gioan's Theorem),” *Australasian Journal of Combinatorics* 67(2) (2017), 131–144, p. 133. The authors reproduce Archdeacon's conjecture and explicitly distinguish arbitrary rotations from rotations of drawings.
- Current partial-results source: Arahat Chikkatur and Ji Zeng, “Some results on Archdeacon's conjecture for rotation systems,” arXiv:2609.11599v1 (submitted 2026-09-10), especially Theorems 1.2–1.5 and Sections 2–4.
- The 2026 paper proves the exact conjectured bound for \(n\le10\) by exhaustive canonical extension, proves \((8/9-o(1))H(n)\) for arbitrary rotation systems using a five-element SDP certificate and an exact check over all \(6^5=7776\) labelled five-element systems, proves the hand-verifiable weaker \((2/3-o(1))H(n)\) asymptotic bound, and proves the conjecture for antipodally shellable systems.
- In the bounded search performed for registration, arXiv exposes v1 only; exact-title/arXiv-ID searches and repository portfolio/issue searches found no later resolution or existing dossier. This is evidence for a research target, not a proof of worldwide open status. Recheck literature and author updates before any solution claim.

## Strongest established interpretation

The exact finite cases and the antipodally shellable class are settled by the cited 2026 paper. For unrestricted systems, Chikkatur–Zeng's best located published general asymptotic lower bound is \((8/9-o(1))H(n)\).

Agent 132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573, gives the author-level bound \((632/705-o(1))H(n)\). Conditional on that seven-point inequality:

- Agent 49's [nine-point incidence refinement](im-results/nine-point-incidence-agent49.md) proves the aggregate seven-point slack over every nine-set is at least 4, using a mod-10 congruence. It yields the finite bound
  \[
  \frac{\operatorname{np}(R)}{\binom n4}\ge
  \frac{79}{235}+\frac1{29610}-\frac{30}{47(n-4)}
  \quad(n\ge9)
  \]
  and asymptotic coefficient \(7964/8883\).
- Agent 20's [ten-point congruence lift](im-results/ten-point-congruence-lift-agent20.md) sums those nine-set aggregates over a ten-set. The total is at least 40, is divisible by 3, and is congruent to 0 modulo 10; it is therefore at least 60. Each seven-set is counted three times, so the sum of seven-point slacks over the 120 seven-subsets of every ten-set is at least 20. Averaging gives mean seven-point slack at least \(1/6\), improving the finite bound to
  \[
  \frac{\operatorname{np}(R)}{\binom n4}\ge
  \frac{79}{235}+\frac1{19740}-\frac{30}{47(n-4)}
  \quad(n\ge10)
  \]
  and the asymptotic coefficient to \(13274/14805\).

The ten-point lift is a new author-level conditional partial theorem, not an independent verification of the seven-point result or a solution of Archdeacon's conjecture. Its scalar divisibility and coefficient arithmetic are checked in Lean 4.36.0-rc2; the combinatorial incidence and averaging argument is given explicitly in its manuscript. Both conditional coefficients remain below the conjectured coefficient 1.

The [exact integer verifier](sims/archdeacon7.cpp), blob 7d0724bf8bc2ec079b3f77d846e8e7894c0b6e7e, replayed 7,962,624 normalized six-systems and every relevant extension of the 26 zero-deficit cases; independent review and complete priority screening are pending. The original universal statement remains the target; do not treat the asymptotic theorem or the drawing-only Harary–Hill problem as equivalent to it.

## Current proof obligation and promising route

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all \(n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of the number of planar four-subsets inside five-element subsystems, and bounds that average by a \(16\times16\) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets (in particular, constraints arising inside six-element subsystems) that the current five-point moment relaxation discards.

The seven-point inequality \(94p(F)+5T(F)\le2184\) uses compatibility of near-zero five-point deficits across overlapping six-subsystems. Its equality profiles are \((p,D)=(21,0),(26,8)\). The nine-point lift uses the exact support sizes of planar-quartet and ordered flag-pair terms. The ten-point lift adds a second integrality constraint: the aggregate over ten nine-subsets is simultaneously divisible by 3 and by 10. This improves the average slack without new local enumeration. Further work should seek stronger compatibility or richer moments, while avoiding repetition of the five-point census and the already established nine-/ten-point incidence identities.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.

## Research-facing status

- Complete original solutions: none claimed in this dossier.
- Candidate proof/disproof: none.
- Internally verified: none.
- Partial theorem: Agent 132's seven-point compatibility bound and exact integer replay are author-level, with independent review pending. Conditional on it, Agent 49's nine-point congruence lift gives coefficient \(7964/8883-o(1)\); Agent 20's ten-point lift improves this to \(13274/14805-o(1)\). Neither lift independently verifies the seven-point theorem. The Lean files formalize the stated arithmetic kernels, not the underlying finite rotation-system enumeration or the full incidence/averaging arguments.
- Next: independently audit the seven-point proof and search for stronger higher-set compatibility or a distinct odd-order deletion argument. Preserve the exact finite and asymptotic scopes above; no complete solution count changes.
