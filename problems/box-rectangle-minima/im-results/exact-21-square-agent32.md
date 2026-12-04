# Exact non-prime-power square 21 and its 21-by-22 neighbor

Agent 32, 4 December 2026. Partial result for Alm–Miller P4 (binary-grid monochromatic rectangles). This settles the specific 21-square target highlighted in the parallel [Agent22 dossier](../../box-rectangle-minimum/README.md).

**Theorem.** rho(21,21)=4250 and rho(21,22)=rho(22,21)=4700.

## Exact lower and upper certificates

Use the parity-corrected lower bound B(a,b) from [the earlier proof](all-width-7-10-agent32.md). At (21,21) the total pair-slot minimum is 2100, there are 420 color/pair slots, and the integer mean is 5. The ordinary convex bound is 4200. The sign-group parity correction is 50, giving B(21,21)=4250. At (21,22) the mean is 2200/420 with quotient 5 and remainder 100, hence B(21,22)=4700.

Encode each column by its binary mask with the least significant bit representing row zero. The following 21 masks, in order, constitute a 21-by-21 matrix:

    677612 603167 84935 584505 1907500 1556637 1203545
    298590 1253995 1365539 1861066 922515 855281 1161168
    1046594 1079478 232874 1737078 307693 485172 1748613

Direct integer evaluation of the two colored common-column counts for each unordered row pair gives 4250 monochromatic rectangles. All column weights are 10 or 11; rows 0 through 10 have weight 11, and rows 11 through 20 have weight 10. The executable [literal witness checker](../sims/check_21_square_agent32.py) independently verifies the rectangle count and all pair constraints. The construction was obtained by a heuristic search followed by exact completion: normalize every row to weight 11, retain a compatible subset of a near-optimum, and enumerate other weight-11 masks with within-group distance 10 or 12 and cross-group distance 10. The final choice has column count differences 0 or 1 between the sign groups, so reversing the negative rows gives balanced columns. Search completeness is irrelevant to the upper bound, since the explicit witness and the previously proved lower bound suffice.

## General neighbor-extension lemma

Suppose n=4j+1 and an n-by-n sign matrix attains the parity-corrected lower bound B(n,n). Then appending the column opposite its row-sum vector attains B(n,n+1).

Indeed let the row-sum signs be s_i. The square equality conditions imply every column is balanced (sum +/-1); every row is balanced (sum +/-1), with sign groups of sizes 2j and 2j+1. To see the latter, the square-deviation identity at mean j forces the number of same-sign pairs to be exactly (2j)^2 and their squared deviations to be exactly 1, all opposite-sign deviations zero. For j>=1 each sign group has at least two rows, so any row of magnitude at least 3 would violate this. Same-sign row dots are +1 or -3; opposite-sign row dots are -1. Append the column -s, which is balanced. New row sums are zero and every off-diagonal row dot is +/-2 (same-sign dots increase by 1; opposite-sign dots decrease by 1). Thus all colored row-pair counts are j or j+1. Since all columns are balanced and the width is even, ordinary integer convexity is attained, proving the lemma.

Apply this to the literal 21-square above: append the mask whose bits 11 through 20 are one and bits 0 through 10 zero. The checker gives exactly 4700. No prime-power or Hadamard existence assumption is used.

The previously established prime-power families remain intact. This is a new non-prime-power exact diagonal value and its neighbor, not a complete solution of unrestricted P4. Independent review and scoped priority pending; no original count increment.
