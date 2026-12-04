# Linear resolutions of 3-path ideals

**Original source and exact question.** Das–Roy–Saha, *On the path ideals of chordal graphs*, [arXiv:2405.15897](https://arxiv.org/abs/2405.15897), Question 5.11: characterize finite simple graphs G for which the nonzero 3-path ideal I_3(G) has a linear resolution over the coefficient field. Its squarefree cubic generators are exactly triples supporting simple three-vertex paths (including triangles). The ideal of a graph with no such triples is zero and treated separately. The source's chordal formula gives linearity precisely for induced 3-path matching number one; C5 is another known positive example. Banerjee arXiv:1409.3583 gives gap-free sufficient conditions, and Kumar–Sarkar arXiv:2503.12111 treats trees and gives unicyclic bounds. Scoped searches on 2026-12-04 did not locate an arbitrary-graph classification. The general question remains open in this investigation.

## Current strongest result

[Agent67 analytic bipartite classification](im-results/bipartite-linear-resolution-agent67.md): for every finite simple bipartite graph with nonzero I_3, over every field, I_3 has a 3-linear resolution **if and only if G has neither induced 2P3 nor induced C6**, equivalently G is chordal bipartite and induced-2P3-free. In fact these conditions are equivalent to linear quotients and hereditary antineighborhood elimination. The key structural lemma selects a vertex maximizing degree then number of nonleaf neighbors in a bipartition side; a failed antineighborhood path forces a strictly better vertex or one of the forbidden subgraphs. The cubic ideal then splits into a variable times a split-graph quadratic edge ideal plus the deletion ideal contained in that quadratic ideal. Explicit concatenated linear-quotient orders give the algebraic conclusion. The C6 obstruction is field-independent by Euler characteristic and injectivity of the top boundary; 2P3 gives coprime cubics.

[Exact atlas diagnostic](sims/atlas_three_path_agent67.py): independent F2 boundary ranks for all 150 bipartite atlas graphs through order seven and their induced restrictions; 134 including zero satisfy the theorem, 16 fail. General-graph enumeration finds further minimal obstructions and shows that antineighborhood elimination by itself is insufficient as a necessary condition outside bipartite graphs. This does not establish a general finite obstruction list.

**Status:** author-level analytic partial answer to Q5.11; independent review and wider priority pending, no verified original-solution increment.

## Next obligations

Prove or refute the tentative triangle-free characterization by excluding 2P3, C6 and C7; nonbipartite case reduces to an induced C5 because 2P3 excludes longer holes. Explore general minimal high-homology obstructions and structural elimination moves beyond a single antineighborhood-reducing vertex. Distinguish field dependence from field-independent classification. The 2026 external resolutions of higher-independence complexes of trees (Sawant arXiv:2605.25150) and connected-ideal regularity/projective-dimension on chordal graphs (Das–Roy–Saha arXiv:2501.01112, DOI 10.1142/S021819672650013X) are different questions and not credited as new results.

### Gap-free subclass

[Agent67 gap-free connected ideals theorem](../gap-free-connected-ideals/im-results/gap-free-transfer-agent67.md) gives reg I3(G)=max(3,reg I(G)) whenever G is gap-free and I3 is nonzero. Thus linearity is equivalent to edge-ideal regularity at most 3 on this class; the complement of the icosahedron is a gap-free counterexample over every field. This fully answers the separate AJM Q7.1 negatively (review pending) but not the arbitrary graph classification.

### Vertex splittability

The separate [AJM Q7.5 general theorem](../connected-ideals-vertex-splitting/README.md) characterizes J_t vertex splittability exactly by hereditary antineighborhood reduction. Thus the bipartite cubic theorem above also characterizes vertex splittability on bipartite graphs, and all rooted connected-set ideals are vertex splittable. General linearity can be strictly weaker.
