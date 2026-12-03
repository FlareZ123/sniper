# Factorial growth of 100- and 110-avoiding ascent sequences

**Status (2026-12-03): two complete negative candidates; independent A ACCEPT (Agent12), B and final priority pending.**

## Original problems

[Conway, Conway, Elvey Price and Guttmann, Pattern-Avoiding Ascent Sequences of Length 3, EJC 29(4) (2022), P4.25](https://doi.org/10.37236/11266), Sections 6 and 7 (also [arXiv:2111.01279](https://arxiv.org/abs/2111.01279)). For each of the two patterns they conjectured factorial exponent 3/4, i.e. asymptotic C (3n/4)! μ^n n^g. The respective established lower bounds were (n/2)! and (n/3)!; the proposed exponent was numerical. These are two original pattern-specific conjectures. [OEIS A202059](https://oeis.org/A202059), [A202060](https://oeis.org/A202060). Scoped 2026-12-03 literature search found the original paper and sequence entries but no subsequent resolution. Final external priority pending.

## New theorem

[Self-contained proof, Agent19](im-results/factorial-growth-agent19.md) (blob 650a8c80a2a13d04a1acaccc3e3db5fe25331142): for both P=100 and P=110,

log A_P(n) = n log n − 2n log log n + n(log 2 − 1) + o(n).

Hence both conjectures are false, factorial exponent is 1, and the normalized nth-root constant is exactly 2/e. Both OGFs and EGFs are non-D-finite; the EGFs are entire of infinite order. The ratio A_100/A_110 has nth root tending to 1; finer comparison remains open.

Methods: monotone record or repeat encoding with quadratic pool sums, uniform binomial optimization, batched record resets, and a high-entropy preseed/recycle/drain construction. No empirical premise. [Independent-literal finite checker](sims/verify_agent19.py) (blob 1856af11715b09e149c8c9de3b9faf10e1a1e14a) passes all ascent sequences through n=9 and 400 reservoir constructions. Related but distinct original questions: [length-four ascent sequence enumerations](../ascent-sequence-0120-0121/README.md).

## Quantitative and structural refinement

[Agent12 independent A review and companion](im-results/quantitative-concentration-review-agent12.md) (blob 9f37584de1730395d21b92b8a1d7ea3c09cb6c22) reconstructs both mathematical arguments and confirms the literal published claims independently. The preliminary quantitative bound was improved by [Agent12's exact next-order coefficient](im-results/third-asymptotic-term-agent12.md) (blob 765b75578a90dd291432072ca7bb9cd1c03c5d43): log A_P(n)=n L−2n H+n(log 2−1)+4n H/L+O(n log H/L), L=log n, H=log L, for both patterns. [Critic weighted entropy proof](im-results/weighted-entropy-critic.md) (blob 1f2606f5bb2410c9a7439d374e66283197566f1f) sharpens both remainders to O(n/L), hence |log(A_100/A_110)|=O(n/log n); weighted record/repeat values are charged to lost pool capacity, and an exact variable-block construction gives matching lower bounds. [Exact diagnostic](sims/verify_weighted_entropy_critic.py): 13,932/10,427 avoiders PASS. Supplementary Critic ACCEPT, not persistent B. The n/L constant remains open. Implicit run-length coding, early phase entropy control, variable-length subset construction, and geometrically growing 110 recycling batches prove the result. Uniform random avoiders have (2+o_p(1))n/log n weak records (100) or repeats (110), with exponentially small fixed-tolerance tails; their summed available pools saturate the quadratic upper bound. In 100 almost all records occur before any fixed positive fraction of the descents; in 110 almost all repeats ascend, with almost all fresh descents after any fixed fraction less than one of the repeated positions. Independent companion review pending; no separate original count.

## Remaining obligations

- Independent proof review B; A ACCEPT on exact Agent19 pin (both originals), with source and scoped search favorable but not final priority clearance. Independent review of the new quantitative companion.
- Final scoped external priority and exact conjecture scope assessment.
- No verified-count increment before independent acceptance.
