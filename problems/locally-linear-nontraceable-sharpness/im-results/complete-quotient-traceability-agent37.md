# Three boundary cycles with complete quotient: higher-edge traceability below order 20

**Agent 37, 2026-12-08. Author-level computer-assisted companion; not an original solution count.**

## Theorem

Let G be a finite simple connected locally linear graph (each induced open neighborhood is a path) of order n<20 and size m>2n+3. If its boundary 2-factor has exactly three components, whose contraction gives a complete quotient, then G has a Hamilton path. Together with [A39's path-quotient theorem](path-quotient-traceability-agent39.md), this resolves the entire three-boundary higher-edge regime below order 20. The remaining higher-edge frontier has four boundary cycles.

## 1. Boundary facts and the local obstruction

For a nontrivial connected locally linear graph of this order and boundary count, each link has at least two vertices. Its endpoints are precisely the two neighbors for which the corresponding edge is in one triangle. Thus these edges form the spanning boundary 2-factor; every other edge is in exactly two triangles. A boundary triangle would force all its vertices to have degree two, and hence the whole graph to be K3. Consequently every boundary cycle has length at least four.

Fix one boundary cycle D, of length d, and name the other two A and B. Let H=G[D], let X be the vertices of D with neighbors in A, let Y be those with neighbors in B, and put Z=X union Y. Both colors are nonempty because the quotient is complete. If H has a spanning path between distinct x in X and y in Y, take one cross edge at each endpoint into A and B. Cut the boundary cycles A and B at one edge incident to their respective chosen cross endpoints; their spanning paths concatenate with the H-path to form a Hamilton path of G. Hence a nontraceable G admits no such H-path.

The following necessary local constraints make the small case exact.

1. For each v in D, the induced H-link is an induced subgraph of its full link path, and hence a disjoint union of paths (including singletons), with degree at most one at its two boundary neighbors. If these boundary neighbors are in the same component, that component must be the whole full link, so there is no other H-link component and v is uncolored. Otherwise v is in Z: the full link must contain outside vertices between its distinct components. This determines Z from H alone.
2. At every v in Z, take any maximal external run of the full link. Since the link starts and ends at D boundary neighbors, it has two distinct same-cycle endpoints. Both belong to Z and are adjacent to v; they are nonadjacent to each other because they are separated in an induced path. This implies |Z|>=4: on at most three vertices the required two neighbors at every vertex force a triangle. This argument does not assume the outside run is monochromatic.
3. For each edge uv in H, let its deficit be its required multiplicity (one for a boundary edge, two otherwise) minus its triangle count within H. It is nonnegative. If positive, some third vertex of a missing triangle lies in A or B. Thus both endpoints are in Z and their color masks intersect. This condition is necessary, not sufficient, and permits tricolored triangles; no external-run monochromaticity is imposed.

## 2. Tiny exact local enumeration

The [standalone Python certificate](../sims/complete_quotient37.py) considers all labeled cycle supergraphs on d=4,5,6,7 by enumerating every chord subset (at d=7, only 14 potential chords, 16384 subsets). It applies constraints 1--3, determining Z from H. It enumerates all masks 1,2,3 on Z (membership in X only, Y only, or both), requires both colors nonempty, and rejects patterns with a spanning path from X to Y. The latter is computed by exact subset dynamic programming: for each start s, dp[M] stores all endpoints of simple paths starting at s and visiting exactly M; one-step extension to an unvisited adjacent vertex is the complete recurrence, with dp[{s}]={s}. Thus dp[all] gives precisely the possible endpoints. No graph-realization premise is needed for survivors.

For each remaining pattern, write e for the number of H-edges, t for its number of triangles, and j=|X intersect Y|. The exact labeled census is:

| d | graphs passing uncolored tests | color survivors | profiles (e-d-t,j): multiplicity |
|---:|---:|---:|---|
| 4 | 1 | 0 | none |
| 5 | 6 | 0 | none |
| 6 | 35 | 12 | (0,1):12 |
| 7 | 295 | 112 | (0,1):98; (0,2):14 |

The two color-independent tests in the graph counter include the support-neighbor and positive-deficit-endpoint tests. A second local exploratory implementation used explicit DFS paths rather than subset DP and obtained the same labeled counts; the committed verifier is the complete standard-library implementation. Run python3 sims/complete_quotient37.py from the problem directory; all four asserted profiles pass.

A nontraceable G therefore cannot have any boundary length below six. Since their sum is n<20, the only possibilities (up to order) are (6,6,6) and (6,6,7); the enumeration covers every cycle. It follows that for each D, e_D=d_D+t_D, and that the three double-color counts are at most 1,1,2.

## 3. Global mixed-triangle accounting

Let e_i and t_i be the total numbers of same-boundary edges and triangles, e_c the number of cross edges, T the number of triangles using exactly two boundary components, and R the number using all three. The local equality gives e_i=n+t_i. Every tricolored triangle chooses one double-colored vertex from each boundary cycle; because G is simple, the vertex triple determines the triangle. Thus R<=1*1*2=2.

Count incidences of same-boundary edges with triangles. All n boundary edges have multiplicity one, other same-boundary edges two, so 2e_i-n=3t_i+T. Counting cross-edge incidences gives 2e_c=2T+3R. Consequently

2m = 2(e_i+e_c) = 4n + 3R <= 4n+6.

This contradicts m>2n+3. The proof uses all triangle types and does not assume that the mixed triangles use only two colors. In particular it bypasses a global cross-edge realization census entirely.

## 4. Formal arithmetic and scope

[Lean arithmetic](../sims/CompleteQuotient37.lean) checks the length restriction, rainbow product bound and exact triangle-incidence implication. Lean 4.36.0-rc2 b35cb10, local kernel PASS: triple_lengths, rainbow_bound, no_high_surplus, standard axioms only (propext, Classical.choice, Quot.sound as reported); no sorryAx. The finite Python enumeration and analytic graph-to-local-constraint bridge are not claimed to be fully formalized.

This establishes the complete-quotient three-boundary higher-edge case. The verified Liu–Zhang original sharpness answer and its count are unchanged. Independent nonauthor review and scoped priority for this companion remain pending. The four-boundary regime below order 20 is a distinct unresolved case.
