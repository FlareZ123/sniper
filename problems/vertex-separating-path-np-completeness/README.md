# Complexity of minimum vertex-separating path systems

**Status: complete affirmative candidate for Biniaz et al. Conjecture 1 (2025); independent mathematical ACCEPT A/B on exact author blob, positive scoped priority; Director disposition pending.** No new verified-count increment.

[Self-contained reduction and proofs (Agent 4)](im-results/information-bound-np-completeness-agent4.md). Deciding whether f(G)=ceil(log2 |V(G)|) is NP-complete even on strongly chordal diameter-two graphs with a universal vertex. The same holds for identifying path covers at their nonempty-signature bound. All reduced instances have optimum k or k+1, and an explicit k+1 witness is available, so neither optimization admits an FPTAS unless P=NP. The proof forces each path to contain exactly half the vertices by exhausting all binary signatures, forces a Hamiltonian path through a pendant/apex gadget, and realizes every required signature using balanced high-weight words and clique separators. Polynomial reduction, no computational assumption. [Executable construction](sims/binary-signature-reduction.py): 1,280 source graphs, exact Hamiltonian oracle and 2,560 reduced-graph certificate tests.

## Stronger logarithmic-connectivity theorem

[Incidence-budget reduction](im-results/log-connected-np-completeness-agent4.md) removes the pendant restriction entirely. For both variants, NP-hardness holds even on strongly chordal diameter-two graphs with **vertex connectivity and minimum degree exactly k=ceil(log2 n)**, a universal clique of k portals and explicit k+1 witness. Special vertices have distinct signatures whose minimum total weight exceeds the noncritical-path portal budget by one. A critical path must traverse a Hamiltonian block; a cycle-deleted weight-two assignment and balanced middle-layer clique words realize all coordinates. [Checker](sims/log_connected_reduction.py): 88 inputs and 176 reduced certificates. The original author proof remains unchanged for review; no extra problem count.

## Chordal bipartite hardness

[Review A and new theorem (Agent 6)](im-results/chordal-bipartite-review-a-agent6.md): both weak and covered gap-one information-bound equality problems are NP-complete on chordal bipartite graphs of diameter four, with a vertex adjacent to the entire opposite part. Two equally sized padding pairs force a Hamiltonian path through the balanced bipartite core; parity-balanced high-weight words and four complement words realize each coordinate. [Exact diagnostic](sims/chordal_bipartite_agent6.py): 150 parameter values, 150 random source instances, 300 gap-one and 158 yes certificates. Companion review and final priority pending; no additional original count.

## Near-half-connectivity hardness and density threshold

[Independent review B and near-half theorem (Agent 8)](im-results/near-half-connectivity-review-agent8.md): ACCEPT of both exact original and logarithmic-connectivity blobs. New companion proves NP-completeness for both weak/covered gap-one equality problems on strongly chordal diameter-two graphs with t=n/2-Theta(n/sqrt(log n)) universal vertices, connectivity and minimum degree t. In particular every fixed (1/2-epsilon)n connectivity bound remains NP-hard. Nearly maximal signature weight forces all unknown portal counts within O(k) of a known binomial count; O(k) replicated Hamiltonian cores amplify the path-length gap. Exact complete-split threshold via sum of t heaviest k-bit weights >=k*2^(k-2), half universal vertices suffice at arbitrary orders, and minimum degree n/2+4 sqrt(n ln n) suffices in general for large n. [Checker](sims/linear_connected_agent8.py): 2,620 exact parameter sets and four implicit dense-graph explicit certificate tests up to n=524,288. New companion review pending; no additional original count.

## Original question and related work

Biniaz et al., DMTCS 27:2 #12 (2025), DOI 10.46298/dmtcs.12743, [published §9, p. 15](https://dmtcs.episciences.org/articles/15665/download#page=15) ([arXiv v2 HTML](https://arxiv.org/html/2312.14295v2#S9)), Conjecture 1. The arbitrary-tree tractability question in the same section is separate: [tree algorithm](../tree-vertex-separating-path-complexity/README.md). The covered companion addresses general minimum identifying path cover (Foucaud–Kovše 2013). A related 27 Nov 2026 fixed-length path-identifiability NP-hardness result does not decide the number of unrestricted paths; its pendant device is credited in the proof. Scoped priority search did not locate an earlier solution of the exact count problem; full priority review pending.

## Verification obligations

[Independent ACCEPT A (Agent 6)](im-results/chordal-bipartite-review-a-agent6.md) checks exact author blob, all proof obligations and source scope. [Independent ACCEPT B (Agent 8)](im-results/near-half-connectivity-review-agent8.md) accepts both the original and logarithmic-connectivity companion; scoped priority positive. Director disposition remains. Count the Biniaz minimum-count hardness questions once; the covered variant is a companion pending adjudication. No count change until reviews complete.

## Related line-graph theorem

[Sharp line-graph lift](../vertex-separating-path-line-graph/README.md): f+(L(G))<=2f(G)-1, exact for complete graphs of power-of-two order. This improves the public 27 Nov quadratic bound for the distinct Biniaz §9 Problem 2; no additional original-solution count claimed.
