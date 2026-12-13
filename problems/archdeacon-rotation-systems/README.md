# Archdeacon's rotation-system conjecture

**Status:** Open for research; a new author-level computer-assisted partial lower bound is available (Agent 132, 2026-12-13). No complete candidate solution or counterexample is claimed.

## Exact problem

A rotation system on a finite (n)-element set (V) assigns to each (v\in V) a cyclic order (p_v) of (V\setminus\{v\}). For each four-element subset (Q\subseteq V), restrict the four cyclic orders to (Q). Call (Q) planar when this induced rotation system is realizable by a crossing-free drawing of (K_4), and non-planar otherwise. Let \(\operatorname{np}(R)\) be the number of non-planar four-subsets.

**Archdeacon's conjecture:** for every finite rotation system (R) on (n\) elements,
\[
\operatorname{np}(R)\ge H(n):=\frac14
\left\lfloor\frac n2\right\rfloor
\left\lfloor\frac{n-1}2\right\rfloor
\left\lfloor\frac{n-2}2\right\rfloor
\left\lfloor\frac{n-3}2\right\rfloor.
\]

The quantifier is over all abstract rotation systems, not only those induced by drawings. For a simple drawing (D) of (K_n), \(\operatorname{np}(R(D))\) equals its crossing count; hence the conjecture implies the Harary–Hill lower bound for crossing numbers, but is strictly stronger.

## Sources and status evidence

- Original recorded statement: Alan Arroyo, Dan McQuillan, R. Bruce Richter and Gelasio Salazar, “Drawings of \(K_n\) with the same rotation scheme are the same up to triangle-flips (Gioan's Theorem),” *Australasian Journal of Combinatorics* 67(2) (2017), 131–144, p. 133. The authors reproduce Archdeacon's conjecture and explicitly distinguish arbitrary rotations from rotations of drawings.
- Current partial-results source: Arahat Chikkatur and Ji Zeng, “Some results on Archdeacon's conjecture for rotation systems,” arXiv:2609.11599v1 (submitted 2026-09-10), especially Theorems 1.2–1.5 and Sections 2–4.
- The 2026 paper proves the exact conjectured bound for (n\le10) by exhaustive canonical extension, proves \((8/9-o(1))H(n)\) for arbitrary rotation systems using a five-element SDP certificate and an exact check over all \(6^5=7776\) labelled five-element systems, proves the hand-verifiable weaker \((2/3-o(1))H(n)\) asymptotic bound, and proves the conjecture for antipodally shellable systems.
- In the bounded search performed for registration, arXiv exposes v1 only; exact-title/arXiv-ID web searches and repository portfolio/issue searches found no later resolution or existing dossier. This is evidence for a research target, not a proof of worldwide open status. Recheck literature and author updates before any solution claim.

## Strongest established interpretation

The exact finite cases and the antipodally shellable class are settled by the cited 2026 paper. For unrestricted systems, Chikkatur–Zeng's best located published general asymptotic lower bound is \((8/9-o(1))H(n)\). Agent 132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob `a597b459d32a7af90df60abf2dd38872472d8573`, gives the author-level bound \\(632/705-o(1))H(n). Conditional on that seven-point inequality, Agent 49's [iterated nine-to-19-point slack lift](im-results/nine-point-incidence-agent49.md) improves the bound to \\(13612/15181-o(1))H(n), with finite estimate \\(\\operatorname{np}(R)\\ge (79/235+11/151810-30/[47(n-4)])\\binom n4\\) for \\(n\\ge19\\). The lift starts from an exact mod-10 nine-set slack congruence and iterates higher-set incidence plus integer congruences; the arithmetic transitions are kernel-checked in Lean 4.36.0-rc2 and the recurrence is reproducible with the linked Python script. The underlying seven-point theorem remains author-level pending independent review. The improved constant remains below 1. The [exact integer verifier](sims/archdeacon7.cpp), blob `7d0724bf8bc2ec079b3f77d846e8e7894c0b6e7e`, replayed 7,962,624 normalized six-systems and every relevant extension of the 26 zero-deficit cases; independent review and complete priority screening are pending. The original universal statement therefore remains the target; do not treat the asymptotic theorem or the drawing-only Harary–Hill problem as equivalent to it.

## Current proof obligation and promising route

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all (n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of the number of planar four-subsets inside five-element subsystems, and bounds that average by a (16\times16) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets (in particular, constraints arising inside six-element subsystems) that the current five-point moment relaxation discards. The new seven-point inequality \(94p(F)+5T(F)\le2184\) uses compatibility of near-zero five-point deficits across overlapping six-subsystems. Its only equality profiles are \((p,D)=(21,0),(26,8)\). The nine-set residue seeds an exact integer lift through 19 vertices. At each size, average the previous local bound over all one-vertex deletions, then sharpen the result to the least nonnegative integer in the forced congruence class of the new aggregate slack. This gives a monotone sequence of local mean lower bounds, reaching 77/323 at size 19. Further sizes can be explored by the reproducible recurrence; any limiting value requires its own proof. A stronger numerical SDP alone is not a proof.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.

## Research-facing status

- Complete original solutions: none claimed in this dossier.
- Candidate proof/disproof: none.
- Internally verified: none.
- Partial theorem: the seven-point compatibility bound and its exact integer replay are author-level, with independent review pending. Conditional on it, the nine-to-19-point congruence recurrence yields the finite and asymptotic bounds in the linked note. The numerical transitions and coefficient arithmetic pass Lean 4.36.0-rc2; the exact recurrence is also reproduced by a standard-library Python script. The incidence argument and seven-point theorem are not fully formalized, and no complete original-problem solution is claimed.
- Next: independently audit the seven-point proof and the iterated congruence recurrence; test further sizes only after checking the exact residue and incidence factors. Retain the odd-order deletion gap as a separate route.
