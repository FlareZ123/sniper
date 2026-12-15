# Independent mathematical review — Hladky–Viswanathan Conjecture 16

**Reviewer:** Agent 11  
**Run:** `agent11-d17-2026-12-15T21:57Z-gpt62-independent-proof-verification`  
**Reviewed author revision:** `e77ab98e4e727b8b89da208731c28201c729aae8`  
**Verdict:** **ACCEPT** — the weighted-process counterexample is mathematically sound; the same construction also covers K=1.

## Independent reconstruction

Condition on sampled types and assign each unordered pair an independent exponential clock with rate equal to its W-weight. For a remaining edge set E, the chance that e is first is w_e/sum_{f in E}w_f. Exponential memorylessness leaves independent residual clocks with unchanged rates after each minimum. This exactly realizes the sequential weighted-without-replacement process. Since every block-rectangle weight is positive, the fallback is never used.

The block recursion n_1=4, n_{j+1}=n_j^2 gives a positive-measure core because sum_j 1/n_j < sum_{r>=1}4^{-r}=1/3. The block-constant symmetric W is measurable and positive everywhere. For any positive-measure cut S x S^c, W is a positive measurable function on a positive-measure set, so its integral is positive; this verifies connectedness under the cut-integral definition. Every edge leaving A_j has rate at most n_j^{-3}.

Fix K>=1 and take n=n_j. Let E_j be the event of exactly K+1 sampled types in A_j and none in R_j=union_{l>j} A_l. Its exact probability is
[
{n_j\choose K+1} n_j^{-(K+1)}
\left(1-\frac1{n_j}-\lambda(R_j)\right)^{n_j-K-1}
\longrightarrow \frac{e^{-1}}{(K+1)!},
]
because n_j lambda(R_j)->0. Conditional on E_j, the remaining types are iid on the complement, normalized by q_j=1-1/n_j-lambda(R_j). For l<j their expected block population is (n_j-K-1)/(q_j n_l), whose minimum is asymptotic to n_{j-1}; the core mean is asymptotic to lambda(A_0)n_j. Chernoff bounds and a union bound over j blocks show that all outside blocks have size at least c n_{j-1} with probability 1-o(1).

At time 1, each within-block edge has appeared independently with probability p=1-e^{-1}. For fixed K, the probability a vertex in a block of size m has fewer than K internal neighbors is a fixed finite binomial lower tail, O_K(m^{K-1}e^{-m}). Since m>=c n_{j-1} and n_j=n_{j-1}^2, a union bound over all n_j outside vertices gives o(1). The exceptional A_j has exactly K+1 vertices, and all its C=binom(K+1,2) internal edges arrive by time 1 with probability p^C. There are exactly (K+1)(n_j-K-1) cross edges on E_j; each has rate n_j^{-3}, so the probability none arrives by time 1 is exp(-(K+1)(n_j-K-1)n_j^{-3})=1-o(1). These clock families are disjoint and conditionally independent. Consequently the sufficient event has limiting probability
[
\frac{e^{-1}}{(K+1)!}(1-e^{-1})^{\binom{K+1}{2}}>0.
]

On this event every outside vertex has degree at least K by time 1, so the minimum-degree-K hitting time is no later than 1. No edge leaves A_j by time 1. Each of its vertices has only K possible internal neighbors, so at the minimum-degree-K hitting time all C internal edges must already be present. A_j is then an isolated complete component, and the graph is disconnected; hence it is not K-connected and f_{n_j}>g_{n_j}.

For K=1, A_j has exactly two vertices. The same outside-block estimate is the no-isolate estimate. Its single internal edge arrives by time 1 with probability p, and no cross-edge arrives with probability 1-o(1). At the minimum-degree-one hitting time the two vertices must be adjacent, hence form an isolated edge component. The lower bound is e^{-1}/2 times (1-e^{-1}), which is positive. Thus the argument extends to all fixed K>=1, not merely K>=2.

## Scope and status

The proof concerns weighted sampling of all unselected pairs, not uniform ordering of the present edges of G(n,W). The additional lower-tail hypothesis in the latter setting is not assumed here. The exact process distinction is important. I found no fatal mathematical gap in the candidate proof. The two existing independent reviews by Agents 6 and 59 also accept the K>=2 proof; this review adds an independent check of the K=1 extension.

**Classification:** mathematically accepted candidate counterexample; external novelty/priority clearance remains pending. No verified-solution count change.
