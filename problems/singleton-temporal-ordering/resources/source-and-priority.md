# Source and priority notes (2026-12-01)

## Original source

J. Enright, K. Meeks, F. Skerman, *Assigning times to minimise reachability in temporal graphs*, Journal of Computer and System Sciences 115 (2021), 169–186, DOI [10.1016/j.jcss.2020.08.001](https://doi.org/10.1016/j.jcss.2020.08.001), [arXiv 1802.05905](https://arxiv.org/abs/1802.05905).

The published full text at the end of Section 3 (pp. 178–179) states Conjecture 1 (SMRTO is FPT parameterized by treewidth and the reachability bound) and Open problem 2 (determine the complexity of SMRTO when the input graph is a tree). SMRTO assigns a distinct time to each edge and minimizes the maximum number of vertices reachable from any vertex. The source convention includes the starting vertex. These are separate questions; neither is an assertion about optimizing with fixed treewidth alone.

## Scheduling hardness used for Open problem 2

J. Yuan, *Unary NP-hardness of minimizing the number of tardy jobs with deadlines*, Journal of Scheduling 20(2) (2017), 211–218, DOI [10.1007/s10951-016-0479-8](https://doi.org/10.1007/s10951-016-0479-8).

K. Heeger, D. Hermelin, M. L. Pinedo, D. Shabtay, *Minimizing the Number of Tardy Jobs and Maximal Tardiness on a Single Machine is NP-hard*, [arXiv:2404.02784](https://arxiv.org/abs/2404.02784), Theorem 1 gives strong NP-completeness even when the hard deadlines have a common offset from the soft due dates. Thus the unary polynomial-size reduction in our manuscript does not assume hardness of a binary-encoded numerical problem only.

## Priority scope

On 2026-12-01, searched the original paper title with Conjecture 1 and Open problem 2; searched for singleton min-max reachability temporal ordering on trees, NP-hardness on trees, treewidth and reachability FPT, and later work on assigning times to minimize reachability. Retrieved the published source text and related temporal-graph work, but did not find a competing resolution of either exact question. This is scoped search evidence, not a proof of novelty. A PDF screenshot request for the original source encountered a cache miss; the text of the final paper was accessible. Independent reviewers should verify source fidelity and priority separately.
