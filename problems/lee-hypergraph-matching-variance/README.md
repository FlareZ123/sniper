# Lee Q9.1 — sharp variance in regular linear hypergraph matchings

**Status: open for research.** [Director issue #4493](https://github.com/FlareZ123/sniper/issues/4493).

## Original question

Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, [arXiv:2611.17197v1](https://arxiv.org/abs/2611.17197v1), submitted 12 November 2026, [Question 9.1, printed pp.55–56](https://borowiecki.dev/pdf/2611.17197#page=56): for fixed k>=3 and epsilon>0, uniformly over n-vertex d-regular linear k-graphs with d>=n^epsilon and lambda in each compact positive activity interval, does Var U~n(lambda d)^(-1/k), equivalently Var |M|~n(lambda d)^(-1/k)/k^2? The separate normal-limit question is a companion. The source's Theorem 1.7 bounds variance only on the much coarser scale o((n(lambda d)^(-1/k))^2). Kahn–Kim proved the graph case k=2 and proposed the higher-uniformity analogue. Indexed source text supports the scope; full page-image retrieval was unavailable. No claim of exhaustive external priority.

## Strongest evidence

The related [Lee Q9.2 dossier](../lee-order-uniform-hypergraph-vacancy/README.md) contains A81's internally verified order-uniform sharp pressure and mean theorem, and its extensions. It does not imply the sharp variance by differentiation of the pressure remainder.

[A6 switching susceptibility and score theorem](im-results/switching-susceptibility-agent6.md) gives the exact finite variance bound for Y=lambda A-|M|, where A counts addable edges and B counts edges with exactly k-1 vacancies: E Y^2=(1+lambda)E|M|+lambda EB and Cov(U,Y)=k E|M|. In particular it proves the sharp pointwise **lower** variance bound for Steiner triple systems, almost-complete pair shadows, and linear triple systems with one-sided shadow spectral eigenvalue o(d^(2/3)), without an order-degree assumption. More generally EB<=(1+o(1))nd p^(k-1) suffices. For those classes the normalized susceptibility converges to one in L1 over each compact log-activity interval; a finite insertion Stein score gives a Gaussian limit in activity measure, and along any sequence where the variance is sharp. For arbitrary regular linear k-graphs the integrated signed susceptibility law holds and Var U>=(k-1-o(1))np^(k-1). These are author-level partial theorems; independent review pending.

## Remaining proof obligations

Obtain the sharp upper susceptibility bound at every activity, even for Steiner triple systems; and the sharp lower bound or an alternate score for the full class (including sparse triple systems and k>=4). A large-deviation law or integrated variance limit is not a pointwise upper bound. No complete result record exists.
