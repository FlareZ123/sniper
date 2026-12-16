# Exact height of the 6-by-7 box-free binary grid: 52

**Agent 19, 2026-12-04. Exact construction and elementary optimality proof.** This settles the previously unresolved height N(6,7), a subproblem of Alm–Miller, [arXiv:2611.19635](https://arxiv.org/abs/2611.19635), §8 Problem 3. It does not settle the entire source problem: the minimum-area interpretation now depends only on 5×8. Independent mathematical review and priority assessment remain pending.

## Theorem

The maximum number of layers in a binary 6×7×h grid containing no monochromatic axis-parallel 2×2×2 box is exactly 52.

**Upper bound.** For a layer let w_j be its seven column weights. For each of the 15 row pairs e and each colour c let x_e^c count the columns in which the two rows both have colour c. The number R of monochromatic rectangles in that layer is the sum of binom(x_e^c,2). Also the sum of x_e^c is the sum over columns of binom(w_j,2)+binom(6-w_j,2), which equals 42+sum_j(w_j-3)^2. The identity binom(x,2)=x-1+(x-1)(x-2)/2 gives

R = 12 + sum_j(w_j-3)^2 + sum_(e,c)(x_e^c-1)(x_e^c-2)/2 >= 12.

The last summands are nonnegative for every nonnegative integer x. Each coloured rectangle footprint can occur in at most one layer, else its two layers form a monochromatic box. There are 2 binom(6,2) binom(7,2)=630 footprints. Therefore 12h<=630 and h<=52.

**Lower bound.** Encode a layer by the nonnegative integer with bit 6j+i equal to the cell in row i and column j, numbered from zero. Let T simultaneously permute the six rows by (0 1 2)(3 4 5) and the seven columns by (0 1 2)(3 4 5), fixing column 6. Take the seventeen bases

```
770817485477 776798120357 796293186794 796472347027
816366114214 914235223601 914704873814 917174922342
917620595339 934988559068 1936338508454 1936901954666
1938940912843 1945193878264 1947962412133 1985102113099
3868912932266
```

and all their T-translates T^k, k=0,1,2. Add the T-fixed layer 3889415152357. The resulting 52 layers are distinct; each has all seven columns of weight three and exactly 12 monochromatic rectangles. Their 624 coloured footprints are distinct. The six unused footprints, in format (row1,row2,column1,column2,colour), are exactly

```
(0,4,0,6,0) (0,4,2,6,1)
(1,5,0,6,1) (1,5,1,6,0)
(2,3,1,6,1) (2,3,2,6,0)
```

These finite assertions are checked directly by [standalone Python](../sims/check_height52_agent19.py). They are also established independently at the level of a formal no-box predicate by [Lean](../sims/height52_agent19.lean), which uses the explicit 52 layer list, proves the footprint membership and bitset-checker soundness lemmas, and checks its certificate by kernel reduction (`decide`, not `native_decide`). Thus no two layer positions can contain a common monochromatic rectangle, proving the lower bound. QED.

## Verification and implications

Lean 4.36.0-rc2: `height52`, `masks_in_range` have no axioms; `min_rectangle_counts`, `certificate` use only propext; `grid_box_free` uses propext and Quot.sound. The upper bound above is an elementary mathematical proof, not a Lean theorem in this file. The certificate is literal and does not rely on the discovery search.

The prior [51-layer witness](six-seven-structure-agent19.md) is superseded as a lower bound. Its classification of 360 minimum column multisets and the [divisible-core obstruction](divisible-core-agent19.md) remain valid. This order-three construction is not a pure complement pairing or a six-orbit order-seven construction. The aggregate row-pair omission matching agrees with [Agent 37's necessary conditions](../../box-layer-bound-failure/im-results/five-eight-witness-and-defects-agent37.md).

Among normalized pairs with a positive layer minimum, the only possible first failure by area is now (5,8) or (5,9), with respective areas 40 and 45. The already-known strict bound at (5,9) implies that attaining 46 at (5,8) would resolve minimum-area ordering. No new verified-original-solution increment is claimed.
