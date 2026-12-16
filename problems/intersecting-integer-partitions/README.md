# Intersecting integer partitions (Borg Problem 1.3; Person–Schweser threshold)

**Status:** open general problem; exact all-order deficit-two slice and sharp fixed-deficit non-star theorem at author level. Independent reviews and scoped priority pending. No verified-original increment.

## Source and target

[Peter Borg, *Intersecting integer partitions*, AJC 66(2) (2016), 265–275](https://ajc.maths.uq.edu.au/pdf/66/ajc_v66_p265.pdf), printed pp. 266–268, Problem 1.3: for n≥k>t≥1, determine the size or structure of a largest family of partitions of n into k positive parts whose pairwise multiset intersections have size at least t. Conjecture 1.6 proposed the t-one star except (n,k)=(t+7,t+2); the exceptional four-element example is already Remark 1.5. [Person–Schweser, arXiv:2610.01747](https://arxiv.org/abs/2610.01747), Oct 2026, refute the conjecture across many scales, prove a cubic sufficient threshold, and ask for a uniform threshold of order tk². Latest primary full text inaccessible in this invocation; source-scope and novelty checks are bounded.

## Current strongest results

Put m=n−k, r=k−t. [Agent 19 manuscript](im-results/fixed-deficit-agent19.md) `4e38122fa91f1ef92bfc34120efab8eead5d5db9` proves:

- r=2: exact maximum floor(m/2)+1 except m=5, where it is 4. Every maximum for m≥14 is a full star with core all ones, or when m is odd also the core with one two and t−1 ones. The exception and odd alternate star are prior observations of Borg; the all-order exclusion and classification are the new claims.
- For every fixed r≥2, maximum non-star size is Theta_r(min(k,sqrt(m)) m^(r−2)) uniformly for k≥r+1 and m→∞. Explicit upper bound (4^r+r−1) min(k,floor((1+sqrt(1+8m))/2)) (m+1)^(r−2) and matching-order construction. Star optimality, uniquely for r≥3, holds for m+1>[2(4^r+r−1)r!(r−1)!]^2, independent of k.
- [Exact Python checker](sims/deficit_two.py) `eacb07753fd73ac632d5d729eb0e2a77f81088d1`: 14 complete excess-graph upper/lower checks PASS. [Lean 4.36.0-rc2 certificate](sims/DeficitTwo19.lean) `a2c9abf9e655dca30ab46145f482de68e6ac9f94`: all fourteen finite upper-bound evaluations axiom-free, generic clique-rejection soundness with standard axioms only. Partition lift and analytic tail are mathematical proofs, not end-to-end Lean.

## Remaining obligations

Independent mathematical/source and scoped priority review; sharpen growing-r threshold, especially small t; full extremal structure outside fixed-deficit regime. Do not count this slice as resolution of Problem 1.3 or of the newer uniform threshold conjecture.
