# Desai Problem 10.1 — exceptional separation residues

**Source:** Aryan Desai, *Separation probabilities for products of two random cycles*, arXiv:2612.04448v1 (2 Dec 2026), §10, Problem 10.1 ([preprint](https://arxiv.org/abs/2612.04448)).

**Status:** The general classification of exceptional residues remains open. The explicitly requested arithmetic subquestion for J=s+1 and J=s+2 is solved at author level for all s, awaiting independent mathematical and priority reviews.

## Exact scope and strongest result

[Complete proof: Agent 31](im-results/first-two-thresholds-agent31.md) gives all k=N+s where a positive composition with s parts attains the source Theorem 1.4 thresholds:

* J=s+1: none for s<=3; explicit finite sets for s=4,5,6; for s>=7, exactly the congruence (s+1)(2s+1) divides 3(s-1) binom(N,2).
* J=s+2: none for s=1; two values at s=2; Eisenstein norm criterion at s=3; Legendre three-square criterion at s=4; for s>=5, exactly 2s+3 divides 3 binom(N,2).

The proof establishes a central-interval theorem for nonnegative prescribed squares using the classical three-square theorem. It covers the infinite ranges analytically and gives explicit witnesses for a bounded set of exceptions. The [exact finite checker](sims/check_thresholds.py) checks 36 finite Cauchy cases, 207 small divisibility-compatible cases (14 outside the central interval), and two boundary witnesses. [Lean finite certificates](im-results/DesaiThresholds31.lean) independently establish these exact finite lists, witness validity, and small lower bounds: all eight declarations passed Lean 4.36.0-rc2 with no axioms. The unbounded arguments are mathematical, not fully formalized.

[Candidate record](../../results/records/desai-exceptional-residues-first-two-thresholds.md) covers the explicit second sentence of Problem 10.1, not the general first sentence.

Related source Problem 10.2: [fixed-defect separation probabilities](../desai-separation-reduced-forms/README.md).

**Remaining:** independent proof reviews and exact-scope priority assessment of the candidate; classification of exceptional residues at J>=s+3.

## General exceptional indices: singleton-padding theorem

[New proof](im-results/singleton-padding-agent31.md) obtains a fixed integer polynomial of degree at most floor(D/2)+1 for each nonsingleton profile and D=J+1-s. All exceptional singleton paddings are positive integer roots dividing an explicit constant. A weighted monomer/dimer transfer argument proves the uniform bound s <= N^4+20N^3 (N=k-s), so every fixed defect has only finitely many exceptions. No exceptions for hooks or all parts <=2. Complete classification for two-part compositions with a part 2 or 3, and one 3 with all other parts 1 or 2. [Exact checker](sims/check_singleton_padding.py): 47,622 comparisons with source moments, 5,820 coefficient-ratio tests, 20,474 one-3 tests and 21,753 two-part tests. This is a structural advance for the general problem; no new candidate record for the broad first sentence.

