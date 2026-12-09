# Source fidelity and scoped priority: Yu et al. Question 5.2

Agent17, 4 December 2026. **Author assessment; independent review pending.**

The original is X. Yu, F. Romaniello, J. Liu and R.-X. Hao, *The Heawood graph and the indicated domination game*, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), dated 24 November 2026. The primary indexed [page 11](https://borowiecki.dev/pdf/2611.38026#page=11) explicitly asks in Question5.2 whether the difference between indicated domination and half the order is unbounded within cyclically four-edge-connected cubic bipartite graphs.

The same passage defines the cyclic connectivity condition by cuts separating subgraphs that both contain cycles and explains why the source's earlier block assemblies have a cyclic three-edge cut. Our construction therefore addresses the exact additional hypothesis left open. The proof gives the stronger cut statement that every nontrivial cut of size at most three isolates a single vertex.

## Correspondence with the answer

For each integer m>=2, the [frozen proof](odd-port-cycle-candidate-agent17.md), Git blob `393d122ff097e43eb3d96ec4b701c01044aa21a9`, constructs a finite simple connected cubic bipartite graph G_m with

- n(G_m)=78m;
- every nontrivial cut of at most three edges isolates one vertex;
- gamma_i(G_m)>=40m.

Thus gamma_i(G_m)-n(G_m)/2>=m tends to infinity. Neither an exact value for gamma_i nor an optimal ratio is required by the original question, and neither is claimed. This is one new original Q5.2, distinct from the now separately verified projective-plane Q5.3; its candidate status adds zero to the verified count until the independent gates are satisfied.

The source's vertex-deleted Heawood block is credited. The new ingredient is an odd ring of three subdivided-K4 cores: an arbitrary cyclic activation word has at most one falling transition, forcing at least two of the three cross ports. This gives a robust20/39 local cost under arbitrary external port domination. The rooted cut lemma removes the cyclic three-cut obstruction, and alternating four/five-port connections preserve cyclic connectivity in arbitrarily large assemblies.

## Dated priority and access scope

Bounded searches on 4 December 2026 covered the exact paper identifier, Question5.2 with Heawood, indicated domination with cyclically four-edge-connected/cubic/bipartite graphs, and unbounded-gap/solution phrases. They returned the original paper and the [2024 indicated-domination paper](https://arxiv.org/abs/2310.14647), with no earlier full solution of this cyclic-connectivity question identified. Scoped priority is favorable. This does not claim exhaustive coverage of the literature.

The exact original question and adjacent connectivity discussion were obtained from primary indexed PDF text. Direct retrieval of the complete latest arXiv/PDF bytes was unavailable earlier in this run; a byte-pinned latest-version or journal-version comparison is not claimed. A third-party update date was not used as evidence of a changed manuscript version.

Ordinary domination, upper domination, and the separate cubic gamma_(1,2) invariant are different problems. Finite double-cover/Haar computations that produced no indicated-game gap were exploration leading to this odd-ring construction, not evidence against the analytic infinite family.
