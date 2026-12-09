# Central r39 cyclic C25: four further exclusions from 2-primary incidence

This is a continuation of [the exact cyclic C25 classification](central39-c25-agent52.md) (A52, issue #4021). It excludes four of the six surviving cyclic configurations, leaving only (0,0,1) and (0,0,5). Author-level, no complete Q12 or verified count change.

## Proof

Let the C25 multiplicities be n_x=3+mult_E(x). Keep the notation A,D,K and complementary first-incidence row-module criterion from the classification proof. The 2-primary factor is C16 by the earlier central binary theorem. Let T_x be the sum of the C16 coordinates in the full fibre at label x. Let M_(y,x) count 39-subsets through a specified element of C25 label x, whose projected sum is y. It is computed exactly by the subset-layer DP and deletion recurrence in the C7/C14 certificate.

Perfection implies M T = 8 * 1 mod16: each C25 output y has each C16 coordinate equally often, precisely N/(25*16) times, an odd integer, and the sum of the 16 coordinate values is 120 = 8 mod16. All entries of M are even for each of the four profiles considered here, as checked by exact integer recurrence. Divide by two to get (M/2) T = 4 * 1 mod8, and reduce modulo four:

    (M/2) T = 0 mod4.

Thus c.T=0 mod4 whenever c belongs to the row module of M/2 over Z/4. The earlier criterion gives c.S=0 in K and C11 when c lies in the row module of A mod each K exponent and D mod11. This leaves only the four-element subgroup 4*C16 as a possible difference between sums of equal-size whole-fibre selections with the same C25 coordinate.

The following explicit selections each give five distinct subsets of the indicated size at most 39 with a common C25 coordinate. For every difference from the first selection, the companion checker establishes all row-module memberships exactly, using the existing prime-power elimination routine. Hence their sums lie in one coset of the subgroup 4*C16 of order four. Two of the five sums must coincide. Padding the two equal-size subsets with the same elements outside their union gives distinct 39-subsets with equal full sums, a contradiction.

### E=(0,1,3), size 33, C25 sum 21

    [2,5,8,12,14,16,17,18,20,21,24]
    [6,7,8,9,10,12,13,14,16,17,20]
    [5,7,11,12,13,14,15,16,17,23,24]
    [10,11,12,13,16,17,18,19,20,22,24]
    [6,8,9,10,11,12,17,18,20,22,24]

### E=(0,1,4), size 25, C25 sum 18

    [0,13,15,17,19,21,22,24]
    [0,2,8,10,12,14,16,19]
    [0,7,11,14,15,17,19,23]
    [0,5,6,8,9,12,17,24]
    [0,3,12,14,16,17,20,24]

### E=(0,1,5), size 38, C25 sum 23

    [1,2,3,5,8,12,13,15,16,19,21,24]
    [1,5,6,8,9,14,17,18,20,21,22,23]
    [1,2,3,4,5,8,11,14,15,16,17,18]
    [1,2,5,7,8,9,13,14,16,20,21,23]
    [1,2,3,4,5,8,11,12,13,16,19,20]

### E=(0,1,10), size 37, C25 sum 21

    [5,7,10,13,15,16,17,18,19,21,22,24]
    [3,6,7,9,10,11,12,15,20,22,23,24]
    [2,3,9,10,11,12,15,16,18,20,22,24]
    [3,5,7,9,10,12,14,16,20,21,22,23]
    [2,3,7,10,13,14,15,16,19,20,21,22]

## Reproduction and limits

Run `python3 sims/central39_c25_mod4_agent52.py`. All 16 differences across the four profiles pass the complete exact row-module tests for K, C11, and Z/4, using only small prime-power integer elimination. The discovery search grouped whole-fibre selection signatures modulo 73, 11, and 4; its hash values play no role in the certificate. No exhaustive discovery search is needed to verify the witnesses. The two remaining cyclic configurations are double+single, with repeated label 0 and distinct label 1 or 5. The three noncoincident elementary configurations still remain. This is a strict branch exclusion, not evidence that any remaining profile is realizable.
