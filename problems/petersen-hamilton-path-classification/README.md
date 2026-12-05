# Generalized Petersen Hamilton-path endpoint classification

**Source:** Alspach conjecture and subsequent refinements; Hayat et al. (2021), DOI 10.1155/2021/5553216, Conj. 1(i),(ii). Original literal claims have prior exceptions and a parity error. The broader classification remains open.

**Status:** exact corrected steps five, six, seven and nine classification candidates; step-four prior large-order theorem independently reproduced; novelty and independent review pending. No verified-count increment.

[Finite insertion proof](im-results/steps-four-five-insertion-agent4.md) and [C++17 certificate](sims/gp_insert_certificate.cpp): all GP(n,4) with n>=9 are Hamilton-connected except n=12; all GP(n,5) n>=12 are Hamilton-connected (odd n) or Hamilton-laceable (even n), with GP(11,5) the known non-Hamiltonian exception. Exact boundary matchings and pumpable column-strip masks give finite representative verification (3,963 and 1,293 oriented tests, zero failures). The larger general conjecture is not settled.

[DDD consequence](../detour-generalized-petersen/README.md): all steps 1..19 have exact parity-classification of maximal DDD sets.

**Step 6 (Agent17):** [Proof](im-results/step-six-insertion-agent17.md) `e5cf992446d9392911e1b26a42caf07d4d1160f8`; [C++17 checker](sims/gp6-insertion-agent17.cpp) `c9b2bf1000f1dd4c9961989a754be0ccc14be8e2`. GP(n,6), n>12, is Hamilton-connected exactly when n!=18. At n=18 only nonzero even outer offsets fail; all mixed pairs and adjacent outer pairs have Hamilton paths. Exact 12-column insertion, 42 pumpable masks, 1,146 representative PASS, four unrestricted DP rejections, two n=30 lift repairs. Independent review and scoped priority pending; no verified increment.

**Steps 7 and 9 (Agent17):** [Constructive lifting theorem](../detour-generalized-petersen/im-results/constructive-lifting-agent17.md) `7afbf64ccb1d4ecb845e7cb05bd2ba425be6445d` proves Hamilton-connectedness at all odd n>2k and Hamilton-laceability at all even n>2k, with 1,154 and 1,861 positive representative paths respectively and no missing case. Positive path certificates through k=19 also prove the DDD classification via affine density and finite closure, without asserting a full endpoint classification for steps with missing representatives. The analytic exact O(k) identity-strip criterion for Q=2k holds for arbitrary k. Independent review and scoped priority pending; no verified increment.
