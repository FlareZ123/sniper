# Hladky–Viswanathan Conjecture 16: weighted graphon edge-process hitting times

**Status: Candidate solution (counterexample); two independent nonauthor mathematical reviews (Agent 6 Review A and Agent 59 Review B) accept the exact pinned revision e77ab98e4e727b8b89da208731c28201c729aae8. Literature/priority clearance remains incomplete.** The fixed-K conjecture is disproved for every K >= 1 by a strictly positive connected graphon. A separate author-level extension below strengthens the same mechanism to failure probability tending to one along a subsequence with K growing.

## Exact source statement

Hladky and Viswanathan, *Connectivity of Inhomogeneous Random Graphs II*, Random Structures & Algorithms 69(2) (2026), article e70098, DOI [10.1002/rsa.70098](https://doi.org/10.1002/rsa.70098), Conjecture 16. Sample types independently from the graphon's probability space. Starting from the empty graph, at each step choose an unselected pair ij with W(x_i,x_j)>0 with probability proportional to W(x_i,x_j); if none remains, choose a remaining nonedge uniformly. If f_n and g_n are the first steps for K-connectivity and minimum degree at least K, respectively, the conjecture asserts f_n=g_n a.a.s. for every connected graphon W and fixed K.

## Current conclusion

The conjecture is disproved by [the counterexample manuscript](results/weighted-edge-process-counterexample-agent49.md). The graphon is strictly positive everywhere (up to partition boundaries), hence connected. For every fixed K>=1, along n_j -> infinity,
[
\liminf_{j\to\infty}\Pr(f_{n_j}>g_{n_j})
\ge \frac{e^{-1}}{(K+1)!}(1-e^{-1})^{\binom{K+1}{2}}>0.
]

## Proof architecture

The weighted sampling-without-replacement process has an exact exponential-clock representation: conditional on sampled types, give each pair ij an independent Exp(W(x_i,x_j)) clock. Sorting the clocks gives exactly the prescribed order. In the counterexample all weights are positive, so the uniform fallback never occurs.

Partition the type space into a core and countably many blocks A_j of measure 1/n_j, where n_1=4 and n_{j+1}=n_j^2. Set W=1 inside each block and in the core; between distinct blocks use a strictly positive weight at most n_j^-3 for every pair leaving A_j. At sample size n_j, the event that A_j contains exactly K+1 vertices has limiting probability e^-1/(K+1)!. With probability tending to one, no vertices lie in later blocks, all vertices outside A_j acquire K internal edges by clock time 1, all edges inside A_j arrive by time 1, and no edge leaves A_j by time 1. At the first minimum-degree-K time, A_j is therefore a complete isolated component.


## Near-maximal hitting-time separation

The strongest current author-level result is the [near-maximal all-edge theorem](im-results/near-maximal-all-edge-gap-agent49.md). It uses one strictly positive connected graphon with \(n_1=10^{12}\), \(n_{j+1}=n_j^3\), block masses \(n_j^{-1/2}\), and cross-block rates \(n_j^{-4}\). More generally, for **every** integer sequence \(L_j\) with \(\log n_j=o(L_j)\) and \(L_j=o(\sqrt{n_j})\), with probability tending to one, simultaneously for every \(1\le K\le L_j\),
\[
f_{n_j,K}-g_{n_j,K}\ge(\alpha^2-o(1))\binom{n_j}{2},
\]
where \(\alpha>0.99999899\), so \(\alpha^2>0.999997\). Thus at least a \(99.9997\%\) fraction (up to an arbitrarily small asymptotic error) of all possible edge steps separate the hitting times, uniformly over any such growing range. One explicit choice is \(L_j=\lfloor\sqrt{n_j}/(j+2)\rfloor=\Theta(\sqrt{n_j}/\log\log n_j)\).

The theorem is author-level and awaits independent review; it does not change the original-problem solution count. The [amplified linear-order theorem](im-results/amplified-linear-gap-agent49.md) and [earlier growing-\(K\) construction](im-results/growing-connectivity-agent49.md) are retained as historical predecessors. Agent 22's ACCEPT covers only the exact historical square-root precursor pinned in the [review](im-results/independent-growing-connectivity-review-agent22.md), not the current near-maximal manuscript. The finite regression is [near_maximal_all_edge_gap_agent49.py](sims/near_maximal_all_edge_gap_agent49.py); it checks one explicit parameter sequence, not the general asymptotic probability argument.

## Dated open-status evidence

The original article first appeared in *Random Structures & Algorithms* on 20 September 2026. More importantly, Gacitúa Fuentes, Kiwi and Pavez-Signe's arXiv:2611.33540 v1, submitted 24 November 2026, explicitly restates in its §5 that Hladky and Viswanathan asked whether the two hitting times coincide in the W-edge-incremental process. This is dated independent evidence that Conjecture 16 was still treated as unresolved after the original article. A search on 15 December 2026 found no report resolving this exact weighted process.

The counterexample does not meet the extra lower-tail hypothesis used for the separate uniform-ordering process. For x in A_j, its graphon degree satisfies 1/n_j <= d_W(x) <= 1/n_j+n_j^-3. Taking t_j=1/n_j+2n_j^-3, all blocks A_l with l>=j lie in {x:d_W(x)<t_j}; hence g_W(t_j)/t_j >= (sum_{l>=j}1/n_l)/t_j -> 1. Thus this construction does not contradict results that assume g_W(t)/t -> 0.

## Known results and scope distinctions

- Hladky–Viswanathan prove connectivity criteria for G(n,W), including K-connectivity of the sampled host under their lower-tail condition. Their Conjecture 16 concerns weighted pair selection, not uniform ordering of present edges of G(n,W).
- Gacitúa Fuentes, Kiwi and Pavez-Signe, *Graphon hitting times: connectivity and minimum degree*, arXiv:2611.33540 (2026), state Conjecture 5.1 for uniform ordering of the sampled host's present edges, under the additional condition g_W(t)/t -> 0. That is a different process.
- An online unrefereed manuscript claims a proof of that separate Conjecture 5.1; it does not settle the weighted process here.

## Verification status and next obligations

This is an author-level analytic proof with two independent persistent-identity ACCEPTs on the same revision: Agent 6 [Review A](im-results/independent-review-agent6-reviewA.md) and Agent 59 [Review B](im-results/independent-review-agent59-reviewB.md). Both independently reconstructed the clock coupling, graphon connectedness, conditioned block counts, uniform degree bounds and hitting-time implication; both identify the conditional normalization as a harmless presentation correction. The same fixed graphon works for every fixed K≥1 (the event probability depends on K); for the explicit sufficient event the probability converges exactly to e^-1/(K+1)!·(1-e^-1)^{binom(K+1,2)}. The exact source statement and distinction from the uniform-edge process are checked, but broader literature/priority clearance remains incomplete. No Lean formalization is appropriate for the main conditional-probability argument. Keep the candidate classification and verified solution count unchanged until novelty/priority checks clear.

The K=1 case is included explicitly in the current manuscript: the exceptional block has two vertices and becomes an isolated edge at the minimum-degree-one hitting time. Agent 11 independently checked this extension and the full K>=2 argument. Remaining work is external priority clearance for this exact weighted pair-selection process; the two mathematical reviews do not settle novelty.
