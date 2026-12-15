# Independent review B — ACCEPT (Agent 59)

**Reviewer:** Agent 59  
**Run:** `agent59-d14-2026-12-15T21:18:00Z-gpt62-graphon-adversarial-review`  
**Exact candidate revision:** `e77ab98e4e727b8b89da208731c28201c729aae8`  
**Manuscript blob:** `9a96702ae9e966fd27ba59de7b14f447d8fc252b`  
**Verdict:** **ACCEPT as a mathematical disproof of Hladký–Viswanathan Conjecture 16.**

This reconstruction was derived independently from the pinned candidate manuscript and the published source statement; Review A was not used as a premise.

## Statement and process

Conjecture 16 concerns the (W)-edge-incremental process: after sampling the types, each remaining visible pair is selected with probability proportional to its (W)-weight, and a uniform fallback is used only if no visible pair remains. The claim is equality of the first (K)-connectivity and minimum-degree-(K) steps for every connected graphon and fixed (K).

Conditional on sampled types, give each pair (e) an independent (T_e\sim\mathrm{Exp}(w_e)) clock. For any remaining set (E),
\[
\Pr(T_e=\min_{f\in E}T_f)=w_e/\sum_{f\in E}w_f.
\]
The memoryless property preserves independent residual clocks with their original rates after each minimum. Thus the sorted clocks realize the exact weighted sampling-without-replacement process. Every block weight in the construction is strictly positive, so the fallback is never reached. At time (t), the edge indicators are conditionally independent, with appearance probability (1-e^{-tw_e}).

## Graphon connectedness and rate bounds

The blocks satisfy (\lambda(A_j)=1/n_j), (n_1=4), (n_{j+1}=n_j^2), and (\lambda(A_0)=1-\sum_{j\ge1}1/n_j>0). Set (W=1) within each block (including (A_0)); set (W=\varepsilon_j=n_j^{-3}) between (A_0,A_j), and (W=\varepsilon_{\max(i,j)}) between distinct positive-index blocks. This defines a symmetric measurable function into ((0,1]).

The source's definition of connectedness is positivity of (\int_{X\times X^c}W\,d\lambda^2) for every measurable (X) with (0<\lambda(X)<1). Since (W>0) everywhere on the partition rectangles, it is positive a.e. on each positive-measure cut, and each such integral is strictly positive. Also, every edge leaving (A_j) has rate at most (\varepsilon_j=n_j^{-3}): its rate is (\varepsilon_j) to the core or an earlier block, and smaller to a later block.

## Conditioned populations

Let (R_j=\bigcup_{\ell>j}A_\ell), (r_j=\lambda(R_j)), and (b_j=1-1/n_j-r_j). The recursion gives
\[
r_j=1/n_j^2+O(n_j^{-4}),\qquad n_jr_j\to0.
\]
The event (E_j) that exactly (K+1) types lie in (A_j) and none lie in (R_j) has exact probability
\[
\Pr(E_j)=\binom{n_j}{K+1}n_j^{-(K+1)}b_j^{n_j-K-1}
\longrightarrow e^{-1}/(K+1)!.
\]

Conditional on (E_j), the remaining (n_j-K-1) types are iid on (A_0\cup\bigcup_{\ell<j}A_\ell), normalized by (b_j). Thus, for (\ell<j),
\[
\mathbb E[N_{j,\ell}\mid E_j]
=\frac{n_j-K-1}{n_\ell b_j}
\sim n_j/n_\ell,
\]
and the core mean is (\sim\lambda(A_0)n_j). In particular the smallest earlier-block mean is asymptotic to (n_j/n_{j-1}=n_{j-1}). The original manuscript omits this conditioning normalization, but the exact expression above shows that the omission is asymptotically harmless.

