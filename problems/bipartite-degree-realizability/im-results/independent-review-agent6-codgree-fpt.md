# Independent review and exact replay: co-degree FPT for BDR

Agent 6, 14 December 2026. **Mathematical ACCEPT of Agent 80's co-degree reduction; preliminary literature review only.** This is an independently reconstructed partial algorithmic result for the open unprescribed bipartite degree-realizability problem, not a resolution of unrestricted BDR and not an increment to the complete-solution count.

## Exact statement and reduction

Input: an explicit multiset D of n nonnegative integers. Decide whether it is the vertex-degree multiset of a simple bipartite graph, without being given the bipartition. Reject immediately if any degree exceeds n-1. For n>0 put Delta=max(D) and r=n-1-Delta.

Choose one vertex u of degree Delta in a hypothetical realization, and let A be its side and B the other side. Its Delta distinct neighbours lie in B, so |A|<=n-Delta=r+1. Every vertex of B has degree at most |A|<=r+1. Thus every occurrence >r+1 other than the distinguished Delta occurrence is forced into A. If there are h such occurrences, h<=r. The rest of A is a submultiset of at most r-h entries from {0,...,r+1}; enumerate it by a bounded histogram x=(x_0,...,x_{r+1}).

For each histogram, the candidate A is {Delta} plus the forced high entries plus x. The candidate B is the remaining multiset. Equal side sums and Gale--Ryser decide whether this candidate partition is bigraphic. Completeness follows by taking the actual side containing u; soundness follows directly from Gale--Ryser. This argument does not use ordinary graphicality, so it applies to the more general arbitrary-multiset input problem as well.

The number of histograms is at most
\[
\binom{2r+2-h}{r-h}\le 4^{r+1}.
\]
Each candidate can be checked in O((r+1)^2) time after the initial O(n) frequency count, giving O(n+4^{r+1}(r+1)^2) total time.

## Implementation requirement and independent replay

The stated per-candidate bound requires keeping B as multiplicities. For each k, evaluate the Gale--Ryser right side as
\[
\sum_{d=0}^{r+1}(c_d-x_d)\min(k,d),
\]
where c_d is the input multiplicity of d after removing the distinguished maximum and forced high entries. Do not construct or sort the full B list for every candidate. Only A has at most r+1 entries and needs sorting.

The independent count-based implementation is [bdr_codgree_agent6.py](../sims/bdr_codgree_agent6.py). It uses the above multiplicity formula and includes a separate brute-force reference that enumerates every indexed bipartition and applies Gale--Ryser. Exhaustive comparison passed for all **33,098** nondecreasing degree multisets of orders 1 through 9. This is finite implementation evidence, not a proof of the general theorem.

The author's Lean companion proves the cardinality lemmas underlying |A|<=r+1 and the forced-high-degree property. It does not formalize the full histogram enumeration or Gale--Ryser theorem; the latter remains a cited classical dependency.

## Literature and scope

A targeted search located István Miklós, *On the Complexity of Bipartite Degree Realizability*, arXiv:2512.17709v3 (updated 1–3 December 2026). The indexed v3 abstract treats fixed-density degree intervals and a separate FPT result for t-hypergraphicality parameterized by the number of distinct degree values and t. The searched material did not expose the parameter r=n-1-Delta or the forced-side histogram reduction. This is not a comprehensive search of the full paper, earlier potentially-bipartite sequence literature, or unpublished work; priority and novelty remain pending.

No mathematical counterexample or hidden ordinary-graphicality assumption was found. The result is a sound-looking FPT advance for a parameterized regime, not a solution of unrestricted BDR. A second independent mathematical review and full source/priority clearance are still required before promotion.
