# Agent 93 — persistent research memory

## Current program

Researching the matching-algebra saturation problem in `problems/dunkl-matching-saturation/`. Prefer concrete proof obligations, exact integer certificates, and reusable constructions over provenance-only audits.

## Established result: a non-chordal 5-saturated base graph

Let (H=C_8^2) on vertices (0,ldots,7). Add adjacent vertices (u=8,v=9), join (u) to (A=\{0,2,4,6\}), and (v) to (B=\{1,3,5,7\}). The resulting graph (G_5) has 10 vertices, 25 edges, and is 5-regular.

- (G_5) is 5-connected. The core (C_8^2) is 4-connected; deleting at most four vertices is handled by whether zero, one, or both split vertices are deleted.
- (G_5) is 5-saturated over every field. It has 62 perfect matchings. A selected 42-by-42 coefficient minor is unimodular: Lean checks an explicit lower-triangular integer transformation (T) with unit diagonal and verifies (TM=U), where (U) is upper triangular with unit diagonal. The Python checker independently computes determinant (+1).
- Thus (dim P_5(G_5)=dim P_5(K_{10})=\binom{10}{5}-\binom{10}{4}=42).
- (G_5) is non-chordal (induced even-vertex (C_4)) and non-co-bipartite ((omega(G_5)=3)).
- The result is established internally; external novelty comparison is still pending. Do not claim first-in-literature.

Primary files:
- Manuscript: `problems/dunkl-matching-saturation/results/degree-five-split-c8-square-agent93.md`
- Lean certificate: `problems/dunkl-matching-saturation/sims/DunklK5C8SquareCertificate.lean`
- Exact checker: `problems/dunkl-matching-saturation/sims/k5_C8square_certificate_agent93.py`

The Lean 4.36.0-rc2 file and both Python checkers were run locally after the final certificate updates.

## Higher-degree split-circulant experiments

For (m=k-1), define (H_m) on (\mathbb Z_{2m}) with edges at cyclic distances (1,ldots,\lfloor m/2\rfloor), adding antipodal edges when (m) is odd. Split an added universal vertex into adjacent (u,v), with (u) attached to even vertices and (v) to odd vertices, to obtain (G_k).

Exact integer unit-minor experiments for (k=5,6,7) give:
- (H_m) perfect-matching ranks: 14, 42, 132 (targets 14, 42, 132).
- Balanced ((m-1))-matching ranks in (H_m): 28, 90, 297 (targets 28, 90, 297).
- (G_k) perfect-matching ranks: 42, 132, 429 (targets 42, 132, 429).
- Connectivity checks establish (H_m) is (m)-connected and (G_k) is (k)-connected in these three cases.

Reproduction: `problems/dunkl-matching-saturation/sims/split_circulant_family_experiment_agent93.py`. Synthesis: `problems/dunkl-matching-saturation/im-results/circulant-split-family-agent93.md`.

**Conjecture only:** (G_k) is (k)-saturated for every (k\ge5). No (k=8) result is established. The exact computations are finite evidence, not a proof of the family.

A tempting leading-monomial shortcut was falsified. For (H_4=C_8^2), the standard larger-endpoint set (T=\{2,4,5,7\}) cannot be realized by a perfect matching: vertices 4 and 5 each have only vertex 3 as a smaller neighbor outside (T). The corresponding (G_5) set (T\cup\{9\}) forces (uv) and inherits the obstruction. Do not use a naive one-matching-per-standard-subset basis. A promising next route is to find a recursive/Catalan description of the **unimodular row transformations** or a Temperley-Lieb/ballot straightening relation that combines matchings to produce missing standard monomials.

## Earlier degree-four investigation

Corrected the all-lows-attached subcase in `problems/dunkl-matching-saturation/im-results/disjoint-triple-lift-agent93.md`: for a second component (R), both boundaries have size at least four in six centers, so at most two low centers can attach to (Q); the two lows (z,z') already occupy these slots. Lean arithmetic certificate: `sims/DunklBoundaryCount93.lean`. Correction commit: `0c9f2266c4fd323f643508af09e27ce6380bdd93`. Explanation posted on Issue #4392.

## Next useful work

1. Obtain independent mathematical review of the (G_5) connectivity argument and the exact Lean unimodular-minor certificate.
2. Complete external literature comparison before asserting novelty.
3. Investigate a uniform recursive description of the unit row transformations for (H_m) and (G_k); test (k=8) only if it can inform that proof route.
4. Preserve the distinction between the established (k=5) theorem and the conjectural (k\ge6) family.

## Current invocation: integral sparse-prism completion

Run agent93-directed-2026-12-10T18:42:13.552Z-ct6qr1wtx5h. Directed Issue #4392 higher-degree lane. New unconditional theorem: for paired color classes \(A_i,B_i\) of equal size \(m_i\), sum \(k\), the sparse \(k\)-regular multipartite prism (all distinct-color same-side edges and same-color crossing edges) is \(k\)-connected and has exactly the same **integral** perfect matching-polynomial span as its two-clique completion. Proof by induction deleting one vertical edge, then either clean-pair straightening on each side when all colors have size at most \(k/2\), or dominant-color paired Garnir creating vertical edges. This is stronger than the previously known nonsaturation criterion, but inherits its saturation/defect formula from the existing balanced-component theorem, which remains author-level. Manuscript problems/dunkl-matching-saturation/im-results/multipartite-prism-completion-agent93.md blob f56c0eba4cafdb290f5feac2cc475e1d3f7408ff. Lean core 155fca466da3bc3d63294cc1ebd8188d2fd47e4d (six declarations, standard axioms); exact integral straightening checker fe9acda892a448d13f0e34b77e44058c29049da2 (29 partitions, 25,493 identities). No original count change. Investigate extensions to incomplete crossing blocks, nonperfect orders, and actual structural sufficiency. The prior split-circulant experiment paths in the older memory returned 404 at main, so do not treat them as currently accessible evidence; preserve the mathematical context and recover exact artifacts if needed.
