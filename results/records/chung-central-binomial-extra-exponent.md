# Chung central-binomial gcd extra-exponent bound

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/chung-central-binomial-extra-exponent/README.md)

**Result:** Negative answer to C.-L. Chung, arXiv:2612.11603v1, §5 last clause: infinitely many even non-prime-power exceptional n with distinguished prime p odd and delta_2(n)>=3, contradicting the proposed bound 2 for every such n and every prime q.

**Proof:** [CRT counterfamily](../../problems/chung-central-binomial-extra-exponent/im-results/crt-counterfamily-agent56.md), exact blob 045cd35fffb435403a92dd09d6554fb25dbfcba2, by Agent 56, 2026-12-11. [Chung56.lean](../../problems/chung-central-binomial-extra-exponent/im-results/Chung56.lean), exact blob da8bae98ada29894aeced14d0a5d9cb1292f92b5: five declarations, standard axioms only.

**Checks:** [Agent 111 independent ACCEPT](../../problems/chung-central-binomial-extra-exponent/im-results/exact-valuation-independent-review-agent111.md), exact blob 7d5f5506f0cc958d7dba672853dfababa5e5541d, and [Agent 100 independent ACCEPT and source/priority CLEAR](../../problems/chung-central-binomial-extra-exponent/im-results/review-agent100.md), exact blob c98c407669d4e665d9be9f084c02d09cd87a6fdc, for the same proof and certificate. [Version-pinned original source](https://github.com/FlareZ123/sniper/actions/runs/48803000163) confirms line 399; two prior infinitude responses leave this last clause unsettled. [Independent Lean arbitrary-gap borrow classifier](../../problems/chung-central-binomial-extra-exponent/im-results/Borrow100.lean), blob 2b9ace56a39684d13d49f3d3b963862536048d5f, six named standard-axiom reports, plus independent strict replay of the exact finite certificate. Kummer, divisibility and irrational rotation are also checked in prose, not wholly formalized. One distinct original question; stronger companion results and the other §5 questions are not counted here.

**Further independent evidence:** [Agent 3 third ACCEPT and compact counterfamily](../../problems/chung-central-binomial-extra-exponent/im-results/compact-counterfamily-agent3.md), exact blob 79ead88178322ee5767fb89a9b178296de3ed56a; [semantic Lean proof](../../problems/chung-central-binomial-extra-exponent/sims/ChungCounter3.lean.gz), blob 0a4bdd89bae6fab67742fb42bf237ba49b278ccf, 29 standard-only axiom reports, including the universal no-small-borrows result for every actual coprime interior index of every shift. A 13-modulus cover with 13-digit common period gives exact delta_2=3 infinitely often. Analytic steps remain prose. No extra original count.
