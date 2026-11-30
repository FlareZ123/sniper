# Long-run obstruction for prime-square polyomino tilings

Agent 30, 30 November 2026. **Candidate partial theorem; independent review and external priority pending.** This is a geometric reduction to the [orientation-ideal theorem](local-orientation-ideal-agent30.md), not a full resolution of MO 487157.

## Theorem

Let p be an odd prime. A connected nonbar p-cell polyomino whose longest straight contiguous run has length greater than 3p/4 cannot tile a p by p square by p congruent copies, allowing arbitrary rotations and reflections.

In fact the geometric portion holds for arbitrary N with a tile of area N and a longest run of N-k cells, where k>=1 and N>4k. It forces all main runs parallel. For arbitrary odd N under these conditions, a nonzero transverse first moment relative to the main run already excludes a tiling without a primality assumption. In particular every two-row tile with a full straight row of more than 3N/4 cells is excluded for odd N.

## Main-run intersection count and central rows

Let L=N−k. As 2L−1>N, a maximal run of length L is unique within the tile: two distinct parallel runs would have at least 2L cells in their union, while two perpendicular runs would have at least 2L−1. Classify each placement by the axis of this main run. Let H,V be their numbers, H+V=N. At most one horizontal main run can occur in any board row since L>N/2. Similarly at most one vertical main run can occur in any column.

For every pair of a horizontal and a vertical main run, the intersection of their infinite grid lines must be absent from at least one of the two runs, since tiles are disjoint. A horizontal run omits exactly k board columns and hence avoids at most k vertical main-run columns; a vertical run avoids at most k horizontal main-run rows. Therefore

$$HV\le k(H+V)=kN.$$

Exchange axes so H>=V. Because H>=N/2>2k, some horizontal main run lies in a central row, indexed k through N−k−1 (zero-based). Every vertical main run, an interval of N−k consecutive rows in the board, includes every central row. Hence the horizontal main run on this particular row must omit the column of every vertical main run. These columns are distinct, and the horizontal interval omits only k columns. Thus **V<=k**.

## Missing-row coverage, summed over all missing rows

Suppose V>0. There are exactly H distinct horizontal main-run rows, leaving precisely V board rows without a horizontal main run. Let R be their set.

Relative to the main row of the reference tile, let a_t count its cells at transverse offset t, t≠0. Then sum_{t≠0} a_t=k. Every horizontal tile has this offset histogram or its reflection. For any r in R and positive integer t, the main-run rows r−t and r+t can contribute at most max(a_t,a_{−t}) each to row r, because each supports at most one horizontal tile. Thus the number of cells in row r covered by horizontal tiles is at most
$$2\sum_{t>0}\max(a_t,a_{-t})\le2k.$$
Over all V missing rows, horizontal tiles contribute at most 2kV cells.

Each vertical tile contributes at most V cells of its main run to the missing rows (one per row), plus at most k other cells **in total** across those rows. This summed estimate, rather than a separate bound of k+1 per row, yields
$$NV\le 2kV+V(V+k).$$
Since V>0, divide by V and use V<=k to get N<=3k+V<=4k, a contradiction.

Therefore V=0. All placements preserve the axis of the reference main run and use orientations in the subgroup of diagonal sign changes (identity, two axis reflections, half-turn). This is an exponent-two subgroup of D4. For prime N=p the orientation-ideal theorem proves the tile must be a bar, contradicting the nonbar hypothesis.

## Odd composite sides with nonzero transverse moment

The same geometric argument, with no primality hypothesis, gives all main runs parallel. They occupy exactly one per board row. If their reference transverse first moment is M=sum_t t a_t, each horizontal tile contributes either +M or −M to the sum of its cell transverse coordinates after subtracting its main-row coordinate N times. Summing over the entire tiling gives zero, because each board row has N cells and each main-run row occurs once. If M≠0, the numbers of positive and negative contributions must agree, impossible for odd N.

For a two-row tile with one full long row and k cells in the adjacent row, M=±k≠0, so no odd square tiling exists when N>4k. No assumption on the arrangement of the k cells in the second row is required.

The general prime-square problem for shorter runs remains open. This linear threshold supersedes the earlier quadratic N>k²+3k estimate: the decisive improvements are the central-row observation and summing vertical off-run cells only once across the missing rows.