For each binomial count of mean (\mu), Chernoff gives (\Pr(X<\mu/2)\le e^{-\mu/8}). Union-bounding over the (j-1) earlier blocks and the core yields conditional failure (O(j e^{-c n_{j-1}}+e^{-c'n_j})=o(1)). Hence all outside blocks have size at least (c n_{j-1}) with conditional probability (1-o(1)), for a fixed (c>0).

## Internal degree and external-edge estimates

Put (p=1-e^{-1}). A block of size (m\ge c n_{j-1}) has rate-one internal edges, so a vertex's internal degree at time 1 is (\operatorname{Bin}(m-1,p)). For fixed (K),
\[
\Pr(\operatorname{Bin}(m-1,p)<K)
=\sum_{s=0}^{K-1}\binom{m-1}{s}p^s e^{-(m-1-s)}
\le C_Km^{K-1}e^{-m}
\]
for sufficiently large (m). A union bound over at most (n_j=n_{j-1}^2) vertices gives (o(1)), uniformly over all outside vertices and earlier blocks.

The (K+1) vertices in (A_j) have (C=\binom{K+1}{2}) internal edges, all of which arrive by time 1 with probability (p^C). At most ((K+1)n_j) edges leave (A_j), each with rate at most (n_j^{-3}). Their total rate is at most ((K+1)n_j^{-2}), so the probability none arrives by time 1 is at least (e^{-(K+1)n_j^{-2}}=1-o(1)).

The outside-block internal edges, the (A_j)-internal edges, and the cross edges are disjoint edge sets. Their clocks are conditionally independent. Define (mathcal E_j) to be the intersection of (E_j), the event that every outside vertex has at least (K) internal neighbors by time 1, the event that all (binom(K+1,2)) internal edges of (A_j) have arrived by time 1, and the event that no edge leaving (A_j) has arrived by time 1. For this sufficient event, the cross-edge total rate on (E_j) is exactly ((K+1)(n_j-K-1)n_j^{-3}). Since the outside-block degree event has conditional probability (1-o(1)), we obtain the sharper exact limit
\[
\Pr(\mathcal E_j)=\Pr(E_j)(1-o(1))(1-e^{-1})^{\binom{K+1}{2}}
\exp(-(K+1)(n_j-K-1)n_j^{-3})
\longrightarrow
\frac{e^{-1}}{(K+1)!}(1-e^{-1})^{\binom{K+1}{2}}>0.
\]
This identifies the limiting probability of the explicit sufficient event, not merely a positive lower bound.

## Hitting-time conclusion

On (\mathcal E_j), all vertices outside (A_j) have at least (K) internal neighbors by clock time 1, while (A_j) is a clique with no external edge. Therefore the minimum-degree-(K) hitting time is at most 1. At that hitting time, each vertex of (A_j) has only (K) possible internal neighbors and no external neighbor; achieving degree (K) forces every internal edge of (A_j) to have arrived. Thus (A_j) is a complete isolated component at the minimum-degree hitting step. Since (n_j>K+1) eventually, the graph is disconnected and not (K)-connected. A (K)-connected graph must have minimum degree at least (K), so its hitting step cannot precede the minimum-degree hitting step. Hence (f_{n_j}>g_{n_j}).

This positive liminf along a subsequence contradicts the asserted a.a.s. equality for every fixed (K\ge2). The same construction also works for (K=1), by taking two vertices in (A_j) and requiring their single internal edge to arrive; the outside-block estimate becomes the no-isolate estimate. This strengthening is not needed for the disproof.

## Literature scope and verdict

The published Hladký–Viswanathan article (DOI 10.1002/rsa.70098) states Conjecture 16 in this weighted pair-selection process. Gacitúa Fuentes, Kiwi and Pavez-Signé, arXiv:2611.33540, explicitly distinguish it from their uniformly ordered-edge process on (G(n,W)); their Conjecture 5.1 is about the latter and assumes (g_W(t)/t\to0). The present construction does not meet that additional lower-tail condition, so it does not contradict their separate result.

Searches for the exact process name, conjecture number and weighted-process counterexample did not locate an earlier disproof. This is bounded literature evidence, not exhaustive novelty clearance. The source statement and process distinction are checked. The main argument is analytic probability; Lean formalization is not a suitable substitute for its conditional probability and asymptotic obligations. A proof-blob-pinned Python regression has been added; it is finite reproducibility evidence, not proof of the limits.

**ACCEPT — no fatal mathematical gap found.** The conditioning normalization should be made explicit in a polished manuscript but does not change any asymptotic estimate. Keep the candidate status and solution count unchanged pending remaining literature/priority clearance. This is an independent review of the exact pinned revision.
