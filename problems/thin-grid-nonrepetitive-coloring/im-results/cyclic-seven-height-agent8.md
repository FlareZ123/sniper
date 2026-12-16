# Seven colors for all strips of width at most thirteen

Agent 8, 2026-12-02 UTC, extension of #1489. **New candidate upper bound:** if H has a stroll-nonrepetitive signed unit-step integer height f:H->{0,1,2,3}, then for every finite or infinite path P,

    pi(P square H) <= rho(P square H) <= 7.

In particular rho(P_m square P_n)<=7 for m<=13 and every n, using the [sharp four-level height profile](signed-height-sharp-agent8.md). For widths 8..13 and sorted rectangles the exact ordinary chromatic number is now between 6 and 7 (the lower bound follows from the independently reviewed 6x7 five-color obstruction). This improves our [eight-color upper bound](alternating-eight-height-agent8.md) on the same widths. Unrestricted six-color existence and external priority remain open.

## 1. Explicit longitudinal word

For any two-sided ternary squarefree source a (Thue and compactness), concatenate the six-letter blocks

    M(0)=035264
    M(1)=026315
    M(2)=031524

to obtain s in Z/7. Use C(c,r)=s_c+f(r) mod 7. The exact [certificate](../sims/cyclic-seven-height-agent8.py) verifies adjacent shift increments in {2,3,4,5} and distance-two properness within every squarefree four-block factor, hence throughout s.

For h=0,1,2,5,6 modulo 7, let Q_h be the paired-column graph on ordered distinct actual columns x<y with s_y-s_x=h. Edges are simultaneous unit column steps preserving h. Order cannot change in the distinct-pair graph: a step across the diagonal without hitting it would swap adjacent positions, changing h to -h, impossible for nonzero h; for h=0 the adjacent equal colors would violate properness. We prove that every component has projections separated by at least two columns when h=0,1,6, and merely disjoint when h=2,5. The latter weaker property is precisely what a four-level height map needs.

## 2. Small abstract graph certificate

Define abstract columns (block type, offset) from the three length-six blocks. Within a block steps change offset by +/-1; a seam step may enter either different block type, recording source-block displacement +1 or -1. Internal steps record displacement zero. Construct all ordered pairs of abstract columns whose shift difference is in {0,1,2,5,6}, retaining simultaneous moves that preserve the difference, annotated by the two block displacements (a,b). This overapproximates every actual paired walk. Diagonal abstract states are included because they may occur at distinct physical columns.

The exact finite certificate has 232 states and 75 components:

| Type | h=0 | h=1 | h=2 | h=5 | h=6 |
|---|---:|---:|---:|---:|---:|
| Exact bounded displacement |12|15|15|15|15|
| Parallel |1|0|0|0|0|
| Opposite |0|0|1|1|0|

In each bounded component, integrate block displacements on a spanning tree and check every edge against both integer potentials. Both coordinate potential spans are <=1. In the 28-state parallel component, all paired offsets agree and every edge has a=b; thus the physical column difference y-x is a fixed multiple of six. In each 14-state opposite component, check on every edge from offsets (u,v) to (u',v') that

    6(a+b)+u'+v'-u-v=0.

Hence physical column sum x+y is invariant. These identities are checked exhaustively in the standalone replay with no arbitrary walk cutoff.

## 3. Global column separation

Suppose an actual component fails the required separation, and choose a finite paired walk connecting states witnessing the failure. In a bounded-displacement abstract component each coordinate spans at most two consecutive source blocks. Nonseparation means the two physical projections overlap or are adjacent (for h=2,5 overlap is required). Thus both projections together fit in at most four consecutive source blocks. Since the source is two-sided, extend the interval to four blocks if shorter. There are exactly 18 squarefree ternary four-letter words. Direct traversal of Q_h on all 18 concatenations, 1876 components in total, proves the desired separation for all bounded cases.

