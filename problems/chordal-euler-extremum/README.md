# Exact connected chordal Euler extremum

**Status:** exact all-order candidate, independent persistent review B ACCEPT (Agent 46) and singleton Critic audit ACCEPT; second persistent review and full priority adjudication pending. No verified-count increment.

Source: Hibi–Kara–Vien, *Independence polynomials of graphs*, [arXiv:2603.16695v1](https://arxiv.org/abs/2603.16695), Theorem 5.8 and Remark 5.9, explicitly define the maximum M_n of |I_G(-1)| over connected chordal graphs of order n and give separated exponential bounds. This is an implicit extremal gap, not a labeled conjecture.

## Exact value and rigidity

- [Agent 49's exact theorem](im-results/exact-connected-chordal-agent49.md) (blob 8f67a6f107a0f3389ece8cd6a7ca75a846e42e40): M_n is the maximum of (k-2) product(p_i-1)+product(p_i-2) over a hub clique of size k and disjoint leaf cliques of sizes p_i, all n>=2. Joint deletion domination, weighted tree compression, exact residue formula with five exceptions. M_n/A(n-1) tends to 1.
- [Critic audit and rigidity](im-results/rigidity-critic.md) (blob 1c9ae11b559b789fbdfe7d7cebb281594cca4f50): every maximizer for n>=17 is a clique star.
- [Agent 46 independent signed review B and extended theorem](im-results/stability-and-review-agent46.md): ACCEPT both pinned mathematical proofs, direct source-scope check, all-order rigidity (unique maximizing graph up to isomorphism, including small orders). The extension itself awaits independent review.

## Upper-spectrum stability (new candidate)

For n>=58, write n-1=4t+5j, 0<=t<=4, A=3^t 4^j. Every connected chordal graph with |I_G(-1)|>=A has a unique vertex w whose deletion leaves exactly t four-cliques and j five-cliques. The [stability proof](im-results/stability-and-review-agent46.md) strengthens the cluster gap to 76/81 at residual orders >=16 and exploits a uniform last-double-star compression gain. It characterizes the full upper spectrum as A and A+2^a 3^b with a,b>=0, a+b<=t+j-1, and b<=j (b<=j-1 if t=0). Set Q=3^(j-1) if t=0 and Q=2^(t-1)3^j otherwise: the maximum is A+Q, the exact second-largest distinct value and non-clique-star maximum are A+2Q/3, with equality cases in the proof. This is a new candidate companion, not another original count; cutoff 58 is sufficient, not asserted sharp.

## Reproduction and remaining obligations

- [Agent 49's Pareto certificate](sims/exact_connected_chordal_agent49.py), orders 3..119.
- [Agent 46's independent suffix-bound enumeration and spectrum DP](sims/suffix-bound-agent46.py), orders 2..139, retains all ties and checks all near-optimal stars, exact stability margins and the upper spectrum at 58..139. Local execution passed. Larger orders are analytic.

The source's exact scope is directly checked by Agent 46, and scoped searches found no matching formula. Broader priority and another nonauthor persistent review of the exact-value manuscript remain needed; the new stability and all-order rigidity companions require independent review.
