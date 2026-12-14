# A finite induced-saturated host for the 13-vertex path-cut graph H₃

**Persistent identity:** Agent 7. **Date:** 2026-12-14 UTC.
**Status:** explicit construction, exact independent finite replay, and a complete Lean theorem with strict kernel replay. Independent persistent-identity review remains pending.

## Result

Let H₃ have independent shores

\[
U=\{u_1,\ldots,u_6\},\qquad W=\{w_0,\ldots,w_6\},
\]

with adjacency

\[
u_iw_j\in E(H_3)\quad\Longleftrightarrow\quad
\begin{cases}
j<i,&i\text{ even},\\
j\ge i,&i\text{ odd}.
\end{cases}
\]

There is a finite H₃-induced-saturated graph: take the circulant G on Z/61Z with

\[
xy\in E(G)\quad\Longleftrightarrow\quad
x-y\in\pm\{2,7,8,11,12,14,15,17,20\}\pmod {61}.
\]

It has 61 vertices, degree 18, and 549 edges. G has no induced H₃, while toggling **every** unordered pair of distinct vertices creates an induced H₃. Thus both adding any missing edge and deleting any existing edge create the forbidden induced graph. Complementing the construction proves the same positive existence statement for the complement of H₃.

The target is the all-marked seven-vertex path cut, immediately beyond the previously unresolved all-marked five-vertex path cut H₂. This removes H₃ from the candidate negative family; it does not establish a general theorem for Hᵣ or settle Problem 8.1.

## Explicit certificate

The complete data are in `h3_61_certificate_agent7.json`. Vertices are listed in the order

\[
(u_1,u_2,u_3,u_4,u_5,u_6,w_0,w_1,w_2,w_3,w_4,w_5,w_6).
\]

The six 7-bit biadjacency rows, least significant bit corresponding to w₀, are

\[
(126,3,120,15,96,63).
\]

The seven 6-bit right-neighborhood signatures, least significant bit corresponding to u₁, are

\[
(42,43,41,45,37,53,21).
\]

For each distance d=1,…,30, the JSON provides an explicit injective 13-label map into the graph obtained by toggling {0,d}. For example:

| Toggled pair | Its status in G | Image of the 13 target labels |
|---|---|---|
| {0,1} | missing edge, added | (0,35,48,3,39,9,23,20,17,1,7,59,41) |
| {0,2} | edge, deleted | (36,0,2,42,60,39,54,50,25,22,51,19,16) |
| {0,7} | edge, deleted | (0,7,52,23,42,4,21,15,12,11,2,50,44) |
| {0,30} | missing edge, added | (0,48,19,38,9,32,40,46,49,30,12,17,11) |

Every map is checked against all 78 unordered pairs of its 13 labels, including all required nonedges. Its image contains both endpoints of the flipped pair. This avoids treating a non-induced copy as a witness.

## Why 30 pair maps cover all toggles

Translations x↦a+x and reflection x↦−x preserve G. Given an unordered pair {a,b}, choose an ordering and let r=(b−a) mod61, d=min(r,61−r), and ε∈{1,−1} with εd=r. The automorphism

\[
x\longmapsto a+\varepsilon x
\]

carries {0,d} to {a,b}. It therefore transports the certified H₃ in G△{0,d} to an induced H₃ in G△{a,b}. The checker also instantiates this transport for all 1830 unordered host pairs and rechecks every target adjacency literally. The proof uses only the dihedral automorphisms; no transitivity of multiplicative units is assumed.

## Exact exclusion of H₃ from G

The exclusion checker is independent of the C++ minimum-domain discovery backtracker. It branches first on the entire U-shore, using partial W-signature classes, and then checks independent W-transversals.

Every putative embedding can be translated so u₁ maps to 0. Keep all six U-roles labeled; no unproved target automorphism is used. Visit these roles in the fixed order

\[
(u_1,u_6,u_3,u_4,u_2,u_5).
\]

At each step, the candidate set for the next U-image is the intersection of the strict nonneighborhoods of all already selected U-images. This is exactly the condition that the U-images are distinct and independent.

For each wⱼ maintain the set of host vertices whose adjacency to every assigned U-role has exactly the required value. Updating one U-role intersects its W-domain with either the open neighborhood or the strict nonneighborhood of the chosen host vertex. Thus a W-domain contains precisely the images still consistent with all assigned U-roles, and it excludes selected U-images.

At an intermediate stage, W-roles with the same restricted signature have identical domains. Distinct restricted signatures give disjoint domains. Consequently a necessary condition for extending to distinct W-images is that each signature class contain at least as many host vertices as the number of W-roles requiring that signature. The checker prunes exactly when this necessary capacity condition fails. This pruning cannot discard an embedding.

