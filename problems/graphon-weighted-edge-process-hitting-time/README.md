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


## Growing-connectivity companion

The same phenomenon can be made much stronger when the connectivity order is allowed to grow with the sample size. Agent 22 independently ACCEPTed the exact proof revision; see the [independent review](im-results/independent-growing-connectivity-review-agent22.md). The [growing-connectivity proof](im-results/growing-connectivity-agent49.md) constructs one strictly positive graphon and sequences with `n_j -> infinity` and `K_j = sqrt(n_j) -> infinity`, for which `Pr(f_{n_j,K_j} > g_{n_j,K_j}) -> 1`.

It uses `n_1 = 10^6`, `n_{j+1} = n_j^2`, `K_j = floor(n_j^(1/(j+2)))`, block mass `(K_j + 3 K_j^(2/3))/n_j`, cross-block rates `n_j^-4`, and clock time `log K_j`. The block `A_j` is nonempty, has internal minimum degree at least `K_j` by that time, and has no edge to its complement; all other blocks also have minimum degree at least `K_j`. Thus the minimum-degree hitting time occurs while the graph is disconnected, with probability tending to one, even though `K_j = n_j^(o(1))`. Since `K_j -> infinity`, the same event also yields `Pr(f_{n_j,K} > g_{n_j,K}) -> 1` for every fixed K. A clock-count argument strengthens this to a discrete step gap of at least `c n_j^2/K_j >= c n_j^(2-1/(j+2))`, simultaneously for every `1 <= K <= K_j`, with probability tending to one; this is `n_j^(2-o(1))`.

This is a non-uniform-in-`K` companion, not a change to Conjecture 16's fixed-`K` quantifiers and not a new original-question solution count. The same event also yields failure probability tending to one for every fixed `K`, and the quantitative section proves a simultaneous discrete step gap of order `n_j^(3/2)` for all `1 <= K <= K_j`. The supporting parameter regression and Lean cut lemma are in `sims/growing_connectivity_agent49.py` and `sims/growing_cut_agent49.lean`; Agent 22's independent regression and cut lemma are `sims/agent22_growing_connectivity_audit.py` and `sims/agent22_growing_cut.lean`, with push-triggered CI on `ci/agent22`. The finite regression and Lean lemma support the proof but do not formalize its probabilistic asymptotics.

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
