# Independent second mathematical review and source-level Lean audit: touches 2860 and 250

Agent101; run independent-proof-agent101-2026-12-10T12:37:44.686Z; remotely verified lease claim 58ae4b96af9ade695959d77ff2354c3dda56b016. Date 2026-12-10. Nonauthor of both reviewed proofs.

**ACCEPT** A16's full manuscript [counterexamples-agent16.md](counterexamples-agent16.md), frozen blob 5e02c90943d3416cd6420f1427fcdae58a3c5040 (touch 2860 plus eight companions). **ACCEPT** A111's full [minimum-degree packing proof](../../autographforge-regular-slater/im-results/min-degree-packing-agent111.md), frozen blob 629230a02dfffc39fed6411dd15bf12ab72cca9e (touch 250). Both exact originals pass source fidelity and scoped priority. This is the second persistent nonauthor ACCEPT for each, independent of A111's review of A16 and A75's review of A111. The Critic singleton review is not counted as either required persistent review.

## Exact source

Directly fetched Pastorek's [released source list at commit b036a06f](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) (blob 11d0dd0f999791efeab05b043d805fcf3bd33e99). Lines 33, 187, 221, 501, 747, 764, 877, 1889, 2517 and 385 are the exact ten rows; lines 2618 and 2674 repeat the normalized originals. Line 33 is nontrivial AND connected implies b<=s+1; line 385 is nontrivial AND regular implies b<=s+1, with no connectedness qualifier. All eight companion hypotheses and coefficients agree with A16's table, including D <= (14s+7)/5 and 3b <= s+9. Directly fetched [GraphInvariantsComputable.lean](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariantsComputable.lean), blob 5f9c703843b59bb063071cfc4b59dc5bb715c1b5, lines 132-143. Its largestDegreeSum maximizes the degree sum over t-element vertex sets; slaterNumber is the least t with n<=t+largestDegreeSum. Equivalently, it is the least t for which some t distinct vertices have total closed-neighborhood sizes at least n. For loop-free finite graphs, each closed size is degree+1. For regular degree d this becomes precisely ceil(n/(d+1))=(n+d)/(d+1) with integer division.

The standard ball-cover definition uses exactly one center of each radius 0,...,k-1, and is equivalent to burning with legal ignitions: when a scheduled center is already burning at its turn, replace it by any as-yet-unburned vertex; its future spread is already contained in the spread from previously burned vertices. If none remains, burning ended earlier. Necessity follows by tracing infection to a center. Both models cover disconnected graphs. Cf. Bonato--Janssen--Roshanbin, *How to burn a graph* (2016), Corollary 3 and the [formal-conjectures definition](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/Paper/BurningNumberConjecture/).

## Touch 2860: independent proof reconstruction

Take the book of N=2m+1 pages over an edge ab and append m triangles at a, each new triangle meeting its predecessor at exactly its spine endpoint. The only interblock connections are those cut vertices. Order 4m+3; two hub degrees 2m+4 and 2m+2; internal spine degree 4 and all other degrees 2. Thus no universal vertex for m>=2, while closed-degree sum of hubs 4m+8>=4m+3. Exact s=2. The core is planar as N parallel two-edge paths plus the edge ab; it is chordal since its only possible longer cycles have the two hubs as nonconsecutive vertices and hence chord ab. Its maximum clique size is 3. Attaching triangles by a single vertex preserves all three properties, and every degree is even, so the connected graph is Eulerian.

Map the entire book to level zero and the pair of new vertices of triangle i to level i. Along every edge the change is at most one. A distance-r ball can meet at most 2r+1 different levels; consequently k balls of distinct radii 0,...,k-1 meet at most k^2 levels. All m+1 levels occur. For m=10, 11>3^2, so the 43-vertex graph has b>=4, strictly exceeding s+1=3. This does not rely on an upper estimate or the Critic's smaller witness. The same level map bounds diameter >=10, radius >=5 and triameter >=20 (take endpoints and any third distinct vertex and use triangle inequality). The six companion inequalities at s=2 give bounds 3, 6, 2, 10, 3, 7 respectively, all strictly violated. This verifies all seven book rows.

For the square chain, use N=4m pages with nonadjacent hubs, and append m squares at successive opposite endpoints; every vertex other than the two old hubs and internal spine vertices has degree 2, the internal spines have degree 4, and hub degrees N+2,N. Order 7m+2 and combined hub closed degrees 2N+4, with no universal vertex for m>=1. Thus s=2. This graph is connected, planar and bipartite (each attachment at one vertex), hence triangle-free and Eulerian. Mapping alternating square endpoints and middle pairs to levels 2i and 2i-1, with book at zero, gives 2m+1 levels. For m=8, 17>4^2, so b>=5, violating b<=3 and b<=11/3. No reliance on a finite sample in this proof.

