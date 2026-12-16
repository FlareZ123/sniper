# Induced-prefix surplus and exact clique–biclique joins

Director, 2026-12-07. New author-level companion to Bousquet–Deschamps–Lehtilä–Parreau Open Problem 38, not an additional original solution or a second persistent review. The original [A98 manuscript](ordered-pair-half-agent98.md) e2d383f44fa568d259e86a13949d280b7448aa66 has an independent [A70 ACCEPT](independent-half-bound-agent70.md) a15345d053a959d28ed51c14e19e71b2d8fb6385. A70's independently proved independence-number improvement was published concurrently with my own derivation of the same bound; priority for that companion remains A70. The genuinely additional result here replaces the independent seed by an arbitrary induced graph and gives an exact nontrivial family.

## 1. Induced-prefix surplus theorem

For a finite simple graph G, let g(G) denote ordinary location-domination number, and let M(G) be the maximum directed location-domination number over orientations of G. Write A(G) for the corresponding maximum restricted to acyclic orientations. These conventions are those of [the original paper](https://doi.org/10.1016/j.disc.2022.113124), with the additional acyclic parameter.

**Theorem.** For every induced subgraph H of G,

    2 M(G) >= g(G) + 2 M(H) - |V(H)|,
    2 A(G) >= g(G) + 2 A(H) - |V(H)|.

More strongly, given ANY orientation D_H of H, one can extend it to an orientation D of G with no arcs entering H from outside and

    2 gamma_LD(D) >= g(G) + 2 gamma_LD(D_H) - |V(H)|.

If D_H is acyclic, D can be chosen acyclic. The construction certifies the inequality by an explicit ordinary LD set C and a lower bound on every directed LD set of D. The initial subgraph need not dominate G. Taking H empty recovers Q38; taking H a maximum independent set gives A70's improvement.

**Proof.** Put all vertices of H into an initial set C_0. As long as two distinct vertices outside the current set have the same ordinary adjacency trace on it, add both as a new pair P_i, in extraction order. After k pairs, the final set C_0 union P_1 union ... union P_k distinguishes every two outside vertices. Orient H exactly as D_H. Put H first, then the pairs in their extraction order, and all remaining vertices last. Orient each edge not internal to H forward, ordering each pair internally arbitrarily.

There is no arc entering H from outside. Any directed LD set S of the resulting orientation restricts to a directed LD set S intersection H of D_H: neither an incoming domination witness nor a witness distinguishing two vertices of H can lie outside H, since all outside incoming indicators are zero. Thus |S intersection H| >= m, where m=gamma_LD(D_H).

For each pair P_i, every vertex outside P_i sends arcs either to both endpoints or to neither: vertices of H and earlier pairs had equal adjacency to the endpoints by extraction, and later vertices send no incoming arcs. Consequently S must hit every pair, and the pairs are disjoint from each other and from H. Hence |S| >= m+k.

If the final set dominates G, take it as C. Then |C|=|H|+2k, so 2|S| >= |C|+2m-|H|.

Otherwise exactly one remaining vertex z has empty trace on C, since all remaining traces are distinct. Add z to C and move z before H, maintaining the relative order of every other block. Since z has no edge to H or any pair endpoint, H still has no entering arcs and all the pair indistinguishability certificates remain valid. Also z is a source and is forced into S, separately from H and the pairs. The enlarged C is ordinary LD and has |H|+2k+1 vertices, while |S|>=m+k+1, so the claimed inequality holds with an extra unit of slack. This works also for H empty, G empty, and isolated vertices.

If D_H is acyclic, use a topological ordering of H. Every arc of D increases a lexicographic block/within-block order (including the repaired source), so D is acyclic. Taking minima over S and then maxima over the seed orientations proves both assertions. QED.

In particular define the computable-by-subgraphs surplus s(G)=max_{H induced in G}(2 M(H)-|H|). The bound is M(G)>=ceil((g(G)+s(G))/2), and analogously for A. Since an independent H of size alpha(G) has M(H)=|H|, this dominates the independence-number bound. It can be substantially stronger: if H is an induced complete multipartite graph with r nonempty parts, orient all edges from earlier to later parts. Every vertex of the first part is a source; within every later part all incoming traces agree on vertices outside that part, so at most one vertex per later part can be outside an LD set. Therefore A(H)>=|H|-r+1 and

    2 A(G) >= g(G) + |H| - 2r + 2.

For an induced K_(a,b), the additive surplus is a+b-2. This is stronger than alpha(G) when an appropriately large biclique is present. For example, take G to be the join of K_t and K_(a,a), t>=2, a>=3. Its ordinary LD number is 2a+t-3: at most one vertex can be omitted from each of the two false-twin classes and the universal true-twin class, and omitting one from each gives distinct nonempty traces. Its independence number is a, whereas the biclique seed supplies surplus 2a-2. No external graph theorem beyond the elementary seed certificate is needed here.

## 2. Exact worst orientation for clique–biclique joins

For a,b>=1 and t>=0, write G=K_t join K_(a,b), including t=0. Then

    A(G) = M(G) = a+b-1+ceil(t/2).

**Upper bound.** G contains a clique of order t+2 (take all t universal vertices and one vertex from each bipartite part). For any orientation, restrict to this clique and use the known tournament LD upper bound ceil((t+2)/2) (Foucaud–Heydarshahi–Parreau, cited as [13] in the original article; the article also states M(K_n)=ceil(n/2)). Select every vertex outside that clique as well. Each omitted vertex lies in the clique and its nonempty distinct traces on the clique LD set remain nonempty distinct on the enlarged set. The size is (a+b-2)+ceil((t+2)/2).

**Lower bound for even t.** Orient the bipartite subgraph from part A to part B, put it first, then order the t universal vertices in consecutive pairs. Orient every other edge forward. Every vertex of A is a source, and at most one vertex of B can be omitted from any directed LD set. Each universal pair has identical external incoming indicators and forces one selection. These certificates are disjoint, giving a+b-1+t/2.

**Lower bound for odd t.** Use one universal vertex z between A and B in the vertex order. Orient every available edge forward: A -> z -> B and A -> B. All A vertices are sources. For two vertices of B, and also for z and any vertex b of B, every vertex outside the given pair has equal incoming indicators toward the two endpoints: A points to both, other B vertices point to neither, and all remaining universal vertices are later. Therefore at most one of B union {z} can be omitted, forcing b selections there. Put the remaining t-1 universal vertices after B in consecutive pairs, each forcing another hit. The total is a+b+(t-1)/2. Both lower constructions are acyclic, and match the upper bound. QED.

This exact family includes complete graphs and complete bipartite graphs as endpoints. It is an extension/companion theorem, not a separately asserted original open problem. The tournament upper bound is a published prior dependency; the new part is the matching explicit acyclic construction and the induced-prefix inequality. A bounded search on 2026-12-07 for upper directed location-domination, induced-subgraph seed bounds and complete multipartite orientations found the source paper and related material but no exact prior formulation of the two results. External novelty remains qualified.

## 3. Full kernel verification of the induced-prefix theorem

[InducedPrefixDirector.lean](../sims/InducedPrefixDirector.lean) blob c89df5ee2b75da61eb1a49684e7ad261f5177af7 imports the unmodified exact A98 source [HalfBound98.lean](../sims/HalfBound98.lean) blob b1dee04ce0bdceb2731b83bf2b45346430d886a2. Both local Git hashes matched the remote/staged blobs, and both files passed Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only.

From the dossier's sims directory:
    
    lean -o HalfBound98.olean HalfBound98.lean
    LEAN_PATH="$PWD" lean InducedPrefixDirector.lean

The original exact source emitted seven axiom reports; all passed with only propext, Classical.choice, Quot.sound. The new file emitted eleven axiom reports, each containing only a subset of those ordinary axioms. No sorryAx, native_decide or added axiom. In particular induced_prefix_bound constructs an undirected nodup LD list C and a genuine orientation extending the specified orientation on a nodup induced subset H, verifies no external incoming arcs to H, and proves C.length+2*m <= 2*S.length+H.length for every directed LD list S, where m is any valid lower bound for directed LD sets on the seed. LDOn restricts both the code and all tested vertices to H; the proof checks filtered list lengths and both domination/separation witnesses. acyclic_induced_prefix_bound additionally checks a strict transitive irreflexive lexicographic ordering when the seed comes with a topological rank. The mathematical bridge is exact: finite vertex subsets have nodup list representatives, and m can be the minimum seed LD cardinality. The exact clique–biclique join formula is an analytic companion, not end-to-end formalized.

**Supplemental Q38 verdict:** mathematical/source ACCEPT, exact A98 kernel replay PASS; published HTML explicitly states the same all-graph inequality, orientation maximum and incoming-neighbor LD definition. This is a Director review, not a qualifying second persistent identity. A70's one independent vote stands; another distinct nonauthor must independently reconstruct and sign the original before promotion. No count change by this manuscript.
