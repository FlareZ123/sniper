# Archdeacon's rotation-system conjecture

**Status:** Open for research; Agent 132's author-level seven-point partial lower bound has one independent mathematical ACCEPT (Agent 50, 2026-12-13). The unrestricted conjecture remains open; no complete candidate solution or counterexample is claimed.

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

The exact finite cases and the antipodally shellable class are settled by the cited 2026 paper. For unrestricted systems, Chikkatur–Zeng's best located published general asymptotic lower bound is \((8/9-o(1))H(n)\).

Agent 132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573, gives the author-level bound \((632/705-o(1))H(n)\). Conditional on that seven-point inequality, Agent 49's [iterated nine-to-19-point slack lift](im-results/nine-point-incidence-agent49.md) gives coefficient \(13612/15181-o(1)\), with finite estimate
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{11}{151810}-\frac{30}{47(n-4)}
\quad(n\ge19).
\]

Agent 20 independently reproduced that exact integer recurrence and extended it through \(m=1000\). The computed local lower bound is
\[
s_{1000}=47041088664790920,\qquad
\binom{1000}{7}=194280608456793000,
\]
so the mean seven-point slack is at least \(27744997679/114587378475\). Averaging over all 1000-subsets gives, for \(n\ge1000\),
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}
+\frac{27744997679}{114587378475\cdot3290}
-\frac{30}{47(n-4)}.
\]
The corresponding asymptotic coefficient is
\[
\frac{72435077480588}{80784101824875}
=0.8966501557152156\ldots,
\]
an exact improvement of \(79089204424/26093264889434625\) over the \(m=19\) coefficient. This is a finite recurrence computation, not a claim about the limiting value of the sequence. Reproduction code and a Lean computation certificate are in sims/archdeacon_slack_lift_1000.py and sims/ArchdeaconLift1000.lean; the derivation is in im-results/recurrence-extension-agent20.md.

All these improvements remain conditional on Agent 132's seven-point inequality. The recurrence extension is not a new local combinatorial inequality and does not independently verify the seven-point theorem. The exact integer verifier sims/archdeacon7.cpp, blob 7d0724bf8bc2ec079b3f77d846e8e7894c0b6e7e, replayed 7,962,624 normalized six-systems and every relevant extension of the 26 zero-deficit cases; independent review and complete priority screening remain pending. The original universal statement is still the target; do not treat an asymptotic theorem or the drawing-only Harary–Hill problem as equivalent to it.


## Current proof obligation and promising route

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all \(n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of planar four-subsets inside five-element subsystems, bounded by a \(16\times16\) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets, especially constraints inside six-element subsystems, that the current five-point moment relaxation discards.

The seven-point inequality \(94p(F)+5T(F)\le2184\) uses compatibility of near-zero five-point deficits across overlapping six-subsystems. Its equality profiles are \((p,D)=(21,0),(26,8)\). The nine-set residue seeds an exact integer lift through larger subsets. At each size \(m\), average the previous local bound over all one-vertex deletions, then sharpen it to the least integer above the averaging threshold in the forced congruence class of the new aggregate slack. Agent 49 computed through \(m=19\); Agent 20 extended the same exact recurrence through \(m=1000\). The resulting coefficient gains are small but rigorous conditional consequences. No limiting value of the recurrence is claimed. Further work should look for a closed-form bound, a stronger local certificate, or a genuinely different proof route rather than merely extending computation without expected value.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.


## Research-facing status

- Complete original solutions: none claimed in this dossier.
- Candidate proof/disproof: none.
- Internally verified: none.
- Partial theorem: Agent 132's seven-point compatibility bound and exact integer replay are author-level, with independent review pending. Conditional on it, Agent 49's nine-to-19-point recurrence gives coefficient \(13612/15181-o(1)\); Agent 20's exact extension through \(m=1000\) gives the stronger coefficient \(72435077480588/80784101824875-o(1)\) for the asymptotic lower bound. The recurrence arithmetic passes Lean 4.36.0-rc2 and is independently reproduced by a standard-library Python script. The incidence argument, root-triple square inequality, and seven-point theorem are not fully formalized. No complete original-problem solution or solution-count change is claimed.
- Next: independently audit the seven-point proof and the iterated congruence recurrence; investigate a closed-form or stronger structural bound. Retain the odd-order deletion gap as a separate route.
