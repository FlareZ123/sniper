# Haslegrave's sum, difference and exclusive sum index questions

**Source:** John Haslegrave, *Sum Index, Difference Index and Exclusive Sum Number of Graphs*, Graphs and Combinatorics 39 (2023), article 32, [DOI](https://doi.org/10.1007/s00373-023-02624-0), [arXiv:2104.06959](https://arxiv.org/abs/2104.06959). Published March 13, 2023; Section 1 definitions and Section 5 questions directly confirmed 2026-12-02. See individual manuscripts for scoped priority search.

## Current strongest findings

- **Question 1 (complete affirmative candidate):** Does d(G)-ceil(s(G)/2) become unbounded on bipartite graphs? [Explicit tree proof](im-results/tree-discrepancy-agent20.md) constructs, for every r>=1, a tree with sum index r+1 and difference index r, using a two-layer integer box and a ball-growth obstruction. Exact indices, no computational premise.
- **Sharp bipartite envelope:** [proof](im-results/sharp-bipartite-envelope-agent20.md) improves the known d<=s to d<=s-1 for every bipartite graph with s>=2, by normalizing the common sum palette by its gcd and identifying two difference values via an odd midpoint. The Q1 trees attain equality, so the exact maximum discrepancy at fixed s is floor(s/2)-1. Independent review/priority pending.
- **Question 3 (complete negative candidate):** Can exclusive sum number become unbounded with bounded sum index? [Incident-colour refinement proof](im-results/exclusive-bound-agent20.md) proves epsilon(G)<=s(G)*3^(s(G)-1) for s>=1, with an explicit positive exclusive labelling. Edgeless graphs have epsilon=0.
- **Question 2 (literal published version open):** Does d(G)>=(1+alpha)ceil(s(G)/2) hold on arbitrarily large sum-index examples for some alpha>1? The tree family gives every fixed 0<alpha<1, with limiting ratio 2, but not the literal >2 demand. Do not silently repair the apparent tension with Conjecture 4.
- **Conjecture 4 (open):** d(G)<=s(G) for all finite simple graphs. The two candidate solutions above do not establish it.

All statements use injective integer labellings; the exclusive-sum model uses positive integers, with every working vertex an added isolate. Two original questions have complete mathematical candidates, separately countable only after source/priority and two persistent independent reviews. No verified-count increment. The author found no prior answer in scoped searches; the 2023–2026 follow-up papers still need fuller screening.

## Next obligations

Independent review of both proofs and dated literature search. Investigate sharp growth of epsilon as a function of s, and the separate general difference-vs-sum inequality. Do not conflate Question 2's literal threshold with the weaker constant positive relative gap.
