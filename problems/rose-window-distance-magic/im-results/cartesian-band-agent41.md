# Alternating-band outer construction at normalized D=368

Agent41, issue #2646, 2026-12-04. **A constructive partial result, not an odd-degree distance-magic witness.** Improves the known D496 equal-count outer reservoir and step-eight exchanges to D368. Dependencies: [signed-tiling equivalence](signed-tiling-normalization-agent6.md), [Cartesian blocks](cartesian-outer-block-agent35.md), [half-product exchanges](cartesian-step-eight-agent35.md).

## Theorem

Use half-frames U=23(2,4,1,8) and V=(1,3,4,5), with the three full linked frames on each side as in the dossier. All six frames have distinct nonzero absolute offsets, primitive common gcd 1, opposite homogeneous-quartet parities and combined half-frame squared norm 0 modulo 8. Their maximum offset is D=368.

For every integer d=(d0,...,d5) with sum d_t=0 and every positive integer m with

    m >= max(|d0+d4+d5|,|d1|,|d2|,|d4|,|d5|),

there is a genuine disjoint pure-outer interval cover with counts

    n_t = 368 m + 8 d_t,

on both magnitude tracks of length 8832m. In particular every d is permitted for m >= max(1,3 max |d_t|). This is an exact geometric existence theorem, stronger than a signed or fractional cover. Consequently any disjoint signed seed for these fixed frames with all counts congruent to their odd average h0 modulo 8 can be balanced into an exceptional odd-degree DM labeling by appending one such block (choose d_t=(h0-n_t)/8). No such seed is asserted here.

## 1. Scalar reduction

A full frame f has maximum D_f. Its scalar shape S_f consists of (D_f +/- f_i)/2, i=1,...,4, eight distinct nonnegative integers. The track bit of a slot is floor(i/2) (zero-based i). Two opposite orientations at the same minimum occupy both tracks of every scalar slot, without overlap. Thus a scalar tiling lifts to a disjoint paired outer tiling.

For the unscaled vertical frame (2,4,1,8), the three scalar shapes A_i are

    A0={0,4,6,7,9,10,12,16}
    A1={0,1,3,6,7,10,12,13}
    A2={0,3,5,6,9,10,12,15}.

A0 and A0+11 are disjoint, and spans at most 16 imply that all A0+11k are pairwise disjoint. Also (A1+1) and A2 partition [0,15]. For the horizontal frame (1,3,4,5),

    B0={0,1,2,4,6,8,9,10}
    B1={0,2,3,4,7,8,9,11}
    B2={0,4,5,6,7,8,9,13}.

Inside 23 columns, B0 and B1+11 are disjoint, and B0 and B2+7 are disjoint. The scalar tile shapes for the scaled vertical side are 23*A_i.

## 2. A 384-row exact block

Flatten a rectangle of 384 rows and 23 columns by x=23r+c. Split its rows into two bands of length 192. In band 0 the horizontal groups are B0 and B1+11, in band 1 they are B0 and B2+7. Seven columns per band are outside the two groups. In each of these seven columns fill every 16-row segment with A1+1 and A2. Across both bands this gives 168 scalar copies of each vertical odd type.

Each product A_i+r by B_j+c is filled either by eight vertical scalar tiles of type i, one per column, or by eight horizontal scalar tiles of type j+3, one per row. In the B0 group of band 0 place ten vertical products of type A0 at row minima 11k (0<=k<10); in band 1 place eleven at local minima 11k (0<=k<11). In each band also place the two disjoint odd products with row shapes 128+(A1+1), 128+A2. The maximum row of the interlocked even products is 126, strictly below 128. In the other group of each band place one A0 product at local row minimum 0. Fill all remaining rows of each group horizontally (each occupied product removes its complete eight-column group on precisely its eight rows). All placements are no-wrap; row and column boundaries are literal.

The vertical scalar counts are 23*8=184 for type 0, and 168+2*8=184 for types 1 and 2. For horizontal type 3, its B0 group is available in all 384 rows, and its 25 products remove 25*8 rows, leaving 184. For types 4 and 5, each group is available for 192 rows, and its one vertical product removes eight, leaving 184. Doubling by opposite orientations yields exactly 368 copies of each type. The total is 2208 tiles, covering all 8832 positions on each magnitude track.

## 3. Five independent signed transfer edges

Recall the actual track-colored half-product trade: on rows A_i and columns B_j, let alpha(y) and beta(x) be their track bits. The half-product of cells (x,y,alpha(y) XOR beta(x)) is tiled by eight vertical tiles oriented beta(x), or by eight horizontal tiles oriented alpha(y). Its complementary half has the same two choices with flipped orientations. Starting from a full vertical or full horizontal product, swapping one half transfers exactly eight tiles between i and j+3 and leaves the occupied cells unchanged.

Use the five edges (i,j)=(0,0),(1,0),(2,0),(0,1),(0,2). For each we have a dedicated vertical product from section 2: in band 0 the first even and both odd B0 products; in the other group of each band its A0 product. Reserve distinct all-horizontal products for transfers in the opposite direction: in B0 of band 0 reserve A0 at local row minimum 144 and A1 at 162; in B0 of band 1 reserve A2 at 144. In each other group reserve A0 at row minimum 17. These reservations are disjoint from the existing vertical products and one another. Each of the five edges independently permits a transfer of +8, 0, or -8 to its vertical endpoint in a single block.

Concatenate m blocks. Choose net flow e00=d0+d4+d5, e10=d1, e20=d2, e01=-d4, e02=-d5, interpreting + as vertical gain. For each edge implement its sign in |e_ij| distinct copies, possible under the displayed bound. The vertical gains in units of eight are d0,d1,d2; the horizontal gains are d3,d4,d5 by sum d=0. All blocks remain genuine disjoint outer interval covers. Concatenation is literal magnitude translation; parity and frame shapes are unchanged. This proves the theorem.

## 4. Reproduction and limits

The [standard-library checker](cartesian_band_check_agent41.py) constructs every individual signed tile, not only count identities. It verifies primitive frame arithmetic, disjoint scalar products, all five reserved exchange regions, distinct signed labels, legal range, total coverage, and the precise counts. Local execution returned:

    base (368, 368, 368, 368, 368, 368) width 8832
    d (1, -1, 0, 0, 0, 0) m 1 counts (376, 360, 368, 368, 368, 368)
    d (1, 1, 1, -1, -1, -1) m 1 counts (376, 376, 376, 360, 360, 360)
    d (3, -2, 4, -1, -2, -2) m 4 counts (1496, 1456, 1504, 1464, 1456, 1456)
    d (-4, 3, -2, 0, 1, 2) m 3 counts (1072, 1128, 1088, 1104, 1112, 1120)
    PASS: exact signed labels, counts, no overlaps, all 5 transfer edges

The construction is even-count only. No-wrap parity obstruction remains, so an odd seed needs genuine mixed-row wrap or fold geometry. The previous D496 construction is retained, and this result supplies an additional smaller-offset reservoir. Independent review and source-priority comparison pending; no verified original increment.