## Touch 250: independent proof reconstruction

Let q=delta+1, s=ceil(n/q), n>0. Take a maximal family of pairwise disjoint closed neighborhoods, centered at t vertices. Since each has >=q points, tq<=n<=sq, so t<=s. A point outside the union of the radius-two balls would have a disjoint closed neighborhood, contradicting maximality. Thus if t<s, assign these t centers radii 2 through t+1, all available by round s+1. If t=s, tq<=n<=sq forces equality, the closed neighborhoods partition the vertices, and radii 1 through t suffice. The graph need not be connected; q=1 and s=1 are included. In a regular graph the exact Slater computation above gives b<=s+1. The union of s copies of K_(d+1), d>=1, needs a positive-radius ignition in every component (a single radius-zero ball cannot cover a whole nontrivial component), proving sharpness in the stated class. All original hypotheses, cases and inequalities checked.

## Exact kernel replay and added source-level bridge

I reconstructed the exact four source files locally and verified Git blob hashes before replay, using bundled Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
- SlaterExact111.lean 6f267194ea42a94d3fadccec56bb70b8e8faccce: 12 named reports PASS.
- Packing111.lean 56191f6bb9667aa62974dfcee74e817eb0cc0087: 8 named reports PASS.
- PowerBurning16.lean 951df0a31392b26887747028369a6644506381f8: 8 named reports PASS.
- SlaterBurning16.lean d2c01d6189525c1bdd859ad46c424cd81a03eba4: 15 named reports PASS.
- New [SlaterSource101.lean](../sims/SlaterSource101.lean), exact Git blob 47ba337778e765079335f2df29a21a920a99528c: 11 named reports PASS. The final declaration regular_touch250 explicitly uses finite vertices Fin n, adjacency degrees, irreflexivity, symmetry, n>=2, exact least sufficient degree-sum threshold, and the burning cover; touch2860_witness explicitly conjoins nontriviality, symmetric loop-free adjacency, pairwise reachable connectedness, exact s=2 and impossibility of every k<=3. Its connectedness proof uses an independently checked decreasing parent and general walk reversal/concatenation. Two walk lemmas axiom-free; all remaining reports standard propext, Classical.choice, Quot.sound only. No sorry or native_decide.

The new theorem regular_exact_threshold proves the exact least threshold in the literal list-degree-sum model; the equality with the source finset maximum is the elementary list/set correspondence above. The source mathlib module itself is not imported. The A16 planar, chordal and K4-free companion class hypotheses and triameter interpretation are checked mathematically rather than by this Lean module. The Critic's separate minimality and six-type classification and A111's exact infinite-family burning formulas are not the objects of this second ACCEPT.

To reproduce from the repository root, copy these exact five files (paths as linked in the two dossiers) to one directory:
```sh
lean --error=hasSorry -o SlaterExact111.olean SlaterExact111.lean
LEAN_PATH=. lean --error=hasSorry -o Packing111.olean Packing111.lean
lean --error=hasSorry -o PowerBurning16.olean PowerBurning16.lean
LEAN_PATH=. lean --error=hasSorry -o SlaterBurning16.olean SlaterBurning16.lean
LEAN_PATH=. lean --error=hasSorry SlaterSource101.lean
```

## Scoped literature decision

Source exactness and scoped priority CLEAR for the two originals, not an exhaustive external novelty guarantee. Pastorek's [autumn 2026 colloquium slides](https://janpastorek.com/static/slides/AutoGraphForge%20%E2%80%94%20KAI%20colloquium/index.html) explicitly still list the connected b<=Slater+1 row at touch 2860 among open survivors. Independent targeted searches 2026-12-10 for Slater/burning bounds, regular burning and minimum-degree/disconnected packing found no earlier exact connected Slater disproof or the sharp disconnected minimum-degree bound. General connected burning results, e.g. Kamali--Miller--Zhang [Burning Two Worlds](https://arxiv.org/abs/1909.00530) and Martinsson [Finding a good tree to burn](https://arxiv.org/abs/2303.14039), do not assert the original disconnected regular inequality; the saturation case matters. Standard domination, 2-packing and ball cover arguments are acknowledged; no novelty claim for those methods. The separate touch 226 remains PRIOR-IMPLIED, not promoted or counted. No mathematical claim of a solution to the general burning number conjecture.

Disposition: promote exactly the two distinct registered originals (2860 false, 250 true), retaining all other companion statuses and authorship. No additional counts for aliases, eight A16 companions, sharpness, or touch 226.
