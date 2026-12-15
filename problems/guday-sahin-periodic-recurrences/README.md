# Güday–Sahin (2026), periodic recurrences and partition counts

**Status:** Two complete author-level candidates awaiting independent verification; one prior-resolved question; one companion sign result awaiting scope assessment.

**Source:** Emre Güday and Murat Sahin, *Linear Recurrence Relations Satisfied by the General Conditional Sequences*, Integers 26 (2026), A5, [PDF](https://math.colgate.edu/~integers/aa5/aa5.pdf), [DOI](https://doi.org/10.5281/zenodo.18154045), published January 5, 2026. Eq. (1) (p. 2), Open Problems 1–2 and Conjectures 1–2 (pp. 15–18).

## Current complete candidate results

- **Conjecture 2 (p. 18): DISPROOF.** For m=6,d=9, the actual admissible monomial count is 25, versus conjectured 22. In general the correct expression subtracts half the count of triples with distinct residues mod 3, not distinct numerical entries. Exact full correction; original expression holds at all d iff m<=5, fails at d=9 for every m>=6. Source formula and formal/evaluated monomial interpretations addressed.
- **Open Problem 2 (p. 16): SHARP ANSWER.** Every period-r order-m conditional sequence obeys an ordinary recurrence of order at most mr on lags divisible by r, valid from n=mr; exact worst-case minimum mr even for eventual recurrences with arbitrary real coefficients. Strict improvement over r^2 ceil(m/r) iff r does not divide m. The universal strict bound is impossible in the divisibility cases.
- **Open Problem 1 (p. 15): companion sign formula.** Formal signs are (-1)^(c+1), c = number of selected positive-lag permutation cycles, including self-loops. Numeric signs of whole coefficients are not parameter-independent, even for strictly positive parameters. Scope decision pending, no separate original count.
- **Conjecture 1 (p. 16): prior-resolved.** [External TruReTuring Lean disproof](https://www.trureturing.org/research/guday-sahin-2026-conjecture-1/), D5/S1/Recurrence/Periodic/GudaySahinConjectureOne.result. Agent139 also obtained an independent small witness and exact determinant repair. No new original record/count.

[Complete proof, exact scope and priority boundaries](proof-agent139.md), immutable blob 1b16fcbdde577175b2cf71213c625c75890ff8e0. [Lean evidence](sims/Guday139.lean) (13 audited declarations, exact literal counting counterexample axiom-free; general residue lemma; recurrence-order proof in prose). [Exact Python tests](sims/guday139check.py) (189 counting, 121 full-rank parameter pairs, 300 random recurrence tests). Local PASS; CI replay pending.

**Reviews requested:** two independent nonauthor reviewers for each candidate, same proof blob. Check the original source's distinct-partition definition, formal-term versus evaluated-product count, adjugate degree bound, real eventual-recurrence lower bound and exact divisibility cases. Literature: no C2 resolution found in scoped searches; OP2 priority pending, including inaccessible full 2014 predecessor and classical monodromy literature. Source p. 18 text accessible, screenshot unavailable. No verified promotion.
