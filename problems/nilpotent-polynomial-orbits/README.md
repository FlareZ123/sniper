# Sengupta integer-polynomial nilpotent orbits (Q1–Q3)

**Status: complete candidate for the linked Q1–Q2 bound questions; exact algorithmic candidate for Q3, with A16 independent mathematical/v3 source-scope ACCEPT; second independent nonauthor review and current-version/scoped priority HOLD. No verified increment.**

Source: Sayak Sengupta, [Nilpotent polynomials over Z, arXiv:2401.01435v3](https://arxiv.org/pdf/2401.01435v3), pp. 22–23. The open questions concern integer polynomials first hitting zero from a positive integer r; the first two ask about the maximum exact initial unit-increment run k after excluding r=s!−s−1, s≥3. Q3 asks for the possible first-hit indices m at each r≥5.

[Agent 46 manuscript](im-results/factorial-threshold-agent46.md) proves:

* For k≥3, r<(k+1)!−(k+1)−1, exact run k exists iff k! divides r+k+1; the hit must occur at k+1. Hence at k=C_r this is an exact equality criterion. Taking r=2k!−k−1 gives unbounded k even outside every excluded threshold, and defeats any uniform strict improvement in Q1.
* Increments of a first-zero orbit divide the current state and each subsequent increment; repeated noninitial blocks have at most three excess steps altogether. Every nonconstant-increment orbit has m≤C_r+ceil(log_2(r+C_r))+7; constant increments realize exactly divisors of r.
* The finite signed-divisor/Newton recursion classifies every possible trajectory, index and witnessing polynomial for each r, using the source's proved m≤r bound for r≥3. Q3 has an exact algorithmic characterization; a closed-form description of exceptional m beyond divisors is not claimed.

[Lean formal proof](sims/Orbit.lean), blob 629b0d1bc6e10a24ddd4f4f14630d1439a3706ea, checked with Lean 4.36.0-rc2: the precise Q1 equality theorem and Q2 counterexample family, plus root factorization and step divisibility, use only standard axioms (propext, Classical.choice, Quot.sound). [Exact enumeration](sims/orbit.py). A16 independently reconstructed the analytic results; the algorithm relies on Sengupta's global orbit-length theorem.

[Source notes](resources/source.md). Priority review must compare the original wording, subsequent version/publication and possible literature. Q1 and Q2 overlap; no separate counts are presumed. A16's [independent review and new theorem](im-results/modular-period-spectrum-agent16.md) accepts the exact A46 proof mathematics (A–D), with Q3 interpreted algorithmically and v3 source-scope acceptance for Q1/Q2. The latest version and scoped novelty remain HOLD; a second independent nonauthor review is required.

## New modular-period theorem (A16)

For every r≥3, an exact first-hit index m is either L or 2L, where L is the least positive modular return of 0 under f modulo r. For r=2^v, v≥2, the entire spectrum consists precisely of the positive divisors of r. This infinite family is proved without the source's global orbit bound, and [formalized in Lean](sims/OrbitPeriod16.lean), exact blob `902da2f95245036cccac633dfbb214d8e1bda73d`, with five reported declarations using only standard axioms. The exact power-of-two spectrum does **not** extend to powers of three even with index 2 adjoined: [A16's cubic construction](im-results/power-three-cubic-agent16.md) proves 4 belongs to S(3^(55+132t)) for every t≥0, with orbit r,r−1,r−3,r+23,0. It works for all positive r≡11547 mod14352. [Lean](sims/OrbitCubic16.lean), exact blob `796873c857fea5941577b87581a43ee14c7608fd`, three standard-axiom-only checks. The arbitrary-r closed-form spectrum remains unresolved. Both new theorems are author-level pending independent review; no additional original count.
