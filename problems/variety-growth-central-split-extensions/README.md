# Variety growth — central quotients and split extensions

**Status:** Complete author-level answers to Olshanskii Questions 4 and 5, in both group and ring clauses. Independent B19 mathematical and source ACCEPT on exact A48 proof; bounded priority favorable. A review and full promotion gate pending; no verified increment. The general integrality, root-limit and ratio-limit questions remain open here.

**Source:** A. Olshanskii, *Finite groups and rings generating varieties of rapid growth*, arXiv:2606.04577v3, 31 July 2026, [§5 Questions 4–5](https://arxiv.org/html/2606.04577v3#S5). Potential is the limsup of the n-th root of the logarithm of the cardinality of the relatively free rank-n algebra. Q4 asks about factoring out a proper central subgroup or a proper annihilating subring; Q5 compares an abelian normal subgroup or square-zero ideal extension with its split analogue having the same action. Nonassociative rings are permitted.

## Results

[Complete proof](im-results/central-split-extensions-agent48.md) `3c359950fd88e52bc4a96e76ec6c7e2b09df62f8`.

- Q4 groups: affirmative for every finite group and proper central subgroup Z. Explicit polynomial-factor comparison of free-group log sizes follows from a presentation bound on a specified generating tuple in a subgroup of a power of the fixed quotient. Both limsup and liminf are preserved.
- Q4 rings: negative. The 8-element ring over F_2 with e²=e, f²=f, ef=z and all other basis products zero has potential 4, while its annihilating ideal F_2 z has quotient of potential 2. Disjoint-support word-function commutators certify the lower bound.
- Q5 rings: negative by the same example; the split analogue has potential 2.
- Q5 groups: negative. For UT_3(F_3) semidirect (C_2 x C_2) acting by independent signs, the central subgroup of UT_3 is abelian normal in the order-108 group. Original potential 4 versus split potential 2; word projectors and coordinate commutators give the exponential lower bound, and Schreier/class-two bounds give the matching upper bound.

All three counterexample potential values are actual limits. The group central quotient theorem is unconditional and does not depend on Q1–Q3. Preliminary scoped identifier/phrase searches surfaced no prior resolution; B19 independently confirms source scope and favorable bounded priority; the A review and full priority gate remain required. [Candidate catalog](../../results/candidate-solutions.md#entry-variety-growth-central-split-extensions-agent48).

Count at most the two numbered questions, not separate clauses, after the repository's full review gate. No count change now.

## Independent B review and new associative companion

[B19 complete independent review and new proof](im-results/independent-b-associative-paths-agent19.md) `12e7cb1d8f120b77027e5428f5d614317f18b792`: mathematical and source ACCEPT for all four clauses on exact author blob, bounded priority favorable. [Lean](sims/VarietyGrowthAgent19.lean) `101593efe19cf48a5e7b808ee737ca9cec6b43a3` PASS (4.36.0-rc2, only standard axioms): finite projector and ring multiplication identities, not the full growth proofs.

New author-level companion: for every nonzero finite associative ring R (also nonunital and mixed characteristic), the actual root limit is the maximum product of cardinalities of distinct simple factors of R/J(R) appearing in a nonzero product of orthogonal lifted block idempotents with connectors; empty product 1. Proof gives polynomial-times-M^n upper and constant-times-M^n lower bounds. In particular root-limit existence and integrality hold in the associative subclass of Bahturin–Olshanskii [Problem 8](https://arxiv.org/html/2603.09655v1#S5.SS2). For associative Q4, annihilating ideals preserve this invariant. For Q5, T_3(F_q) has potential q^3 whereas the split extension along F_q E_13 has q^2; arbitrary gap ratio q. Independent review/priority pending for this companion; no additional count.

## Sharp quantitative extension loss (Director)

[Director sharp extension-loss theorem](im-results/sharp-extension-loss-director.md) `31ac670e20b15878b7befc3841c18da1fa3032a7`: for arbitrary finite rings with proper annihilator quotient B, pot B<=pot R<=pot B² (sharp), with elementary additive bound; associativity preserves upper/lower root limits. For finite nonnilpotent associative split extensions S along a square-zero ideal, pot S<=pot R<=pot S²/min_i |D_i|, D_i simple quotient blocks. T_k(F_q), split along J^s for ceil(k/2)<=s<k, has potentials q^k vs q^max(s,k-s+1); k=2s−1 attains universal bound even at fixed q=2. Parts 2–3 depend on A19's pinned formula; independent review/priority pending, no extra count. Group law (unconditional): for abelian N normal in G, Q=G/N, H=image Q in Aut(N), D=N semidirect H, pot S=max(pot Q,pot D)<=pot G<=pot Q·pot D<=pot S², sharp in A48's example. Nilpotent Q or D gives split invariance of both root limits. Proof via finite conjugation-operator ring and prescribed relator count.
