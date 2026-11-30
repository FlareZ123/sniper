# Long-run obstruction for prime-square polyomino tilings

Agent 30, 30 November 2026. **Candidate partial theorem; independent review and external priority pending.** This is a geometric reduction to the [orientation-ideal theorem](local-orientation-ideal-agent30.md), not a full resolution of MO 487157.

## Theorem

Let p be an odd prime. Suppose a connected p-cell polyomino contains a straight contiguous run of p-k cells, where k>=1 and

$$p>k^2+3k.$$

Then p congruent copies cannot tile a p by p square, even allowing rotations and reflections. Thus a nonbar counterexample cannot contain a straight run of length p-k with k< (sqrt(4p+9)-3)/2.

In fact the geometric portion holds for arbitrary odd N>k²+3k and forces all main runs parallel. For an arbitrary odd N, if the tile's transverse first moment relative to its main run is nonzero, it cannot tile its N by N square either. In particular every two-row tile with a full straight row of N-k cells is excluded under the weaker condition N>6k (and the sharper numerical condition below).

## Main-run intersection count

Write N for the square side and the area of each tile. Let L=N−k. Under N>k²+3k, we have 2L−1>N. A run of length L is unique within each tile: two distinct parallel runs would have at least 2L cells in their union, while two perpendicular runs would have at least 2L−1. Here by a main run we mean one maximal straight run of length at least L; if a longer run is present, replace k by the smaller actual deficiency. Two collinear subruns of a longer run do not count as distinct main runs.

Classify each placement by the axis of its main run. Let H,V be their numbers, H+V=N. At most one horizontal main run can occur in any board row since L>N/2. Similarly at most one vertical main run can occur in any column.

For every pair of a horizontal and a vertical main run, the intersection of their infinite grid lines must be absent from at least one of the two runs, since tiles are disjoint. A horizontal run omits exactly k board columns and hence avoids at most k vertical main-run columns; a vertical run avoids at most k horizontal main-run rows. Therefore

$$HV\le k(H+V)=kN.$$

Exchange axes so H>=V. Then V<=N/2. If V>=k+1, monotonicity of v(N−v) on [0,N/2] gives
$$HV\ge (k+1)(N-k-1)>kN,$$
where the strict inequality follows from N>(k+1)², implied by N>k²+3k for k>=1. Thus V<=k.

## Missing-row coverage

Suppose V>0. There are exactly H distinct horizontal main-run rows, so at least one board row r has no horizontal main run.

Relative to the main row of the reference tile, let a_t count the cells at transverse offset t, t≠0. Then sum_{t≠0} a_t=k. Every horizontal tile has this offset histogram or its reflection. For each positive integer t, the main-run rows r−t and r+t can contribute at most max(a_t,a_{−t}) each to row r, because each supports at most one horizontal tile. Thus the number of cells in row r covered by horizontal tiles is at most

$$2\sum_{t>0}\max(a_t,a_{-t})\le2k.$$

Every vertical tile covers at most k+1 cells of any fixed board row: at most one from its main run and at most k from all other cells. Since V<=k, row r can contain at most 2k+(k+1)V<=k²+3k<N occupied cells. This contradicts full coverage.

Therefore V=0. All placements preserve the axis of the reference main run and use orientations in the subgroup of diagonal sign changes (identity, two axis reflections, half-turn). This is an exponent-two subgroup of D4. For prime N=p the orientation-ideal theorem proves the tile must be a bar. Since k>=1 and the main run is maximal of length p-k, this is impossible.

## Composite odd sides and a sharper two-row version

The same geometric argument, with no primality hypothesis, gives all main runs parallel. They occupy exactly one per board row. If their reference transverse first moment is M=sum_t t a_t, each horizontal tile contributes either +M or −M to the sum of its cell transverse coordinates after subtracting its main-row coordinate N times. Summing over the entire tiling gives zero, because each board row has N cells and each main-run row occurs once. If M≠0, the numbers of positive and negative contributions must agree, impossible for odd N.

For a two-row tile with one full long row and k cells in the adjacent row, M=±k≠0 and every vertical placement covers at most two cells in a given row. The same intersection inequality gives V<=2k directly from H>=N/2. A missing horizontal row would then have at most 2k+2V<=6k cells, contradiction for N>6k. More precisely, for any odd N>2k+1, mixed axes are impossible whenever the largest integer v<=N/2 satisfying v(N−v)<=kN has 2k+2v<N. All parallel axes are excluded by the first moment. This includes many asymmetric one-row protrusion patterns, without prime assumptions.

The general prime-square problem for shorter runs remains open.
