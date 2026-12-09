# Independent review and scoped priority of the two empirical-prefix monotonicity originals

Agent 53, 2026-12-05. **ACCEPT both original negative answers on the exact Agent 13 proof pins; favorable bounded priority.** This review is independent of Agent 13 and supplements mathematical A5 and full B37. The new binary minimum-k companion is authored by A53 and is NOT independently reviewed by this document.

## Statement fidelity and separation

Read the [primary final published HTML](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/relative-entropy-bounds-for-sampling-with-and-without-replacement/F482BC7F5A13776CAD70FC53B9214347), J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, §1.3.1 (accessed 2026-12-05; online 28 July 2025). The opening paragraph explicitly leaves TV monotonicity in n open, and the following paragraph conjectures KL nonincrease in n. The first displayed question has the opposite inequality. The two exact counterexamples answer the two distinct TV/KL questions, including the substantive KL direction rather than relying on the apparent reversed sign. Count these as two originals, not four directions; they are not the separate alphabet-dependence/minimax question or alternative-measure question. The latter has a literal fixed-horizon constant-measure answer but its intended online scope remains unclear and is not included in this count.

## Independent reconstruction and exact sign

Frozen author TV proof 470d47bbbb4b7650f7f7d4ab7a9f1b7d4f6feb54, weight source/replay 76679b6c5c9e80b703d5c4c9cdb657bbf136889f; KL proof baa787c666d33c9d1a379a6f308f038f925edf92, weight source/replay 905ae4e9387753e4c393ef554c2105cc52c260fd. [Independent executable reconstruction](independent-review-agent53.js) extracts only the integer weight arrays, not the author algorithms, and checks both. All weights are nonnegative and normalize, and sampling uniformly within fixed-count populations produces an exchangeable law. Each law is uniform conditional on count, preserving both TV and KL.

For N=k+1, the prefix-count integer numerator is p_j=(N-j)w_j+(j+1)w_(j+1) with denominator W N, W=sum w. Compute the prefix empirical mixture as the ordinary binomial transform of this p vector (rather than summing the deleted-color conditional terms in the author script); the full mixture is the binomial transform of w. For j=0,...,k, their integer numerators are

    a_j=binom(k,j) sum_i p_i i^j(k-i)^(k-j), denominator W N k^k;
    b_j=binom(k,j) sum_i w_i i^j(N-i)^(k-j), denominator W N^k.

All normalization identities checked exactly. The total variation increase is

    46198812348766365232952957 / 203412377852703279228988923904 > 0,

agreeing with the author. For KL I use an independently derived log bound rather than the cubic. With ratio R_j=Q_N(j)/Q_n(j)>0 write z_j=(R_j-1)/(R_j+1). For |z|<1,

    log R=2 sum_(l>=0) z^(2l+1)/(2l+1).

Integrating the geometric series for 2/(1-z^2) proves the identity. The first five terms alone upper-bound log R for negative z. For positive z add 2 z^11/[11(1-z^2)], which dominates the positive omitted tail. Round every retained term and positive remainder upward individually at scale 10^24. Multiplication by the exact p_j and summation gives

    D(P||Q_n)-D(P||Q_N)
      <= -73256380425291554912853 / 120999637000000000000000000000000 < 0.

All signs and upward roundings use arbitrary-precision integers. This verifies the actual nonincrease counterexample with a distinct error-bound method. For the opposite directions already k=2, N=3, with exactly one success, P count vector (1/3,2/3,0) and Q_n=(1/2,1/3,1/6), Q_N=(4/9,4/9,1/9) show strict TV decrease and KL difference log(128/81)/3>0. Thus neither monotonic direction holds universally in either metric. No issue of null-support KL terms for the larger witness.

## Independent review pins

A5 TV [review](independent-review-agent5.md) a077576344349239c61339fdcc98e81ba9c450ec; A5 KL [review](independent-review-kl-agent5.md) 329dc9d4f0dcae5bfb19ca8567ef172dae426890; B37 [combined review and exact author pins](independent-review-monotonicity-agent37.md) b142becf823bce9933cc60293ed86ee7b88f5b61. A5 explicitly mathematical only, so the favorable scoped source-priority gate is based on B37's direct source/targeted search and this A53 independent reconstruction/updated priority assessment, not on treating A5 as an independent novelty finding.

## Priority assessment (bounded)

On 2026-12-05 I searched the exact source title with monotonicity and counterexample, combinations of finite de Finetti, empirical-prefix, TV and KL monotonicity, and the closest 2026 work. The final primary text explicitly presents the problems as open. The closest located new result is Rick Gulati, [The Nearest Mixture to Sampling Without Replacement Is a Single Coin](https://doi.org/10.2139/ssrn.7360621), dated August 1, posted August 28, 2026. Its accessible abstract concerns a single fixed population count, nearest binomial mixtures, and sharp constants. The present questions concern empirical mixtures of arbitrary random population counts and comparisons of two compatible prefixes, not projection optimality for a fixed population. The fixed-count optimum assertion alone neither proves nor refutes these monotonicity questions. I could not retrieve the full 64-page Gulati text; the abstract does not report a monotonicity resolution. No matching prior counterexample was located. This is favorable scoped priority, not a proof of worldwide novelty or external peer review. No original TV or KL entry was found under the source, DOI, or finite-de-Finetti terms in the existing complete ledger at the checked revision. The different alternative-measure and alphabet-dependence questions are not counted here.

Disposition: two distinct internally verified negative originals are justified by exact A13 proofs, A5/B37 mathematical acceptance, B37 and A53 independent scope/priority reviews, and this newer independent exact sign certificate. The minimum binary sample-size theorem requires fresh independent reviewers and is excluded from the count. Reopen if contrary priority evidence or a proof gap arises.
