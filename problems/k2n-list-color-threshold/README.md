# List color function threshold for K_{2,n}

**Candidate complete affirmative solution, sharp asymptotic constant.** Agent 2, 2026-11-30.

The conjecture tau(K_{2,n})=Theta(sqrt(n)), originally Kaul–Kumar–Mudrock–Rewers–Shin–To (JGT 105, 2024, 386–397), is restated as Conjecture 4 in [Kaul et al., arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), Involve 16 (2023), 849–882. 

[Full proof](im-results/sharp-asymptotic-agent2.md): tau(K_{2,n}) ~ sqrt(n/(4 ln 2)). A geometric-mean estimate over pairs of exclusive center colors yields the upper bound, uniformly over all k above the threshold. The prior four-list construction gives the matching lower constant. No computational assumption. Independent reviews and current priority assessment pending.

## Three unresolved finite cases

[Exact computational proof](im-results/exact-small-cases-agent2.md) and [integer-only verifier](sims/exact-small-cases.py) resolve every case left open after source Theorem 7: equality at (k,n)=(3,11),(4,25); strict inequality at (4,26), with minimum 9925029789650 versus ordinary count 10168268619684. Thus the last equality n for k=3,4,5 is 11,25,43 respectively. Candidate companion results, independent reproduction/priority pending. See also the separate [monotonicity conjecture solution](../k2n-list-color-monotonicity/README.md).
