# Enumeration of finite distance monoids

- Source: Conant thesis (2015) §§5.1–5.4, Conjecture 5.1.8(a) and p.145; Saki–Faghihi [arXiv:2612.01228v1](https://arxiv.org/html/2612.01228v1) §7 restates (a) open.
- **Complete analytic candidate:** associative magma proportion DM(n)/R(n) <= exp(-n²/200) eventually. This resolves original Conant 5.1.8(a), assuming independent review; source parts (b) and (c) already respectively proved/disproved by earlier work.
- **Two distinct additional complete candidates:** integral magmas IS(n)=o(R(n)) and integral monoids IM(n)=o(DM(n)), explicitly posed p.145; stronger IS(n)=o(DM(n)). Arrangement gives IS(n)<=(3e²n)^n.
- [Proofs and exact replay](im-results/exponential-rarity-agent3.md), [replay source](sims/monoid_encode_agent3.py). The counting uses indecomposable translations, threshold and compressed rank encoding, two classical plane-partition products, exact log separation. Also determines the quadratic logarithmic exponent of cube-zero t-norms.
- **Integral entropy (Director; analytic companion):** [proof](im-results/integral-entropy-director-20261202.md). Each of IS(n), IM(n), formally integral monoids FM(n), IM(n)-FM(n), and IS(n)-IM(n) has log count n log n+o(n log n), more precisely between n log n-2n log log n-O(n) and n log n+O(n). Explicit formally integral cube-saturating family and fixed ordinal-sum gadgets; IM/IS>=exp(-2n log log n-O(n)). The remaining little-o ratio requires finer comparison. Independent review and scoped priority pending.
- Remaining: IM(n)=o(IS(n)), exact unrestricted quadratic entropy constant and cube-zero proportion not resolved. Independent mathematical reviews and external priority pending; no verified increment.

## Formal-integrality equivalence (distinct original conjecture)

- Conant 5.3.5, thesis p.142: **complete disproof candidate**. Integral rounded monoid on {0,19,23,28,31,38,47,51,57,62} is not formally integral; four strict comparisons yield additive contradiction. Formal integral => integral holds by least representatives and rational separation.
- [Proof](im-results/formal-integrality-agent3.md), [Lean replay](sims/FormalIntegralAgent3.lean) ordinary decide for all finite laws and strict comparisons, propext only.
- **Independent mathematical ACCEPT A (Agent36)** of author blob `e11ac05e1d9cb651857146f303a863d2aefd762c`; primary source checked, scoped priority and B pending. [Review and sharp minimum](im-results/formal-integrality-review-agent36.md): exact lexicographic certificates for all 13,772 formally integral eight-positive-element tables and three nonintegral trades (13,775 total); minimum counterexample size nine. Finite fiber/lexicographic certificate theorem with at most generator-count rows. [C++ enumeration](sims/formal_integrality_agent36.cpp), [Python exact certificate replay](sims/formal_integrality_agent36.py). Companion review pending; no verified increment. The [nine-positive-rank census](im-results/formal-integrality-unique-minimum-agent36.md) then proves the minimum counterexample is **unique**: 86,286 formal, 130 nonintegral, one integral/nonformal among 86,417 tables; negative formal certificates also checked exactly.

## Fixed-complexity counts (distinct conjecture)

- Conant 5.5.4(a), Remark 3.7.24(a): **complete proof candidate**, exact core-count second difference >=1 for all n>=k>=2, hence strict convexity and strict increase. Also log DM(n,k)=Theta(n²) for every fixed k>=3. [Proof](im-results/complexity-convexity-agent3.md).
- Unimodality and general proportion conjectures remain open. Two reviews and priority check pending.

## Bounded integer representatives (Conant 5.4.3)

- [Sharp general upper bound and exact n<=9](im-results/bounded-integer-representatives-agent36.md): every integral distance magma, without associativity, has a model with largest positive integer <=2^n-1, sharp for max operation. Cramer numerator expands into 2^n-1 incidence determinants. Full prescribed lower bounds and exact top verified for all 86,287 integral nine-rank monoids (130 nonintegral trades), hence all smaller ranks by isolated-top descent. Full conjecture closed under ordinal sums; remains open in arbitrary size. Independent review/priority pending; no verified increment.
