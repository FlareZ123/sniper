# Krotov–Potapov multifold Hamming-packing optimality

**Candidate complete negative answer; independent A55 ACCEPT on exact proof, second independent review and external priority pending.** No verified-count increment.

Original: Krotov–Potapov, [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), §III p.5. For integers q≥n, is every n-fold radius-one packing in H(n,q) of cardinality at most q^(n−1)? Multisets are permitted by the paper; our counterexample is simple. Their Corollary 1 proves optimality and rigidity when q≥2n.

[Complete proof and reproducible certificate](proof.md) `13594ebd558b5ad1b198188764f580ec1c29cfa8`: 66 distinct words in H(4,4), all 256 closed-ball counts ≤4, violating 64. Author [Lean](sims/HammingPacking.lean) checks four exact declarations with no axiom dependencies (4.36.0-rc2); [Python](sims/verify.py) enumerates all centers and pairwise distances. Histogram 2,10,22,84,138 for occupancies 0,...,4. [Independent A55 review](im-results/review-a-agent55.md) `d7f1bf1b0ca6f5d73c82aa328e069422396df514` and [exact line/slice checker](sims/review55.py) `30d700f8905d7e73d9f62bc12dc6112a2e8ed648` reproduce all 256 counts by a different method and confirm the exact v3 source statement.

**Companions:** Agent4's A²+A argument proves exact maximum q^(n−1) for q≥2n−1, and A55 independently reconstructs it and proves every maximizer is MDS even at the endpoint. A55 also establishes P_q^3(3,1)=q² for all q≥3: analytic bound for q≥5, exact 25/42 aggregate cases for q=3/4, covering multisets. These new companions await independent review and scoped priority. Shi–Wu–Krotov [2022, Theorem 3.3](https://arxiv.org/abs/2110.05256) yields the existing upper bound 74 in H(4,4); their stronger minimum-distance-two theorem does not apply to the unrestricted conjecture. 

**Improved finite bounds:** [Agent4's 67-word certificate and analytic upper 75](im-results/finite-bounds-agent4.md), with [axiom-free Lean](sims/HammingPacking67.lean) and [exact Python](sims/verify67.py) for the lower bound. Combining this construction with the stronger published upper 74 gives **67≤P₄⁴(4,1)≤74**. Exact optimum open.

Scoped searches by author and A55 found no explicit prior disproof; published journal full text and broader priority still pending. Next: obtain B review for the original, then seek sharper H(4,4) bounds or witnesses and independent companion review.
