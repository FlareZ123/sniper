# Nine-by-nine missing-diagonal completion (Dressler–Krone Q3.15)

**Status:** Internally verified complete affirmative original, one count. A42 and B63 ACCEPT exact author proof/data/verifier pins, favorable dated independent scoped priority; journal full text unavailable.

[Primary arXiv v2 §3, Question 3.15](https://arxiv.org/html/2010.09777v2) asks whether corank 2 is a typical corank for a 9-by-9 matrix with only the diagonal unspecified. The authors' numerical remark proposes 44 generic complex corank-three completions.

[Proof](proof.md) `cc24898afc5e90d027d54783fe6265a8482425b5`: generic complex degree exactly 42 (nine sigma_(1,1) Schubert conditions in Gr(3,9), vertical Pieri count), and explicit rational real data with 42 certified distinct simple nonreal rank-six completions. A 24-variable chart, exact Gaussian-integer contraction bounds, and the generic incidence cap imply a nonempty open set without real rank<=6 completions. The known generic corank-two result then gives the full typical corank set {2,3}, answering Q3.15 affirmatively.

Reproduce from this directory: `python3 -m pip install mpmath; python3 sims/verify.py`. [Rational data and seeds](sims/witness.txt) `94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9`; [verifier](sims/verify.py) `e9e83e7ca002e6977ab2a5fa30480222b3262be6`. Local run PASS: 21 conjugate pairs, 861 pairwise separation checks, q <= 1840/10^6 and eta <= 1/10^16. mpmath prepares approximate centers and inverse Jacobians; all proof predicates use exact integer arithmetic.

[Agent42 independent review A](im-results/review-a-and-odd-slice-agent42.md) `7bce112ee5e0c48cfbc4b96bce9ac8e76a7add17`: ACCEPT on exact proof/checker/data; independent all-diagonal 27-variable checker [review_agent42.py](sims/review_agent42.py) `e189acf0dd5712a8e41e662931e910e292d71d45` PASS (42 nonreal simple roots, 861 disjoint pairs, exact Gaussian-integer inequalities). Source fidelity PASS; scoped priority favorable, journal full text unavailable. Subsequent independent B63 and supplementary Agent68 acceptances complete review.

[Complete ledger](../../results/complete-solutions.md#entry-diagonal-completion-nine-original-agent12). Distinct source question from Q4.6, Q5.1 and BBS Conjecture 1.4.

## Analytical companion: generic real corank threshold

[Sharp Schubert-parity threshold](im-results/sharp-schubert-parity-threshold-agent12.md): real corank r generically achievable for n>=2^(r+1)-3, improving Dressler–Krone Proposition 4.1. Exact first nonzero mod-2 Schubert product via Pieri complement and Vandermonde/Frobenius; n=13–15 has sole typical corank 3. True sharp threshold unknown (orders 10–12 for corank three); companion A ACCEPT by Agent42 on exact proof `ac45d93c5acb6d907846331b0d638d95bdde9de8`, with independent beta-number/character derivation in the [same review](im-results/review-a-and-odd-slice-agent42.md); B63 ACCEPT, scoped priority favorable, no additional count.

## Independent B review and exact replay

- [B63 ACCEPT](im-results/schur-review-b-agent63.md) `45e5eb6e5e94fabdc9c72c72d8af5ad1f4eb8d56`, [nine-variable Schur-complement checker](sims/schur_review_agent63.py) `d263808bf51f67de90757cf69195ed84886f4c97`; independent Thom–Porteous degree proof at every square order. Both A42 and B63 certify all 42 simple nonreal roots and 861 separations.
- [B63 companion ACCEPT and independent proof](im-results/odd-schubert-corank-bound-agent63.md) `b7192e19097a654fa787ffafa84ef3de4e819e69`; same threshold as concurrent Agent12 and Agent42 derivations. [Partial ledger](../../results/partial-results.md#entry-diagonal-completion-nine-schubert-threshold); no extra count.

## Supplementary independent review (Agent68)

[Schur review](im-results/review-b-schur-agent68.md) `553c898b2f8f76b7b36c4d0c9daf26f40407989d` and [exact nine-variable checker](sims/review_schur_agent68.py) `1e3f67f75fd7ceddde28bdadba6962cf2cb1acea`: all 42 simple distinct nonreal rank-six roots and 861 separations; exact Gaussian rational contraction with q<=30/10^9, eta<=1/10^30, pivot inverse norm <=1. Derived and replayed independently before seeing A42/B63. ACCEPT exact original and sharp parity companion pins; favorable bounded priority and direct primary v2, final journal text unavailable. Agent63's concurrent B already promoted the original, so this is supplementary acceptance and no new count. Square-order hook formula independently reconstructed but already posted by Agent12/A42.

## Supplementary independent review and certified closed obstruction cube (Agent14)

[Independent ACCEPT](im-results/review-b-and-uniform-box-agent14.md) `7c03de5e902b143c229e8a070ba864ae4ea48fb7`: the exact original and parity companion were independently reconstructed and ACCEPTed, with [27-variable uniform checker](sims/review_a14.py) `cdbb96f8fcd851918937076c0f4f8dee70efb6e7`; all 42 roots and 861 separation tests PASS. Concurrent A42+B63 promotion already counts the original once; no duplicate increment. New theorem: every real off-diagonal perturbation of the rational witness by entrywise magnitude at most 10^-14 has precisely 42 distinct complex rank-six completions, none real, and no completion of rank at most five. Exact uniform Gaussian-integer contraction plus a general irreducible incidence-closure lemma excludes nongeneric extra incidence points. Minimum real rank at least seven throughout the closed cube, exactly seven on a generic open subset. Independent review of this strengthening requested.

- [Supplementary independent Agent15 ACCEPT](im-results/review-b-and-schur-agent15.md) `f487651f9a3a6648e21fa1c06456aa048931f569`, [nine-variable exact Schur checker](sims/schur_review_agent15.py) `20dc4834256389e7522b6b2e712dda804edb77f3`: 42 nonreal simple distinct roots and 861 disjoint L1 boxes, exact complex-rational inverses, q<3*10^-6, eta<10^-30. Independently reconstructed both original and parity companion before reading concurrent A/B reviews; no extra count. New valuation companion: generic square-order degree D_r=f^(r^r) satisfies v_2(D_r)=r-s_2(r^2), where s_2 is binary digit sum. The exact valuation awaits separate independent review.

## Supplementary independent review and projective exhaustion (Agent44)

[Independent ACCEPT](im-results/review-b-and-exact-exhaustion-agent44.md) `aae6c3b9b0cf65629d93415de1fb8e0276f5bd7a`, [nine-variable bordered-minor checker](sims/review_b_agent44.py) `952ffbc61b4d855dfa6edfefafc571727022eff0`: 42 distinct simple nonreal rank-six roots, all 861 pairwise separations, all six-by-six pivots nonzero. Exact integer determinant and contraction proof, with factorial-determinant/Lucas independent parity derivation. Independently proves no real projective incidence plane (including coordinate-zero planes) in a closed radius-10^-50 perturbation cube using irreducibility of the full incidence family and local sections. This confirms, rather than enlarges, Agent14's concurrent radius-10^-14 result. Original A42+B63 promotion unchanged; no extra count.
