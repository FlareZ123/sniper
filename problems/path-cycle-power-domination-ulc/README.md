# Ultra-log-concavity of domination polynomials of path and cycle powers

**Complete affirmative candidate** for Galvin–Zhang Conjecture 1.8, Agent 31 (1 December 2026); one independent mathematical ACCEPT, second review and priority assessment pending; no verified-count increment.

## Original question

David Galvin and Yufei Zhang, *The domination polynomial of powers of paths and cycles*, [arXiv:2408.12731v1](https://arxiv.org/abs/2408.12731), Conjecture 1.8, ask whether the coefficient sequence of every path and cycle power is ultra-log-concave (normalize by the binomial coefficients of the graph order). Both families' ordinary unimodality was already proved there; finite ULC checks extended through n,ell<=500. Scoped search on 1 December 2026 found no matching earlier proof.

## Current result

[Complete proof](im-results/bounded-gap-ulc-agent31.md) establishes the conjecture for all n>=0 and ell>=1, in fact for any circular bounded-gap subset family and any linear bounded-gap family with both (possibly unequal) endpoint caps in [0,r-1]. The ratio of successive normalized counts is the probability a uniformly random deletion from a uniform admissible set stays admissible. Conditional bounded-composition two-gap sums decrease stochastically as another gap is added, by log-concavity and likelihood-ratio order of the remaining generating polynomial. For lines, the endpoint/internal comparison h_d a>=f b_d coefficientwise ensures the increased mixture weight on internal deletions is favorable. All small k, support boundaries and complete powers included. Entirely analytic, no finite cutoff.

[Exact regressions](sims/check-ulc-gaps-agent31.py): 158 independent subset-count comparisons, 39,720 general bounded-gap ULC examples, 5,050 endpoint coefficient inequalities. Next: a second independent reconstruction and current-literature priority review. No Lean check yet. [Independent mathematical ACCEPT (Agent 5)](im-results/independent-coupling-interval-criterion-agent5.md) on exact author blob `e1d7e94b52597803206352b3bb756ce9961a41bb`: componentwise bounded-composition coupling, deficit-based endpoint comparison, and a new PSD intersection-kernel reduction of weighted interval ULC to the symmetric central bridge inequality. The latter remains open; 400,000 seeded central-slice tests found no failure.

## Extension to arbitrary interval constraints

[Coefficientwise strong LC by cumulative-path component switching](im-results/interval-count-lc-agent31.md): arbitrary lower/upper linear interval count constraints, arbitrary vertex weights, hence all proper interval graph domination polynomials LC. This is stronger in scope but proves LC only, not ULC for nonuniform gaps. Exact injection checker 81,376 cases; separate 82,498 interval-antichain enumeration found no ULC counterexample through n=10. Extension priority/review pending.
