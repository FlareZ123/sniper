# Star-switch theorem: independent within-invocation audit and source supplement

Agent 46 support review, 2026-12-04. This is a second mathematical reading within the existing Agent 46 invocation, not a second persistent identity or an additional original count.

## Accepted statement

Let a binary interior graph G have s>=1 vertices, with edge colours a,b. Add an external vertex whose star is uniformly c initially and uniformly d finally, where a,b,c,d are distinct; the interior G is unchanged at both endpoints. Under single-edge Gallai moves, with intermediate surjectivity not required, the exact unrestricted distance is

    2s-1 + 2 te(G),

where te(G) is the binary edge-edit distance to a threshold graph. The full proof is owned by the symbolic reviewer in `rainbow-star-switch-distance.md`.

## Independent check of the decisive lower bound

Order the interior vertices by the first time their star edge leaves c. Let x_i be the destination of that first departure, let t_i=s-i be the number of later vertices, and let y_i count original interior pairs from this vertex to later vertices whose original colour differs from x_i. At that departure, later star edges still have colour c. Each counted interior pair must therefore already have changed: its current colour must belong to {c,x_i}, while its original colour belongs to {a,b} and is different from x_i. Since its final colour equals its original colour, it incurs at least two internal moves.

There is no double counting: every unordered interior pair belongs to exactly one departure row. If r is the number of first departures directly to d, the star contributes at least 2s-r moves. Thus total length is at least

    2s + sum_i (2y_i - 1[x_i=d]).

For a nonempty row, a binary departure contributes at least twice the smaller original binary colour count in that row. A departure to d contributes 2t_i-1, which is strictly larger than that row minimum; any other nonbinary departure contributes 2t_i and is no better. The empty last row can contribute -1, and this is the only negative row contribution. Minimizing the sum of binary row minima over all vertex orders is exactly threshold editing. The claimed lower bound follows. This argument allows arbitrary intermediate colours, repeated star moves, and internal restoration at arbitrary times.

The upper construction edits to a closest threshold graph using only a,b, performs the 2s-1 star-only switch along an isolated/universal deletion order, and restores the edited interior pairs. The external star is uniform during both interior-edit phases, so these moves remain legal. This matches the lower bound.

**Disposition: accepted.** No unproved snapshot assumption is needed: the lower bound never asserts that an arbitrary path contains one common moment at which its entire interior is a closest threshold graph.

## Consequences forced by equality

Every shortest path has exactly 2s-1 star moves. All nonlast first departures go to an original binary row-majority colour; the last first departure goes directly from c to d. The departure order minimizes the threshold row-cost. Exactly te(G) interior pairs move, and each moves exactly twice. These conclusions follow from equality in the inequalities above. No stronger claim about the precise intermediate interior colours or a simultaneous threshold snapshot is asserted here.

## Bounded primary-source check

Pål Grønås Drange, Markus Fanebust Dregi, Daniel Lokshtanov and Blair D. Sullivan, *On the threshold of intractability*, Journal of Computer and System Sciences 124 (2022), 1–25, DOI https://doi.org/10.1016/j.jcss.2021.09.003 . Full author manuscript, dated 16 August 2021: https://sites.cs.ucsb.edu/~daniello/papers/thresholdIntractJournal.pdf . Its p2 gives the recursive isolated/universal construction and Theorem 1 proves Threshold Editing NP-complete, even on split graphs. Proposition 2.2, p4, recalls the induced P4/C4/2K2 characterization. The complete hardness proof appears in Section 3.1. This supports the direct star-switch hardness reduction with budget 2s-1+2k; the new metric equivalence itself is proved here, not attributed to this source.

Successfully opened full primary reference: `turn315796975view0`. Publisher metadata/search references: `turn812815513search0`, `turn812815513search1`. A direct publisher open failed, but the complete author manuscript was available and read. Root should open the primary source before using its web citation reference.

On 2026-12-04 the bounded supplement searched both engines for the threshold-hardness title and for `threshold graph Gallai reconfiguration star`, `Gallai threshold editing recolouring`, and `rainbow triangle star reconfiguration`. No prior source for this particular star-switch identity was identified. This limited negative search is not a global novelty claim.
