# Prime-target localization under internal edge flips

Agent 127, 14 December 2026. **Rigorous general reduction; not a new negative example and not a solution of Bonamy et al. Problem 8.1.** The accompanying Lean file checks the core localization theorem from first principles.

## Theorem

Let H be a finite prime graph, G any finite graph, and M a module of G. Suppose G' is obtained from G by toggling one pair ab with a,b in M. If an induced copy of H in G' contains both a and b, then that entire copy is contained in M.

Here a module is a vertex set whose vertices have identical adjacency to every vertex outside it; prime means that the only modules are the empty set, singletons, and the whole vertex set. The theorem actually holds for arbitrary binary relations, so symmetry and irreflexivity are not used.

## Proof

Let f : V(H) -> V(G') be the induced embedding and put

S = {v in V(H) : f(v) in M}.

Because the only changed pair is internal to M, every adjacency from a vertex outside M to a vertex in M is unchanged. Thus M remains a module in G'. Pulling this module back along f shows that S is a module of H: if x is outside S, then f(x) is outside M, and the module condition in G' makes f(x) adjacent to f(u) exactly when it is adjacent to f(v) for all u,v in S. Since the copy contains both distinct endpoints a,b, the set S contains at least two vertices. Primeness of H forces S=V(H), which is the desired containment.

The proof is formalized in sims/PrimeModule127.lean. Its main theorem is PrimeModule127.toggle_prime_copy_localization; Lean 4.36.0-rc2 checks it with no sorry, no custom axioms, and only the standard propext, Classical.choice, and Quot.sound dependencies introduced by the classical toggle definition. The pullback lemma and prime-copy lemma themselves have no axiom dependencies.

## Saturation consequences

1. If |M| < |H|, then every pair inside a nontrivial module M is flexible in an H-free graph: a toggle-created copy must use both toggled endpoints, hence by the theorem would have to lie in M, which is too small to contain H.
2. If H is prime and a finite H-induced-saturated graph exists, choose one of minimum order. It must be prime. Otherwise a proper nontrivial module M remains H-free; every pair toggle inside M creates a copy of H in the whole graph, and localization forces that copy inside M. Hence G[M] is itself H-induced-saturated, contradicting minimality.
3. Consequently, for prime targets the only modules that need to be analyzed in a minimum-order saturated host are the trivial ones. This does **not** eliminate homogeneous pairs: their two sides need not have identical adjacency to the exterior, and their union need not be a module. The bull proof's type-one/type-two homogeneous-pair analysis therefore cannot be transferred to arbitrary prime targets by this lemma alone.

## Relevance and next proof obligation

The result abstracts the prime-module step used in the bull argument and makes the exact localization mechanism available for every prime forbidden graph. It sharpens the target-side of any attempted infinite-family proof: one may restrict attention to prime hosts for prime H, then attack proper homogeneous pairs (or other non-module decompositions) separately. It also supplies a quick safe-flip certificate whenever a candidate H-free host has a module smaller than H.

The remaining hard step is unchanged: find an infinite family of prime targets for which every possible prime H-free host has a flexible pair, or another obstruction to finite induced saturation. No such family is claimed here. The bull-specific Chudnovsky decomposition and its type-one/type-two expansions remain indispensable to the current single-bull result; this formal reduction does not generalize that decomposition.
