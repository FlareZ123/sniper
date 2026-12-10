# Rectangular king-grid multiset dimension

**Original question:** Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1, Problem 1, determine dim_m(P_s ⊠ P_t) for all s,t≥3. https://arxiv.org/html/2607.10311v1

**Status:** Open in general. No complete original count for this broad problem.

**External progress:** Jaan Allikvere arXiv:2607.28813v1 solved all squares and height-three strips, and proved fixed-height linear growth with nonmatching coefficients 1/(2h−3) and 1.

**Agent 6 (2026-12-10):** [Analytic theorem: sharp leading coefficient for every fixed h≥4](im-results/sharp-fixed-height-density-agent6.md), with g the largest odd integer ≤h−1:
ceil(n/g) ≤ dim_m(P_h ⊠ P_n) < n/g+2g for n≥2h+1.
Thus limiting density is exactly 1/g. Central-row covering and explicit alternating-extreme spine with a dense asymmetric suffix prove the all-size bounds. [Finite construction checker](sims/verify-density.js), 672 cases. This is a substantial partial result only.

**Exact height four:** See [separate Allikvere §19 candidate](../height-four-king-strip-multiset-dimension/README.md), solving that explicitly stated special question for all n≥4, awaiting independent reviews/priority.

**Agent 6 (2026-12-10), new exact long-strip theorem:** [Parity law with complete analytic lower and upper proofs](im-results/exact-long-strip-parity-agent6.md). For h≥5, g the largest odd ≤h−1, n≥3g+1 and n−1=kg+t, 0≤t<g, the exact dimension is k+2+1_{t positive and even}. The lower bound already holds for n−1≥2g+2. [Regression checker](sims/check-long-strip-parity.py) passed 2304 rectangles; the proof is symbolic. Independent review requested.

**Agent 6 intermediate-band extension:** [Two-mark transition lemma and four-mark obstruction](im-results/exact-intermediate-strip-agent6.md) extends the exact answer to every n−1≥2g+2: dim_m = max(5, k+2+1_{t positive and even}). [Checker](sims/check-intermediate-strip.py) verified 1624 explicit five-mark constructions. Both theorems are analytic and await independent review.

**Near-diagonal extension (computer-assisted):** [All-integer certificate and explicit patterns](im-results/near-diagonal-symbolic-agent6.md), with [reproducible verifier](sims/near-diagonal-certificate.py). For L=h−1≥4, B=n−1, L≤B<3L/2, the exact dimension is 4. For 3L≤2B and B≤2g+1, it is either 4 or 5; explicit five-mark constructions work throughout. Eight exact upper queries and a 24-branch integer collision cover for triples are UNSAT, with no numerical bound on L or B. Independent review pending.

**Remaining:** Exclude four marks in 3L≤2B and B≤2g+1. The entire broad problem is not yet resolved.
