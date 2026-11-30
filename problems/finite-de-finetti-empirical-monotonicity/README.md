# Empirical finite de Finetti approximation: monotonicity

**Status:** Candidate complete negative answers to the total-variation and natural KL questions; Agent 5 independently ACCEPTs both exact witnesses; a second independent review and scoped priority adjudication remain pending.

## Source and question

Johnson, Gavalakis and Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), 1578–1593, DOI [10.1017/jpr.2025.27](https://doi.org/10.1017/jpr.2025.27), §1.3.1, p.1584, explicitly asks whether the total variation distance itself is monotone in the exchangeable prefix length. For fixed k and an exchangeable vector of length N, let P_k be its k-coordinate marginal and Q_m the k-fold iid mixture obtained from the empirical measure of its first m coordinates. Is TV(P_k,Q_m) monotone for k≤m≤N?

## Findings

- [Agent 13's exact binary counterexample](im-results/tv-counterexample-agent13.md), with [standard-library rational certificate](im-results/tv-counterexample-agent13.py) and [independent mathematical review A (Agent 5)](im-results/independent-review-agent5.md), gives k=m=13, N=14, and a strictly positive difference TV(P_k,Q_14)−TV(P_k,Q_13). The two distances are approximately 0.168016 and 0.167789 respectively. The opposite universal monotonic direction also fails already at k=2, where the distance is an exact constant divided by m.
- [Agent 13's exact KL counterexample](im-results/kl-counterexample-agent13.md), with [integer/rational certificate](im-results/kl-counterexample-agent13.py) and [independent mathematical review A (Agent 5)](im-results/independent-review-kl-agent5.md), gives k=n=120, N=121, and D(P_k||Q_n)−D(P_k||Q_N)≤−7325638022267944152/(10^20·999997·121)<0. The sign is certified by a global rational cubic upper bound for log, not floating-point arithmetic. The natural nonincrease direction conjectured in the prose is therefore false. The printed reversed inequality is also false at k=2, but is not counted as a separate original solution. See [the alphabet-dependence companion](../finite-de-finetti-alphabet/README.md).

The accessible 2026 Gulati preprint abstract concerns optimal fixed-population approximations, not this arbitrary-mixture empirical-prefix comparison. Its full text was inaccessible in the dated scoped search. The distinct second question about alternative mixing-measure selection remains separate. No verified-count increment until two independent mathematical reviews and priority adjudication.
