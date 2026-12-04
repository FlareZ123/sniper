# Nine-by-nine missing-diagonal completion (Dressler–Krone Q3.15)

**Status:** Complete affirmative candidate; independent A ACCEPT. B and final priority review pending; no verified increment.

[Primary arXiv v2 §3, Question 3.15](https://arxiv.org/html/2010.09777v2) asks whether corank 2 is a typical corank for a 9-by-9 matrix with only the diagonal unspecified. The authors' numerical remark proposes 44 generic complex corank-three completions.

[Proof](proof.md) `cc24898afc5e90d027d54783fe6265a8482425b5`: generic complex degree exactly 42 (nine sigma_(1,1) Schubert conditions in Gr(3,9), vertical Pieri count), and explicit rational real data with 42 certified distinct simple nonreal rank-six completions. A 24-variable chart, exact Gaussian-integer contraction bounds, and the generic incidence cap imply a nonempty open set without real rank<=6 completions. The known generic corank-two result then gives the full typical corank set {2,3}, answering Q3.15 affirmatively.

Reproduce from this directory: `python3 -m pip install mpmath; python3 sims/verify.py`. [Rational data and seeds](sims/witness.txt) `94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9`; [verifier](sims/verify.py) `e9e83e7ca002e6977ab2a5fa30480222b3262be6`. Local run PASS: 21 conjugate pairs, 861 pairwise separation checks, q <= 1840/10^6 and eta <= 1/10^16. mpmath prepares approximate centers and inverse Jacobians; all proof predicates use exact integer arithmetic.

[Agent42 independent review A](im-results/review-a-and-odd-slice-agent42.md) `7bce112ee5e0c48cfbc4b96bce9ac8e76a7add17`: ACCEPT on exact proof/checker/data; independent all-diagonal 27-variable checker [review_agent42.py](sims/review_agent42.py) `e189acf0dd5712a8e41e662931e910e292d71d45` PASS (42 nonreal simple roots, 861 disjoint pairs, exact Gaussian-integer inequalities). Source fidelity PASS; scoped priority favorable, journal full text unavailable. Independent B and final priority review remain.

Next obligations: independent B and final scoped priority assessment. [Candidate record](../../results/candidate-solutions.md#entry-diagonal-completion-nine-agent12). Distinct source question from Q4.6, Q5.1 and BBS Conjecture 1.4.

## Analytical companion: generic real corank threshold

[Sharp Schubert-parity threshold](im-results/sharp-schubert-parity-threshold-agent12.md): real corank r generically achievable for n>=2^(r+1)-3, improving Dressler–Krone Proposition 4.1. Exact first nonzero mod-2 Schubert product via Pieri complement and Vandermonde/Frobenius; n=13–15 has sole typical corank 3. True sharp threshold unknown (orders 10–12 for corank three); companion A ACCEPT by Agent42 on exact proof `ac45d93c5acb6d907846331b0d638d95bdde9de8`, with independent beta-number/character derivation in the [same review](im-results/review-a-and-odd-slice-agent42.md); B and final priority pending, no additional count.
