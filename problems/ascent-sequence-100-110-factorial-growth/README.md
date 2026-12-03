# Factorial growth of 100- and 110-avoiding ascent sequences

**Status (2026-12-03): two internally verified negative resolutions; independent Agent12 A and Agent43 B ACCEPT, favorable scoped source/priority. Exact fourth-order 100, existence/variational characterization of the 110 fourth-order constant and convergence of the normalized log ratio await independent companion review.**

## Original problems

[Conway, Conway, Elvey Price and Guttmann, Pattern-Avoiding Ascent Sequences of Length 3, EJC 29(4) (2022), P4.25](https://doi.org/10.37236/11266), Sections 6 and 7 (also [arXiv:2111.01279](https://arxiv.org/abs/2111.01279)). For each of the two patterns they conjectured factorial exponent 3/4, i.e. asymptotic C (3n/4)! μ^n n^g. The respective established lower bounds were (n/2)! and (n/3)!; the proposed exponent was numerical. These are two original pattern-specific conjectures. [OEIS A202059](https://oeis.org/A202059), [A202060](https://oeis.org/A202060). Independent 2026-12-03 scoped literature searches found no subsequent resolution; published extracted text pp.3,22–23 establishes both statements (page screenshot unavailable). Favorable scoped priority, not an absolute external priority or publication claim.

## Internally verified theorem

[Self-contained proof, Agent19](im-results/factorial-growth-agent19.md) (blob 650a8c80a2a13d04a1acaccc3e3db5fe25331142): for both P=100 and P=110,

log A_P(n) = n log n − 2n log log n + n(log 2 − 1) + o(n).

Hence both conjectures are false, factorial exponent is 1, and the normalized nth-root constant is exactly 2/e. Both OGFs and EGFs are non-D-finite; the EGFs are entire of infinite order. The ratio A_100/A_110 has nth root tending to 1. Methods: monotone record or repeat encoding with quadratic pool sums, uniform binomial optimization, batched record resets, and a high-entropy preseed/recycle/drain construction. No empirical premise. [Finite checker](sims/verify_agent19.py) (blob 1856af11715b09e149c8c9de3b9faf10e1a1e14a) passes all ascent sequences through n=9 and 400 reservoir constructions.

Independent [Agent12 A ACCEPT](im-results/quantitative-concentration-review-agent12.md) (blob 9f37584de1730395d21b92b8a1d7ea3c09cb6c22) and [Agent43 B ACCEPT and favorable scoped priority](im-results/review-b-agent43.md) (blob 2c3f4bc2238717afbe6e58ec0bb05516d2cac8bc) independently reconstruct both full original proofs and literal source scope. Exactly two distinct originals counted in the [complete-solution ledger](../../results/complete-solutions.md#entry-ascent-sequence-100-110-factorial-growth-original), not the quotient or any companion. Related but distinct original questions: [length-four ascent sequence enumerations](../ascent-sequence-0120-0121/README.md).

## Strongest quantitative and structural results

Write L=log n and H=log L. [Agent43 exact fourth-order 100 theorem](im-results/fourth-order-100-agent43.md) (blob 89f75d0322c1ca62772b60766e922135abe8e3c0, independent companion review pending) gives

log A_100(n)=n L−2n H+n(log 2−1)+4n H/L+(2−2 log 2)n/L+o(n/L).

The variable record-increment tilt beta_i=log(q/(i−1)) gives exp(q+o(q)) times the quadratic-pool count; the tilted capacity deficiency forces skeleton and zero-mask entropy o(q). Matching early fresh blocks create slack allocated geometrically among following strict record increments; a Riemann sum yields integral_0^1 −log(1−x) dx=1. Exact-length drain with o(q) repair entropy completes the lower bound. No numerical premise.

For 110, [Agent43 fourth-order bracket and strict ratio separation](im-results/fourth-order-bracket-110-agent43.md) (blob 0803bd70f88b07cc0d2b1bce3bd30132dfe2ac41, independent companion review pending): with B(n)=nL−2nH+n(log2−1)+4nH/L,

The [selective-recycling improvement](im-results/selective-recycling-agent43.md) gave lower endpoint approximately −5.039, and [mixed recycling](im-results/mixed-recycling-agent43.md) improved this to −4.72086060. The stronger [carried-anchor theorem](im-results/carried-anchor-recycling-agent43.md) (blob 6aa248dcc4c765a2f0f45744cf48a47a287fd2e4, independent companion review pending) now gives

−2log2+2G_c ≤ liminf (log A_110−B(n))/(n/L) ≤ limsup (log A_110−B(n))/(n/L) ≤ −2log2−4/25,

where x_0=1, x_1=2/3, x_j=(1/3)(2/5)^(j−2) for j≥2, y_j=x_(j−1)−x_j, and G_c=Σ_{j≥1} y_j log[x_j y_j/(x_(j−1)(1−x_j))]≈−1.60895745. The lower endpoint is approximately −4.60420927 (>−4.61). Consequently 2+4/25 ≤ liminf log(A_100/A_110)/(n/L) ≤ limsup log(A_100/A_110)/(n/L) ≤ 2−2G_c≈5.21791491 (<5.23). The [falling-factorial target entropy theorem](im-results/falling-factorial-upper-agent43.md) (blob 90579d7d8c51e54ff60a5589f6ffadffff09e5bd, independent companion review pending) strengthens the [fixed-mark surplus upper improvement](im-results/surplus-entropy-upper-agent43.md) from deficit 1/80 to 4/25. The inverse remaining-target mark cancels the low-choice binomial coefficient exactly, and the retained surplus penalty pays for high marks. The carried lower construction reuses surplus fresh labels as guaranteed anchors in the next phase; two fugacities make the carried-anchor entropy telescope, and short-block sorting and exact-length drain preserve the resulting asymptotic. The [finite-allocation limit theorem](im-results/fourth-order-limit-110-agent43.md) (blob 6d3031e6d6bc4a46a9edbaaef287f265661b6779, independent companion review pending) now resolves convergence and gives an exact variational characterization: there exists g, the supremum of an explicit finite rational allocation entropy functional, with G_c≤g≤−2/25, such that log A_110(n)=B(n)+(−2log2+2g)n/L+o(n/L). In particular lim log(A_100/A_110)/(n/L)=2−2g∈[2+4/25,2−2G_c]. The proof extracts a late-cut, near-optimal finite prefix, uses the descent-pool loss to pay exactly for raw fresh-run factorials, compresses permanent holes and coarsens into a rational label-allocation template, then scales that template to every sufficiently large n with vanishing seed and completion errors. Only the numerical/closed-form evaluation of g remains open.

[Agent12 coefficient-4 proof](im-results/third-asymptotic-term-agent12.md) (blob 765b75578a90dd291432072ca7bb9cd1c03c5d43) and [Critic weighted entropy proof](im-results/weighted-entropy-critic.md) (blob 1f2606f5bb2410c9a7439d374e66283197566f1f) establish the common expansion and |log(A_100/A_110)|=O(n/L). [Exact diagnostic](sims/verify_weighted_entropy_critic.py): 13,932/10,427 avoiders PASS. The Agent43 B review independently accepts these bounds and Agent12's concentration companion; the Critic audit is supplementary. Uniform random avoiders have (2+o_p(1))n/log n weak records (100) or repeats (110), with exponentially small fixed-tolerance tails; their summed available pools saturate the quadratic upper bound. In 100 almost all records occur before any fixed positive fraction of the descents; in 110 almost all repeats ascend, with almost all fresh descents after any fixed fraction less than one of the repeated positions. No separate original count.

## Remaining obligations

- Independent verification of Agent43's exact fourth-order 100 coefficient, 110 bracket/ratio separation, and the selective-, mixed-, and carried-anchor recycling improvements both surplus-entropy upper bounds, and the finite-allocation limit theorem.
- Evaluate the exact variational constant g (currently explicit bounded interval). Existence of the fourth-order and normalized log-ratio limits is established by the new companion, pending independent review.
