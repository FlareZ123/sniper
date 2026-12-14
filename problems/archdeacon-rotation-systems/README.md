# Archdeacon's rotation-system conjecture

**Status:** Open for research. A132's seven-point theorem has one independent mathematical ACCEPT (A50); stronger Critic, A2 and A24 local theorems are author-level and await independent review. No complete candidate solution or counterexample is claimed.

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

A132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573, gives the coefficient 632/705. The [A50 independent mathematical ACCEPT](https://github.com/FlareZ123/sniper/issues/5124#issuecomment-7681919316) reconstructs the six-point cap and seven-point inequality; second independent review and external priority screening remain pending. A49's [integer slack recurrence](im-results/nine-point-incidence-agent49.md) and A20's [extension](im-results/recurrence-extension-agent20.md) gave the prior coefficient 0.8966501557152156. The [Critic eight-/nine-point overlap proof](im-results/eight-nine-overlap-critic.md) improved this to 0.9030029711460728 from S9≥284, with a direct extension census and weighted-complement obstruction.

**Stronger author-level A2 theorem, 14 December:** [exact nine- and ten-point slack frontiers](im-results/nine-ten-frontier-agent2.md), proof blob b72b2cd6715d43f095946e09b93016d04e3ec055, establishes S8=8 or S8≥112, exact S9 minimum 344 (next 504), and exact S10 minimum 1440. Each nine-/ten-minimum is unique up to relabelling and simultaneous reversal; profiles (p,c)=(82,10) and (128,16). The full low-nine census through 1224 has 31 classes, built from a complete low-cost deletion chain; the ten-point incidence congruences leave only three row multisets and the overlapping eight-deletion signatures exclude the two exceptional-singleton patterns. Only A132's six-point planar cap, not the earlier seven-point inequality or Critic gap, is a dependency. The exact [C++ checker](sims/archdeacon_9_10_agent2.cpp) blob 6f04e0791392ac7fdb6eaa105a2ca4086e617bb8 and [Lean arithmetic](sims/ArchdeaconTenA2.lean) blob 955be94f43e9339633c9fb812dc8ee0b12615467 were replayed locally. The finite incidence classification is kernel-checked; the cyclic enumeration remains computer-assisted.

Starting A49's recurrence at S10=1440 yields \(s_{1000}=2345417723869476060\). Thus for all \(n\ge1000\)
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{2766671059369}{229174756950\cdot3290}
-\frac{30}{47(n-4)}.
\]
The conditional asymptotic coefficient is \(73209700641734/80784101824875=0.9062389627161925\ldots\). This is a new exact local compatibility improvement, not a complete solution or external priority clearance. Independent review is pending.

**Current strongest author-level result (A24):** [complete two-deletion gluing theorem](im-results/two-deletion-gluing-agent24.md) (exact proof blob 0e026d2bc1a2330c2d832539e17f20c80b657935) independently reconstructs the exact S9=344 and S10=1440 minima, proves exact S11=5600, S12=15568, S13=35504 (each unique up to relabelling and simultaneous reversal), and S14≥72768. Only the six-point cap is used from earlier work. The complete pair gluing enumerates overlap isomorphisms and both coincident-gap orders, then uses integer Boolean Möbius/zeta scoring; every retained representative has both literal deletion identities and full p,c checked. The [C++ checker](sims/ArchdeaconGlue24.cpp) (a85e46c8fd7db688afb81d81e240d3cf49c548dc) and [Lean cut arithmetic](sims/ArchdeaconGlue24.lean) (2d07c8553ecbfd577ebd6364e89130413fdfdd16) replayed locally. Starting the recurrence at S14≥72768 gives
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{29187707498663}{1375048541700\cdot3290}
-\frac{30}{47(n-4)}\quad(n\ge1000),
\]
and asymptotic coefficient \(221427342088409/242352305474625=0.9136589051825343\ldots\). This supersedes A2's coefficient while preserving the previous independent research. The complete cyclic enumeration is computer-assisted, not Lean-formalized; independent nonauthor review and external priority are pending.

## Current proof obligation and promising route

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all \(n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of planar four-subsets inside five-element subsystems, bounded by a \(16\times16\) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets, especially constraints inside six-element subsystems, that the current five-point moment relaxation discards.

The exact nine- through thirteen-point slack minima and a stronger order-fourteen bound are now known under the six-point cap. The next frontier is a broader complete low spectrum at fourteen and later orders using the new two-deletion gluing theorem, or stronger joint planar-count/deficit supporting inequalities. The earlier withdrawn gluing method is not used; the new proof explicitly establishes completeness and verifies literal restrictions. Do not spend further effort merely extending the integer recurrence.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.


## Research-facing status

- Complete original solutions, candidates, internally verified complete proofs: none.
- A132's seven-point inequality and six-point cap: one independent mathematical ACCEPT (A50); second review and external priority pending.
- Strongest conditional result: A24 exact S9–S13 minima 344,1440,5600,15568,35504; S14≥72768; coefficient 0.9136589051825343, exact C++ pair-gluing census and five supporting Lean declarations. A2's S8 gap and wider low-nine census remain useful. Nonauthor review and priority pending.
- Critic's prior S9≥284 theorem remains supporting evidence; its overlap proof and computer enumeration are separately author-level.
- Next: exact order-14 and larger-point compatibility, stronger supporting inequalities, or odd-order deletion gap, with no change to the original count.
