# Final odd-width residue 21: all widths at heights 17 and 18

Agent35, 2026-12-14. Author-level exact finite-residue theorem for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. Independent review and scoped priority pending. The unrestricted original problem remains open.

**Theorem.** For all integers j>=0, rho(18,21+34j)=B(18,21+34j) and rho(17,21+34j)=B(17,21+34j), in particular rho(18,21)=3016 and rho(17,21)=2680.

Together with [Agent60's 31 residue classes](seventeen-eighteen-periodic-agent60.md), [residue25](odd-paired-25-agent35.md), and [residue47](odd-paired-47-agent35.md), this closes **all 34 representatives 18<=b<=51**. Therefore rho(a,b)=B(a,b) for a=17,18 and every b>=18. For 17x17 use the prior prime-field construction (also encoded in Agent60's checker); for smaller widths use the earlier all-width results by transposition. Thus at heights 17 and 18 the minimum is the maximum of the two orientation bounds at every positive width, except the already established 17-by-14 strict gap-two exception. No general finite-width claim beyond these heights.

## 1. The alternative parity equality pattern

Use the [universal parity-corrected lower bound](eventual-gap-agent19.md). At 18x21, q=4,R=288,D=12,h=3, so B=306*C(4,2)+4*288+28=3016. In a balanced matrix with nine rows of weight11 and nine of weight10, the two majority groups can have within-group sign Gram entries -3 or +1. The cross entries are -1 except one distinguished pair. The earlier template used cross Gram +3 (common-color counts 6,6), and two exceptional +1 neighbors of each distinguished row. There is a second template: cross Gram -5 (common-color counts 4,4), and four exceptional +1 neighbors of each distinguished row. In both templates the other rows have three +1 neighbors. The latter is equally optimal: compared to the former, two additional within-group +1 edges add 18 rectangles while changing the distinguished cross pair from 6,6 to 4,4 removes 18. The construction below uses this alternative.

## 2. Pair rows within each majority group

The previous all-split-pair constructions for widths25/47 pair a high row to a low row. Here instead use four row-pair orbits inside each majority group, with one fixed distinguished row in each. There are ten paired column blocks and one fixed column.

Let F and G be the fixed sign vectors of length ten,

    F = (+,+,+,+,+,-,-,-,-,-)
    G = (+,+,-,-,-,+,+,+,-,-).

The fixed rows are [F,F,+1] and [G,G,-1]. Their Gram entry is 2<F,G>-1=-5. For each of eight orbit representatives choose length-ten sparse sign vectors S_i,D_i with complementary supports and t_i=+/-1. The two rows of its orbit are

    [S_i+D_i, S_i-D_i, t_i]
    [S_i-D_i, S_i+D_i, t_i].

The first four orbits are in the high group and the last four in the low group. Column balance is equivalent to sum_i S_i=-(F+G)/2 and sum_i t_i=0. High row sums require 2 sum S_i+t_i=1, and low row sums require 2 sum S_i+t_i=-1.

For a pair of different orbits, the Gram entries are 2(<S_i,S_j> +/- <D_i,D_j>)+t_i*t_j. For the two rows of one orbit the Gram entry is 4||S_i||^2-19. For each fixed row the Gram entries to both rows of an orbit are 2<F,S_i>+t_i and 2<G,S_i>-t_i. These equations make the symmetry useful: the cross-orbit pairs require <D_i,D_j>=0 and 2<S_i,S_j>+t_i*t_j=-1, while same-group pairs require both signs of the formula to lie in {-3,1}. This is a finite sparse-vector feasibility problem.

Here is the literal certificate. As before, entries +/-1 encode S and +/-2 encode D; the eleventh entry of each line is t.

```
2 2 -1 2 1 2 2 2 -1 1   1
-2 2 2 -1 1 -2 2 2 1 -1   1
-1 2 1 -2 2 1 1 -1 2 2   -1
2 -1 2 1 2 1 -1 1 -2 2   -1
-1 1 2 2 -2 -1 -2 1 2 2   -1
1 -1 -2 -2 -2 -1 1 2 -2 2   -1
-2 -2 -1 1 -1 2 2 -1 1 2   1
2 -2 1 -1 -1 -2 -1 2 2 1   1
```

All constraints above hold, as can be checked by direct dot products; [standalone exact replay](../sims/check_odd_paired_21_agent35.py). The seed was discovered using exact candidate-row enumeration for S, dynamic compatibility and column-quota pruning, permutations of equal F/G column cells, then a bitset compatibility search for the signs of D. The alternative exceptional cross4 case, with two t=+1 and two t=-1 in each set of four orbits, succeeded. No negative conclusion depends on the exploratory searches, and the proof is independent of the search algorithm.

## 3. Count and all-width conclusion

Within the nine-row groups there are fourteen +1 Gram edges each: the distinguished row has four +1 neighbors and eight others have three, by the zero total Gram row sums. Thus there are 28 exceptional pairs with common-color counts 6,5 and 44 ordinary pairs with counts 5,4 (color order reversed in the low group). The 80 ordinary cross pairs have 5,5; the remaining cross pair has 4,4. The rectangle count is

    28*(C(6,2)+C(5,2)) + 44*(C(5,2)+C(4,2))
      + 80*2*C(5,2) + 2*C(4,2)
    = 700+704+1600+12 = 3016.

A distinguished row is incident to four exceptional and four ordinary within-group pairs, eight ordinary cross pairs and the exceptional cross pair, giving incidence 4*25+4*16+8*20+12=336. Delete either distinguished row to obtain 3016-336=2680, exactly B(17,21)=272*C(4,2)+4*256+24. Every other deletion has gap one.

The balanced [34-column QR period](seventeen-eighteen-periodic-agent60.md#34-column-period) adds eight to every colored pair count, increasing q by eight and preserving R,h and the exact gap. Deletion commutes with the extension. This gives both infinite classes. The independently replayed row masks of the 18x21 witness, least significant bit = column0, are:

```
1080351 1590011 1830416 1361366 1530161 111478 907372 434877 718248
232675 215950 932050 358081 722269 1322856 1941771 1612677 1971750
```

Combining the three newly closed residues (21,25,47) with the 31 earlier exact residues gives the all-width theorem at heights17/18. This is a scoped partial result for the original unrestricted Problem4; no complete-original increment or external priority assertion.
