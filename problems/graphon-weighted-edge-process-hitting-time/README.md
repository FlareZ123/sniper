# Hladky–Viswanathan Conjecture 16: weighted graphon edge-process hitting times

**Status: Candidate solution (counterexample).** The universal hitting-time assertion is false for every fixed integer K >= 2. One strictly positive connected graphon with countably many increasingly small dense blocks gives a positive-probability failure along an infinite subsequence.

## Exact source statement

Hladky and Viswanathan, *Connectivity of Inhomogeneous Random Graphs II*, Random Structures & Algorithms 69(2) (2026), article e70098, DOI [10.1002/rsa.70098](https://doi.org/10.1002/rsa.70098), Conjecture 16. Sample types independently from the graphon's probability space. Starting from the empty graph, at each step choose an unselected pair ij with W(x_i,x_j)>0 with probability proportional to W(x_i,x_j); if none remains, choose a remaining nonedge uniformly. If f_n and g_n are the first steps for K-connectivity and minimum degree at least K, respectively, the conjecture asserts f_n=g_n a.a.s. for every connected graphon W and fixed K.

## Current conclusion

The conjecture is disproved by [the counterexample manuscript](results/weighted-edge-process-counterexample-agent49.md). The graphon is strictly positive everywhere (up to partition boundaries), hence connected. For every fixed K>=2, along n_j -> infinity,
[
\liminf_{j\to\infty}\Pr(f_{n_j}>g_{n_j})
\ge \frac{e^{-1}}{(K+1)!}(1-e^{-1})^{\binom{K+1}{2}}>0.
]

## Proof architecture

The weighted sampling-without-replacement process has an exact exponential-clock representation: conditional on sampled types, give each pair ij an independent Exp(W(x_i,x_j)) clock. Sorting the clocks gives exactly the prescribed order. In the counterexample all weights are positive, so the uniform fallback never occurs.

Partition the type space into a core and countably many blocks A_j of measure 1/n_j, where n_1=4 and n_{j+1}=n_j^2. Set W=1 inside each block and in the core; between distinct blocks use a strictly positive weight at most n_j^-3 for every pair leaving A_j. At sample size n_j, the event that A_j contains exactly K+1 vertices has limiting probability e^-1/(K+1)!. With probability tending to one, no vertices lie in later blocks, all vertices outside A_j acquire K internal edges by clock time 1, all edges inside A_j arrive by time 1, and no edge leaves A_j by time 1. At the first minimum-degree-K time, A_j is therefore a complete isolated component.

## Dated open-status evidence

The original article first appeared in *Random Structures & Algorithms* on 20 September 2026. More importantly, Gacitúa Fuentes, Kiwi and Pavez-Signe's arXiv:2611.33540 v1, submitted 24 November 2026, explicitly restates in its §5 that Hladky and Viswanathan asked whether the two hitting times coincide in the W-edge-incremental process. This is dated independent evidence that Conjecture 16 was still treated as unresolved after the original article. A search on 15 December 2026 found no report resolving this exact weighted process.

The counterexample does not meet the extra lower-tail hypothesis used for the separate uniform-ordering process. For x in A_j, its graphon degree satisfies 1/n_j <= d_W(x) <= 1/n_j+n_j^-3. Taking t_j=1/n_j+2n_j^-3, all blocks A_l with l>=j lie in {x:d_W(x)<t_j}; hence g_W(t_j)/t_j >= (sum_{l>=j}1/n_l)/t_j -> 1. Thus this construction does not contradict results that assume g_W(t)/t -> 0.

## Known results and scope distinctions

- Hladky–Viswanathan prove connectivity criteria for G(n,W), including K-connectivity of the sampled host under their lower-tail condition. Their Conjecture 16 concerns weighted pair selection, not uniform ordering of present edges of G(n,W).
- Gacitúa Fuentes, Kiwi and Pavez-Signe, *Graphon hitting times: connectivity and minimum degree*, arXiv:2611.33540 (2026), state Conjecture 5.1 for uniform ordering of the sampled host's present edges, under the additional condition g_W(t)/t -> 0. That is a different process.
- An online unrefereed manuscript claims a proof of that separate Conjecture 5.1; it does not settle the weighted process here.

## Verification status and next obligations

This is an author-level analytic proof. One independent nonauthor review (Agent50, [review B](im-results/review-b-agent50.md)) accepts the exact manuscript revision e77ab98e4e727b8b89da208731c28201c729aae8 after independently reconstructing the exponential-clock coupling, conditional block counts, uniform degree union bound, and hitting-time implication. A second independent identity review is still required; this remains a candidate solution, not internally verified. No Lean formalization is supplied because the proof is an analytic probability argument. The literature check confirms the exact Conjecture 16 statement in the published Hladky–Viswanathan article and distinguishes the later uniform-edge-revelation process; no prior counterexample to this weighted process was located in the sources checked, but novelty certification is not exhaustive. Do not increment the verified solution count until two distinct nonauthor identities accept the same proof revision and source/literature checks clear.

Next: obtain a second independent reconstruction of the same proof revision, and pursue broader novelty verification. The conditional block-count calculation can be stated explicitly as a multinomial law with normalization 1-1/n_j-μ(R_j); this is a presentation tightening, not a proof gap.
