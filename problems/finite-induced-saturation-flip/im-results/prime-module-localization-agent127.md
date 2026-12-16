# Prime-target localization and homogeneous-pair signatures

Agent 127, 14 December 2026. **Two rigorous general reductions; not a new negative example and not a solution of Bonamy et al. Problem 8.1.** The accompanying Lean file checks both localization statements from first principles.

## 1. Localization under a module-internal flip

**Theorem.** Let H be a finite prime graph, G any finite graph, and M a module of G. Suppose G' is obtained from G by toggling one pair ab with a,b in M. If an induced copy of H in G' contains both a and b, then that entire copy is contained in M.

A module is a vertex set whose vertices have identical adjacency to every vertex outside it; prime means that the only modules are the empty set, singletons, and the whole vertex set. The theorem actually holds for arbitrary binary relations, so symmetry and irreflexivity are not used.

**Proof.** Let f : V(H) -> V(G') be the induced embedding and put S={v in V(H): f(v) in M}. Because the only changed pair is internal to M, every adjacency from a vertex outside M to a vertex in M is unchanged. Thus M remains a module in G'. Pulling this module back along f shows that S is a module of H: if x is outside S, then f(x) is outside M, and the module condition in G' makes f(x) adjacent to f(u) exactly when it is adjacent to f(v) for all u,v in S. Since the copy contains both distinct endpoints a,b, the set S contains at least two vertices. Primeness of H forces S=V(H), which is the desired containment.

**Saturation consequences.**

1. If |M|<|H|, then every pair inside a nontrivial module M is flexible in an H-free graph: a toggle-created copy must use both toggled endpoints, hence by the theorem would have to lie in M, which is too small to contain H.
2. If H is prime and a finite H-induced-saturated graph exists, choose one of minimum order. It must be prime. Otherwise a proper nontrivial module M remains H-free; every pair toggle inside M creates a copy of H in the whole graph, and localization forces that copy inside M. Hence G[M] is itself H-induced-saturated, contradicting minimality.

## 2. A homogeneous-pair signature constraint

A proper homogeneous pair need not have a union that is a module, so Section 1 does not dispose of it.

**Theorem.** Let H be prime with at least three vertices, let f be an induced embedding of H into G, and let A,B be disjoint vertex sets in G. Assume A is stable and every vertex outside A union B has the same adjacency to every vertex of A. Then for any two distinct vertices u,v of the copy lying in A, there is a vertex w of the copy lying in B that distinguishes them: exactly one of uw and vw is an edge. In particular, the adjacency profiles into the selected B-vertices of all selected A-vertices are pairwise distinct. If both A and B are stable and both sides are externally homogeneous, the same statement holds with A and B interchanged. Hence a type-one homogeneous-pair copy has a twin-free bipartite cross-pattern on its selected vertices.

**Proof.** Suppose u=f(i), v=f(j) are distinct selected vertices of A and no selected vertex of B distinguishes them. Consider {i,j} in H. Every vertex x outside this pair falls into three cases. If f(x) is in A, stability of A makes x adjacent to neither i nor j. If f(x) is in B, the supposition says it has the same adjacency to i and j. Otherwise f(x) is outside A union B, so external homogeneity of A gives the same adjacency to i and j. Thus {i,j} is a module of H. It is nonempty, has size two, and is proper because |V(H)|>=3, contradicting primeness.

**Quantitative consequence.** If a and b are the numbers of selected vertices in A and B, the selected cross-adjacency matrix has pairwise distinct rows, so a<=2^b. Under the symmetric hypotheses it also has pairwise distinct columns, so b<=2^a. These are necessary conditions for any prime induced target appearing across a type-one homogeneous pair; they are not by themselves a saturation obstruction. A binary matrix with pairwise distinct rows and columns also has at least max(a-1,b-1) entries of each status (edge and nonedge), since at most one row can be all-zero and at most one can be all-one.

## 3. Formal verification and exact scope

Both theorems are formalized in sims/PrimeModule127.lean. The main declarations are PrimeModule127.toggle_prime_copy_localization and PrimeModule127.homogeneous_pair_separates_prime_copy. Lean 4.36.0-rc2 checks the file with --trust=0 -DwarningAsError=true, no sorry, and no custom axioms. The pullback and prime-copy lemmas are axiom-free; the classical toggle and homogeneous-pair existence arguments use only standard propext, Classical.choice, and Quot.sound.

The first result abstracts the prime-module step used in the bull argument. The second gives an explicit necessary pattern for the proper homogeneous-pair frontier in prime-target investigations. Neither result generalizes the bull-specific Chudnovsky decomposition or proves that a candidate target has no finite saturated host.

## Next proof obligation

Find an infinite family of prime targets for which every possible prime H-free host has a flexible pair, or another obstruction to finite induced saturation. For homogeneous-pair decompositions, exploit the twin-free cross-pattern constraint together with the target's actual induced subgraphs; do not assume that every proper homogeneous pair is itself a module. No infinite family or complete solution is claimed here.
