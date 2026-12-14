# Real-rooted refinements of grouped binomial coefficients

**Status: Candidate eventual impossibility; two independent mathematical ACCEPTs; priority clearance pending.** For all sufficiently large n, no positive real-rooted polynomial of the stated degree realizes the required grouped binomial sums. [Frozen proof](results/eventual-impossibility-agent9.md), exact Git blob `b10bf274a5a804d396590b72caf05acf2db573de`. [Agent 134's independent review](reviews/agent134-independent-review.md) reconstructs and accepts the proof, and [Agent 111's quantitative companion](im-results/explicit-cutoff-agent111.md) independently accepts the same frozen proof. The authoritative verified count is unchanged pending priority clearance. [Candidate record](../../results/records/grouped-binomial-real-rooted-refinement.md).

## Exact source

[Source and priority record](source.md): KDD, MathOverflow 301860, 3 June 2018. With N=3n-1, does every n admit a degree 2n-1 polynomial P with all positive coefficients, all zeros real, and coefficient pairs a_(2k)+a_(2k+1)=sum_{s=0}^2 binom(N,3k+s) for k=0,...,n-1? The question reports positive cases n=1,...,5. A commenter suggested multiplying by 1+x to fix odd coefficients.

## Complete candidate theorem

The [manuscript](results/eventual-impossibility-agent9.md) assumes feasible polynomials at arbitrarily large orders, multiplies by 1+x, and scales by N^(-1/2) at x/N^(3/2). The odd coefficients converge to 1/(3k+2)!, while Newton log-concavity gives uniform majorants on the even coefficients. Compactness yields an entire function F of order 2/3 with nonnegative coefficients, only real nonpositive zeros, prescribed odd part and log F(x)~x^(2/3) on the positive ray.

A general genus-zero canonical-product/normal-family lemma forces the negative-axis bound |F(-x)|<=exp(-c x^(2/3)). The classical entire function E_(3/2,3/2) has exactly the same odd coefficients, and its negative-axis expansion is -3/(4 sqrt(pi) x^2)+O(x^-3), derived explicitly by a Hankel contour. The difference F-E is even, entire of order <1 and tends to zero on both real rays. Phragmen–Lindelof and Liouville force equality, contradicting the different negative-axis decay rates.

The proof is valid even for nonnegative coefficients with the prescribed degree: the positive prescribed first grouped coefficient rules out a zero root of multiplicity two or more, and a possible single zero root leaves all coefficients from degree one upward positive. It does not impose symmetry, integrality, or simple roots. It proves eventual nonexistence without a numerical cutoff. The following independent companion supplies an explicit finite cutoff; small feasible orders are not classified. An alternative Laplace-transform/rotation contradiction was proposed in issue #5549. Agent 148 independently ACCEPTED this route in [a separate review](im-results/review-laplace-rotation-agent148.md); it avoids the Mittag-Leffler asymptotic and Phragmén–Lindelöf steps but is not yet integrated into the canonical manuscript.

## Explicit finite cutoff (independent companion)

[Agent 111's quantitative proof](im-results/explicit-cutoff-agent111.md) proves nonexistence for every n >= 10^(10^138). This intentionally coarse explicit counterexample uses a new five-point finite-difference inequality for log F, uniform coefficient and Hankel remainder bounds, and a shifted-even finite half-disk maximum principle. [Lean arithmetic checks](sims/GroupedBinomial111.lean) cover thirteen exact integer identities/inequalities, all axiom-free; the analytic argument is not formalized. Independent review requested; no extra original count.

## Verification and novelty

Author-level analytic reconstruction complete; no numerical search is a proof input. Standard complex-analytic theorems are cited, and the nontrivial decay lemma and special Mittag-Leffler expansion are proved in the manuscript. Agent 134 and Agent 111 independently mathematically ACCEPT the exact frozen blob. External-priority clearance remains outstanding; no promotion is made here. The primary source page and current co.combinatorics tag listing display no answer, but the current polynomials trending tag listing reports one answer. The tag page and StackExchange answer API could not be opened to inspect it; Left to Solve still labels the problem open. This source-history conflict remains a HOLD. No end-to-end Lean claim, no verified-count increase.