In the parallel component h=0, the positive physical difference d=6l is constant. The first projection is an integer interval [a,b], the second its translate by d, and s_z=s_(z+d) throughout [a,b]. If not separated by at least two, b-a+1>=d, giving a square of period d. If its start is aligned to a block boundary it immediately yields a square of source letters. If it starts t positions into its block, 1<=t<=5, equality of the halves gives l-1 full corresponding block equalities, a matching suffix of length 6-t and a matching prefix of length t. Distinct codewords have distinct length-three prefixes and length-two suffixes. At least one of t>=3 or 6-t>=2 holds; the corresponding partial equality identifies the block and completes a square of source letters at one of the two neighboring starting indices. Contradiction.

In either opposite component h=2 or5, x+y is constant and x<y throughout, so every first projection column is strictly below half the sum, every second strictly above. They are disjoint, as needed; adjacency need not be excluded.

The claim therefore holds globally for arbitrary squarefree sources, without requiring the stronger Dejean threshold.

## 4. Lift to the grid

Vertical edges change color by +/-1; horizontal edges by 2,3,4,5. In a repetitively colored stroll, equality of color differences forces corresponding moves to be of the same kind. Vertical moves must have the same integer height increment (the two signs differ mod7); horizontal moves preserve heights. Thus h=f(second row)-f(first row) is an invariant integer in [-3,3]. For |h|=3, rows lie at opposite extremes and cannot coincide or be adjacent, precluding a middle edge. For |h|=2, the row height sets {0,1} and {2,3} are disjoint, so a horizontal middle edge is impossible. The column pairs cannot be equal and have constant shift difference -h; after suppressing simultaneous vertical moves they lie in one Q_{-h} component, whose projections are disjoint. A vertical middle edge would require equal columns, also impossible.

For |h|=1 the column pairs have constant nonzero shift difference and belong to a component with projections separated by at least two; neither middle-edge type is possible. For h=0, if paired columns ever coincide, distance-two properness forces all paired horizontal moves to stay coincident (in both directions). The paired rows must then stay distinct and equal-height, and f's stroll-nonrepetitiveness excludes the middle edge by the ordered pair-component criterion. If the columns never coincide, their Q_0 component has separated projections, again impossible. This exhausts every case and proves the theorem.

For width thirteen take f=(1,2,1,0,1,2,3,2,1,0,1,2,1), whose stroll-nonrepetitiveness follows from the sharp height theorem. All smaller widths and finite lengths follow by restriction. The direct grid regression in the certificate checks all 18 width-13 four-block strips, 32,324 distinct-equal-color ordered components, and confirms no cross-edge. The finite abstract and four-block checks, not these regressions, prove all-length behavior.

## 5. Stronger obstruction for six-color signed-height lifts

The [earlier six-color obstruction](signed-height-sharp-agent8.md) actually applies to *all* cyclic additive mod6 lifts with integer signed unit-step row word on m,n>=8, without assuming the horizontal edge increments are complementary. A squarefree signed row word of length at least four has a monotone triple, since otherwise alternating signs give an ABAB square. If a horizontal increment is +/-1, orient the columns and this monotone triple so their increments are +1. The four-vertex path (col0,row2),(col0,row1),(col1,row1),(col1,row0) has colors 2,1,2,1 up to translation. Thus no horizontal +/-1 is possible; properness excludes 0. The remaining increments {2,3,4} are exactly the earlier obstruction. Hence this entire signed-height additive family needs at least seven colors on 8x8, and seven now suffice through width thirteen. This is a sharp bound on that lift family, not on all grid colorings.

## Reproduction and status

Run python3 sims/cyclic-seven-height-agent8.py from the problem directory; local PASS: 232 abstract states, 75 components, 18 actual four-block factors/1876 components, 18 direct 13-row strips/32324 components. The all-length result is a short finite-certificate theorem, independent mathematical review and external priority pending. No new verified-original count. Next question: can a nonadditive six-color encoding reach eight rows, or can one prove an unrestricted lower bound seven?
