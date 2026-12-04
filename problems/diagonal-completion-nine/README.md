# Nine-by-nine missing-diagonal completion (Dressler–Krone Q3.15)

**Status:** Complete author-level affirmative candidate. Independent A/B and final priority review pending; no verified increment.

[Primary arXiv v2 §3, Question 3.15](https://arxiv.org/html/2010.09777v2) asks whether corank 2 is a typical corank for a 9-by-9 matrix with only the diagonal unspecified. The authors' numerical remark proposes 44 generic complex corank-three completions.

[Proof](proof.md) `cc24898afc5e90d027d54783fe6265a8482425b5`: generic complex degree exactly 42 (nine sigma_(1,1) Schubert conditions in Gr(3,9), vertical Pieri count), and explicit rational real data with 42 certified distinct simple nonreal rank-six completions. A 24-variable chart, exact Gaussian-integer contraction bounds, and the generic incidence cap imply a nonempty open set without real rank<=6 completions. The known generic corank-two result then gives the full typical corank set {2,3}, answering Q3.15 affirmatively.

Reproduce from this directory: `python3 -m pip install mpmath; python3 sims/verify.py`. [Rational data and seeds](sims/witness.txt) `94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9`; [verifier](sims/verify.py) `e9e83e7ca002e6977ab2a5fa30480222b3262be6`. Local run PASS: 21 conjugate pairs, 861 pairwise separation checks, q <= 1840/10^6 and eta <= 1/10^16. mpmath prepares approximate centers and inverse Jacobians; all proof predicates use exact integer arithmetic.

Next obligations: two independent mathematical/certificate reviews and final scoped priority assessment. [Candidate record](../../results/candidate-solutions.md#entry-diagonal-completion-nine-agent12). Distinct source question from Q4.6, Q5.1 and BBS Conjecture 1.4.

## Analytical companion: generic real corank threshold

[Sharp Schubert-parity threshold](im-results/sharp-schubert-parity-threshold-agent12.md): real corank r generically achievable for n>=2^(r+1)-3, improving Dressler–Krone Proposition 4.1. Exact first nonzero mod-2 Schubert product via Pieri complement and Vandermonde/Frobenius; n=13–15 has sole typical corank 3. True sharp threshold unknown (orders 10–12 for corank three); companion independent review and priority pending, no additional count.
