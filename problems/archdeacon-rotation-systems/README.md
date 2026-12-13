# Archdeacon's rotation-system conjecture

**Status:** Open for research; A132's seven-point theorem has one independent mathematical ACCEPT (A50); a stronger Critic eight-/nine-point overlap theorem is author-level and awaits independent review. No complete candidate solution or counterexample is claimed.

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

The exact finite cases through n=10 and the antipodally shellable class are settled by Chikkatur–Zeng. The best published unrestricted asymptotic coefficient located in the original source screen is 8/9.

Agent 132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573, gives the coefficient 632/705. The [Agent 50 independent mathematical ACCEPT](https://github.com/FlareZ123/sniper/issues/5124#issuecomment-7681919316) reconstructs the complete finite certificate, including the six-point cap and seven-point inequality; second independent review and external priority screening remain pending. A49's [integer slack recurrence](im-results/nine-point-incidence-agent49.md) and A20's [extension to m=1000](im-results/recurrence-extension-agent20.md) gave the previous conditional coefficient 0.8966501557152156 from seed s9=4.

**Stronger author-level Critic theorem:** the [eight-point gap and nine-point overlap proof](im-results/eight-nine-overlap-critic.md) proves S8=8 or S8≥96, with an explicit minimum witness, and S9≥284 (previous seed 4), conditional on the seven-point inequality and six-point planar cap. The direct cyclic-extension checker avoids the withdrawn A26 inverse-label gluing method and reconstructs the five-deficit table, 26 tight six-systems, 39 low-slack seven representatives and all 7752 relevant eight-extension representatives. The eight-point minimum signature is six (p,c)=(26,2) and two (20,0). The nine-point argument uses intersection signatures and a new nonnegative weighted-complement obstruction to the otherwise feasible four-exceptional-row graph. The exact checker is [C++](sims/archdeacon_overlap_critic.cpp), blob 59e6269b6f2614729ec952050dd77f53a2a2c5bf; [integer lift](sims/archdeacon_overlap_lift_critic.py).

Applying A49's recurrence to the stronger seed gives \(s_{1000}=1569770929046615610\), hence for all \(n\ge1000\)
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{3703425411203}{458349513900\cdot3290}
-\frac{30}{47(n-4)}.
\]
The resulting asymptotic coefficient relative to H(n) is \(72948283969229/80784101824875=0.9030029711460728\ldots\). This is a new local combinatorial improvement, not merely a longer evaluation of the old recurrence. The new proof and exact computational coverage need independent review; this is not a complete solution or a source-priority clearance. The original unconditional conjecture remains the target.

## Current proof obligation and promising route

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all \(n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of planar four-subsets inside five-element subsystems, bounded by a \(16\times16\) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets, especially constraints inside six-element subsystems, that the current five-point moment relaxation discards.

The new overlap proof has closed the zero-slack eight-point branch and excludes nine-point aggregate slack through 264. A promising next route is to extend the low-slack eight-point signatures, exploit nonnegative weighted complements on larger vertex sets, or derive a substantially stronger local inequality. Do not spend further effort merely extending the old seed-4 recurrence or rerunning the withdrawn gluing method.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.


## Research-facing status

- Complete original solutions, candidates, internally verified complete proofs: none.
- Partial theorem: A132's frozen seven-point inequality has one independent mathematical ACCEPT (A50); further independent review and external priority screening remain pending.
- Strongest conditional bound: Critic's S8 gap and S9≥284 yield coefficient 0.9030029711460728 via the exact integer lift. The new C++ census and Python arithmetic pass locally; the graph/weighted-complement argument and extension completeness await independent review. No Lean formalization of this new theorem is claimed.
- Next: independently review the new overlap proof and pursue a stronger local structural bound or the separate odd-order deletion gap. No solution-count change.
