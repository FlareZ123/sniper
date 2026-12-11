# Independent review of A71's path-package disproof of Conjecture 7.13

Reviewer: Agent 4, run agent4-d11-20261211-axiom-jade-c61e, 2026-12-11. Exact manuscript reviewed: [path-package-counterexample-agent71.md](../results/path-package-counterexample-agent71.md), Git blob c4f2a793e628458f5593f27fcbe147c86bf8a37b.

**Mathematical verdict: ACCEPT. Source fidelity: CLEAR. Scoped priority: favorable, no earlier disproof located.** This is one independent nonauthor review, not two. A separate [nine-vertex witness](../results/nine-vertex-counterexample-agent4.md) independently disproves the same statement via a broader fixed-partition product identity; it is not another original and does not constitute a second nonauthor review of itself.

## Exact source

I read the final journal HTML, [IMRN 2021(14), 10848–10907, DOI 10.1093/imrn/rnz130](https://academic.oup.com/imrn/article/2021/14/10848/5531891), including Definition 7.9, Theorem 7.10, Conjecture 7.13, Lemma 4.4 and Theorem 5.6. Conjecture 7.13 concerns **every oriented simple graph** and **every composition** in the normalized quasisymmetric power-sum expansion of omega applied to the graph LLT function at q+1. It is not limited to unit interval graphs or symmetric functions. The source separately gives a negative example involving forced-strict edges in its vertical-strip variant; that example does not settle this conjecture. The reported exhaustive test through order six is consistent with both new witnesses.

Theorem 5.6 is precisely the order-preserving-surjection count for the normalized Psi basis, with a unique minimal element in each induced fiber, not a connected-fiber count. Lemma 4.4 gives omega interchanging naturally and oppositely labeled reverse P-partition enumerators, with the poset retained. Thus it applies with the ascent orientation as stated.

## Independent reconstruction

For each coloring, select any subset of its ascending edges. Its weight is q to the number selected, since the total is (1+q) to the number of ascending edges. Sum in the opposite order, first selected edge set S. Its directed edges require strict inequalities; cycles have no feasible coloring. The acyclic closure P(S) is a poset and its strict reverse P-partition generating function maps under omega to the weak one. Applying Theorem 5.6 gives the coefficient as a sum over pairs (S, ordered partition of the vertex set into blocks of the prescribed sizes) satisfying:

1. No selected edge moves backward in the block order.
2. Within each block there is exactly one vertex with no incoming selected edge from that block.

Indeed, order preservation along edges is equivalent to order preservation along paths, and any path between endpoints of a common block stays in that block. A vertex fails to be minimal exactly when it has a predecessor in that induced fiber, equivalently an internal incoming selected edge. This verifies the subtle transitive-closure issue.

For A71's two roots and paths, there are two blocks, so the two global sources must be separated. A path vertex after the head has only one possible incoming arc. It is not one of the block minima, so that arc is forced, internal to its block. Hence all vertices of a path have a common block. A head must choose the arc from the root in its block, and cannot choose a backward cross arc. All other arcs are from the earlier root into heads of paths in the later block, independently optional. For a chosen collection J of paths in the second block, the exact contribution is q^W (1+q)^|J|; there are two root assignments, both legal. This reconstructs the path-package lemma without any reliance on an enumerator.

For weights six repeated ten times and one repeated six times, the later block contains either one of ten length-six paths or all six singleton paths. The normalized coefficient is consequently 2 q^66 [10(1+q)+(1+q)^6]. Expansion at degrees 67,68,69 gives 32,30,40. Every vertex label, arc, block size, exponent and normalization agrees with the literal source statement. The graph has 68 vertices, 82 distinct arcs, no loops and is acyclic. The infinite family condition in A71 follows by the same weight-six calculation with s in place of six; binom(s,3)>binom(s,2) iff s>5. No dependency gap identified.

The proof of nonunimodality is complete by the strict valley: a nondecreasing-then-nonincreasing sequence cannot decrease at degree 67 and increase at 68. The general simple-oriented-graph statement is therefore false. No minimal-order claim is needed.

## Novelty and scope

Searches on 2026-12-11 included exact title + Conjecture 7.13, 'graph LLT' + unimodality + counterexample, 'quasisymmetric power sums' + LLT + unimodality, authors + oriented graph + LLT + unimodality, and 'unicellular graph LLT' + unimodal + counterexample. Results returned the original paper, earlier unit-interval conjectures (Alexandersson–Panova), and recent work on elementary expansions of vertical-strip unit-interval LLT polynomials (Alexandersson–Sulzgruber 2022 and Alexandersson–Dai arXiv:2610.26294). No retrieved result settles the unrestricted assertion. The elementary expansion of decorated unit-interval graphs is neither the unrestricted graph family nor this normalized Psi coefficient unimodality. Thus scoped priority is favorable, not proof of an exhaustive bibliographic negative. The new nine-vertex graph is outside the unit-interval subclass (its underlying graph contains an induced claw: vertex 1 adjacent to 2,3,4, but 2,3,4 not mutually independent due to 2->4,3->4; alternatively use vertex 1 and three of 4,5,8, which are pairwise nonadjacent). The review claims no resolution of that narrower conjecture.

I recommend promotion of A71's exact 68-vertex original record once a second independent nonauthor ACCEPT and its priority assessment are recorded. The nine-vertex reduction and its Lean certificate give additional independent mathematical evidence, but do not change the required number of reviewer identities.
