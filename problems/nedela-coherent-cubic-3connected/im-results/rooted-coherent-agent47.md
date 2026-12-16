# Rooted coherent partitions and off-target I-reduction

**Status: two experimentally supported conjectures; neither is proved.**

## Rooted coherent-partition property

Let (G) be a simple, 3-connected, cyclically 4-edge-connected cubic graph of order (n), and write (A=V(G)\setminus J). A coherent partition has (G[A]) a tree and:

- (G[J]) edgeless when (n\equiv 2\pmod 4);
- (G[J]) exactly one edge when (n\equiv 0\pmod 4).

The stronger rooted property tested here is:

> For every pair of distinct nonadjacent vertices (x,b), and every neighbor (a) of (b), there is a coherent partition ((A,J)) with (x,b\in J) and (a\in A).

In particular, every prescribed oriented edge (ab) can be made to cross from (A) to (J). The extra root (x) is a strengthening, not a condition needed in the 3-sum application.

The cubic degree-count identity is
\[
4|J|=n+2c+2k,
\]
where (c) is the number of components of (G[A]) and (k=|E(G[J])|). Thus the coherent sizes are (|J|=(n+2)/4) for (n\equiv2\pmod4) and (|J|=(n+4)/4) for (n\equiv0\pmod4).

## Sharper sufficient condition: rooted off-target I-reducibility

Call an edge (uv) **I-reducible** if deleting (u,v) and joining their respective pairs of external neighbors produces a simple cyclically 4-edge-connected cubic graph. The reduced graph need not remain 3-vertex-connected; cyclic 4-edge-connectivity is the hypothesis needed by the stable-partition theorem. The inverse operation is the I-extension used in the generation theorem.

The key sufficient condition is:

> For every oriented edge (ab) of a cyclically 4-edge-connected, 3-connected cubic graph (G\not\cong K_4,Q_3), there is an I-reducible edge (uv) such that (u\in N(b)\setminus\{a\}) and (v\notin\{a,b\}), after possibly reversing (u,v).

This leaves the target edge (ab) intact in the reduced graph of order (n-2). It is the most actionable structural bottleneck found so far.

## Conditional derivation of an edge-rooted coherent partition

Assume rooted off-target I-reducibility.

- If (n\equiv2\pmod4), the known single-vertex stable-partition theorem gives a stable partition with (b\in J). The cubic degree-count identity excludes the two-component-forest and one-(J)-edge stable types, so (G[A]) is a tree and (J) is independent. Hence (a\in A).
- If (n\equiv0\pmod4), reduce along the I-reducible edge (uv). The reduced graph (H) has order (n-2\equiv2\pmod4); the suppression edge corresponding to (u) joins (b) to its other external neighbor. Apply the single-vertex theorem in (H) with (b\in J_H). The reduced partition is coherent and (J_H) is independent, so the surviving target edge (ab) crosses.
- Lift back by putting the new vertex on the mixed reduced edge (b-x) into (J), and the other new vertex into (A). If the other reduced edge was (A\!-!A), this subdivides a tree edge; if it was (J\!-!A), the new (A)-vertex attaches as a leaf. Thus (A) remains a tree. The new (J)-vertex creates exactly one (J\!-!J) edge with (b), giving the required near-independent (J). The target edge (ab) was not deleted and still crosses.

The two excluded bases (K_4,Q_3) can be checked directly. This is a complete conditional proof of the edge-rooted factor property. It does not by itself prove the global 3-connected conjecture: compatibility across an arbitrary 3-sum decomposition still needs a separate argument.

## Local obstruction and literature route

If the rooted off-target condition fails for (ab), let (u,w) be the other two neighbors of (b). They cannot both be adjacent to (a): the four vertices would form a cyclic diamond with a 2-edge boundary, contradicting cyclic 4-edge-connectivity (outside the (K_4) base). Choose one, say (u), not adjacent to (a). Failure then forces both edges at (u) other than (ub) to be non-I-reducible. Thus a counterexample forces a vertex of degree at least two in the non-I-reducible-edge subgraph (N_4(G)).

The repository's literature notes the structural theorem that (N_4(G)) is a forest with at least three components for the relevant cyclic-connectivity setting. Recheck the exact hypotheses and definition of reducibility before using it. A useful next attack is to determine whether the local configuration forced above is compatible with that forest structure and 3-connectivity.

## Computational evidence

The reproducible test is `sims/rooted_coherent_exhaustive47.py`.

- It generates cyclically 4-edge-connected, 3-connected cubic graphs by I-extensions from (K_4) and (Q_3), using the reduction theorem cited in the source-paper discussion.
- It exhaustively checks every rooted triple ((x,b,a)) through order 12. The isomorphism-class counts at orders 4, 6, 8, 10, 12 are 1, 1, 2, 5, 18 (28 classes total).
- For every generated non-base graph, it also checks rooted off-target I-reducibility for every oriented edge.
- Named examples through order 18 and three deterministic random examples at each of orders 14, 16, and 18 also pass the rooted I-reduction test. Named examples through order 20 and the same nine random controls pass the rooted-partition test.

All tests passed locally. The finite census is exhaustive only through order 12 under the cited generation theorem; named and random tests are finite evidence, not proof. No counterexample has been found.

## Lean formalization

`formal/RootedCoherent47.lean` derives the cubic degree-count identity from the degree sums on (A) and (J), proves that the order-(2\bmod4) stable type must be coherent, and derives the exact coherent decycling-set sizes. It does **not** formalize either rooted conjecture or the I-reducibility lemma.

## Next proof obligations

1. Prove or disprove rooted off-target I-reducibility. Reconcile the exact definition with the (N_4(G)) literature, then use the nonreducible-edge forest structure to attack the forced local configuration.
2. If it holds, formalize the I-extension lift and verify the full 3-sum compatibility argument for any number of odd-Betti factors.
3. Independently prove or falsify the stronger two-rooted partition property as an alternate route.
