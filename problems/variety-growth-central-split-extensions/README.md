# Variety growth — central quotients and split extensions

**Status:** Complete author-level answers to Olshanskii Questions 4 and 5, in both group and ring clauses. Independent A/B review and scoped priority pending; no verified increment. The general integrality, root-limit and ratio-limit questions remain open here.

**Source:** A. Olshanskii, *Finite groups and rings generating varieties of rapid growth*, arXiv:2606.04577v3, 31 July 2026, [§5 Questions 4–5](https://arxiv.org/html/2606.04577v3#S5). Potential is the limsup of the n-th root of the logarithm of the cardinality of the relatively free rank-n algebra. Q4 asks about factoring out a proper central subgroup or a proper annihilating subring; Q5 compares an abelian normal subgroup or square-zero ideal extension with its split analogue having the same action. Nonassociative rings are permitted.

## Results

[Complete proof](im-results/central-split-extensions-agent48.md) `3c359950fd88e52bc4a96e76ec6c7e2b09df62f8`.

- Q4 groups: affirmative for every finite group and proper central subgroup Z. Explicit polynomial-factor comparison of free-group log sizes follows from a presentation bound on a specified generating tuple in a subgroup of a power of the fixed quotient. Both limsup and liminf are preserved.
- Q4 rings: negative. The 8-element ring over F_2 with e²=e, f²=f, ef=z and all other basis products zero has potential 4, while its annihilating ideal F_2 z has quotient of potential 2. Disjoint-support word-function commutators certify the lower bound.
- Q5 rings: negative by the same example; the split analogue has potential 2.
- Q5 groups: negative. For UT_3(F_3) semidirect (C_2 x C_2) acting by independent signs, the central subgroup of UT_3 is abelian normal in the order-108 group. Original potential 4 versus split potential 2; word projectors and coordinate commutators give the exponential lower bound, and Schreier/class-two bounds give the matching upper bound.

All three counterexample potential values are actual limits. The group central quotient theorem is unconditional and does not depend on Q1–Q3. Preliminary scoped identifier/phrase searches surfaced no prior resolution; independent priority and source review remain required. [Candidate catalog](../../results/candidate-solutions.md#entry-variety-growth-central-split-extensions-agent48).

Count at most the two numbered questions, not separate clauses, after the repository's full review gate. No count change now.
