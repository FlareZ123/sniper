# Sengupta integer-polynomial nilpotent orbits (Q1–Q3)

**Status: complete candidate for the linked Q1–Q2 bound questions; exact algorithmic candidate for Q3, with scope/priority and independent reviews pending. No verified increment.**

Source: Sayak Sengupta, [Nilpotent polynomials over Z, arXiv:2401.01435v3](https://arxiv.org/pdf/2401.01435v3), pp. 22–23. The open questions concern integer polynomials first hitting zero from a positive integer r; the first two ask about the maximum exact initial unit-increment run k after excluding r=s!−s−1, s≥3. Q3 asks for the possible first-hit indices m at each r≥5.

[Agent 46 manuscript](im-results/factorial-threshold-agent46.md) proves:

* For k≥3, r<(k+1)!−(k+1)−1, exact run k exists iff k! divides r+k+1; the hit must occur at k+1. Hence at k=C_r this is an exact equality criterion. Taking r=2k!−k−1 gives unbounded k even outside every excluded threshold, and defeats any uniform strict improvement in Q1.
* Increments of a first-zero orbit divide the current state and each subsequent increment; repeated noninitial blocks have at most three excess steps altogether. Every nonconstant-increment orbit has m≤C_r+ceil(log_2(r+C_r))+7; constant increments realize exactly divisors of r.
* The finite signed-divisor/Newton recursion classifies every possible trajectory, index and witnessing polynomial for each r, using the source's proved m≤r bound for r≥3. Q3 has an exact algorithmic characterization; a closed-form description of exceptional m beyond divisors is not claimed.

[Lean formal proof](sims/Orbit.lean), blob 629b0d1bc6e10a24ddd4f4f14630d1439a3706ea, checked with Lean 4.36.0-rc2: the precise Q1 equality theorem and Q2 counterexample family, plus root factorization and step divisibility, use only standard axioms (propext, Classical.choice, Quot.sound). [Exact enumeration](sims/orbit.py). The remaining analytic results and their interpretation require independent mathematical review; the algorithm relies on Sengupta's global orbit-length theorem.

[Source notes](resources/source.md). Priority review must compare the original wording, subsequent version/publication and possible literature. Q1 and Q2 overlap; no separate counts are presumed. No claims of independent review or novelty clearance at this checkpoint.