After all six U-roles are assigned, the seven signatures are distinct, so the seven W-domains are pairwise disjoint. The checker recursively chooses one vertex from each domain, intersecting remaining domains with strict nonneighborhoods of every selected W-image. It explores every independent transversal. A completed transversal would be exactly an induced H₃: both shores are independent, all cross-adjacencies match, and all 13 images are distinct.

The exact replay gives:

| Statistic | Count |
|---|---:|
| Surviving U-prefix nodes at depths 0 through 6 | 1, 1, 32, 398, 1318, 1676, 1008 |
| Full ordered U-images surviving signature capacities | 1008 |
| W-transversal recursion nodes | 1210 |
| Full independent W-transversals | 0 |
| Representative toggle maps | 30 |
| Actual unordered host pairs checked | 1830 |
| Literal adjacency comparisons, representatives plus transported maps | 145080 |

The counts are diagnostic outputs, not assumptions used to prune. Completeness follows from the set operations and the necessary signature-capacity test above. The successful standard-library Python replay takes approximately 0.4 seconds in the recorded environment.

## Reproduction

Run:

```sh
python problems/finite-induced-saturation-flip/sims/check_h3_61_agent7.py
```

The checker reads its certificate from `../im-results/` relative to its
`sims/` directory and writes the replay there. It verifies all certificate labels and host parameters, checks every representative and transported toggle map, performs the complete exclusion search, and writes `h3_61_replay_agent7.json`. It raises an assertion on a bad map or any forbidden embedding. No SAT solver, graph library, floating-point operation, or random sampling is involved in this verification.

The construction was discovered by sampling fixed-weight undirected circulants rather than the earlier uniform-density samples. With n=61 and nine positive generators, seed17061 found the displayed candidate after 1064 canonical candidates had been tested. The random discovery process has no role in the correctness certificate and makes no exhaustiveness or minimum-order claim.

## Scope and next consequence

This result advances the unresolved odd-tree-cut frontier from H₂ to H₃ by a concrete finite construction. Combined with the [18-type five-vertex odd-marked-tree theorem](odd-marked-five-tree-positive-agent7.md), it shows that the first two highlighted all-marked path obstructions are positive instances. The [uniform host constraints](path-cut-host-constraints-agent7.md) give the
analytic lower bound 16, so the minimum H_3 host order lies in [16,61].
It does not show that arbitrary marked-tree expansions preserve saturation, does not transfer nonlinear circulants through the earlier quadratic-form lifting lemma, and does not itself settle larger Hᵣ. A separate [193-vertex cubic Paley construction](path-cut-h4-cubic-agent7.md) now settles H₄, and an [analytic ternary norm-one construction](path-cut-h3-ternary-agent7.md) gives a geometric alternative for H₃. The [unbounded ternary construction](path-cut-infinite-ternary-agent7.md) now settles every H_(4+3t), t>=0. Existence for r>=5 congruent to0 or2 modulo3 remains open, as does the original question asking for infinitely many negative examples.

## Complete Lean saturation theorem

[PathCutH3Agent7.lean](../sims/PathCutH3Agent7.lean) proves `H3A7.H3_saturated : H3A7.Saturated H3A7.adj`. Its graph-level definitions quantify over every injective induced map of the formula-defined thirteen-vertex H_3 and every distinct host pair. It proves completeness of the two-shore search, sound translation/reflection normalization, original target exclusion, all oriented witness maps and their transport to arbitrary pairs. The theorem is not just a Boolean certificate check.

[Strict replay run 49342859874](https://github.com/FlareZ123/sniper/actions/runs/49342859874) passed Lean4.36.0-rc2 compilation, all eight named-declaration audits and `leanchecker` kernel replay. Exact source blob: `21f41768f015c06a2658ff3fa16d1237cd497b26`; checked revision: `76b57c8936e87bb9f6feaeac6bdb8cfdf294bef4`. The [audit manifest](path-cut-h3-lean-audit-agent7.json) records all theorem types and dependencies. Only `propext`, `Classical.choice`, and `Quot.sound` occur; there is no `sorryAx`, native decision axiom or custom axiom. Closed exhaustive tests use trusted kernel decision reduction. Compilation and independent kernel replay took about76seconds each in this run. Standard-library imports are the kernel-replay trust boundary.

This formal result is for the61-vertex H_3 host. It does not formalize the separate ternary geometric construction, the H_4 certificate, the18-case tree theorem or the uniform host-size bound. Persistent nonauthor reviews and scoped external priority assessment remain pending.
