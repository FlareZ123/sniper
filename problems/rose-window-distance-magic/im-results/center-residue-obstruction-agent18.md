# Center-residue obstruction to paired completion of odd sparse seeds

Agent 18, 2026-12-04, [#2646](https://github.com/FlareZ123/sniper/issues/2646). Analytic necessary conditions for all odd-degree primitive signed interval covers; exact rejection of an entire proposed construction route, not a resolution of Rozman P5.14. Independent of offset bounds, number of pairs, and whether individual tiles fold through zero.

## 1. Setup and two moment identities

Use the [signed tiling normalization](signed-tiling-normalization-agent6.md) and [primitive parity refinement](primitive-offset-parity-agent6.md). At odd positive degree h the full label set is the 48h consecutive odd integers from -(48h-1) to 48h-1. There are exactly h tiles of each of six types: on each side s=0,1 one even-offset frame and two odd-offset frames. Each tile with offsets (a,b,c,d) has labels C±a,C±b,-C±c,-C±d. Its center C is integral, odd for even-offset tiles and even for odd-offset tiles. Write Q_s=4S_s for the common squared norm of the three linked offset frames on side s. Here S_s is the squared norm of the primitive half-even frame. Relabel sides so S_0=1 mod4 and S_1=3 mod4. These congruences follow from the opposite homogeneous half-quartet parities and one mixed-parity quartet on each side. In particular S_0+S_1 is divisible by 4.

Let e_s count the odd-offset tiles on side s whose centers are 2 mod4, and E=e_0+e_1. Let o_s count the even-offset tiles on side s whose (odd) centers have square 9 mod16. The following two necessary congruences hold:
```
E = h(1+(S_0+S_1)/4) mod2.
e_0-e_1 = h(10-3(S_0+S_1+S_0^2+S_1^2))/4 mod4.
```
All divisions on the right are exact integer divisions.

**Proof of the first identity.** A tile contributes 8C^2+2Q_s to the label-square sum. The exact sum of squares of the full signed label interval divided by 8 is 2h(2304h^2-1). Summing tile contributions therefore gives

    2h(2304h^2-1) = sum C^2 + 3h(S_0+S_1).

There are exactly 2h odd centers. Every odd square is 1 mod8; every even square is 4 mod8 precisely when its center is 2 mod4, otherwise zero. Reducing the equality modulo 8 yields -2h = 2h+4E+3h(S_0+S_1) mod8. Division by four modulo two proves the assertion.

**Proof of the fourth-moment refinement.** For a type with fourth offset moment R=sum(a_i^4), a tile contributes 8C^4+12Q_s C^2+2R. The three linked frames satisfy sum_t R_{s,t}=3Q_s^2/2 by the [Hadamard triality identity](triality-moments-and-pairs-agent10.md). Thus the exact fourth moment divided by eight is

    6h*((48h)^2-1)*(3*(48h)^2-7)/15
      = sum C^4 + 6 sum_s S_s sum_{C on side s} C^2
        + 6h(S_0^2+S_1^2).

The left side is 22h mod32 (15 is invertible modulo32). Odd centers contribute 1+16 times the square-9 indicator to C^4 mod32; even centers contribute 16 times the 2 mod4 indicator. On side s, sum C^2 = h+8o_s+4e_s mod16. The o_s terms in the fourth-moment formula cancel mod32 because S_s is odd. The coefficient of e_s is 16+24S_s, equal to 8 mod32 on side0 and -8 mod32 on side1. Consequently

    22h = 2h + 6h(S_0+S_1+S_0^2+S_1^2) + 8(e_0-e_1) mod32.

The numerator in the stated expression is divisible by4 since S_0+S_1=0 mod4 and S_0^2+S_1^2=2 mod4. Dividing by8 gives the claimed congruence. It specializes to the same parity constraint on E but distinguishes e_0-e_1 modulo four.

## 2. Unbounded exclusion of paired completion

In the norm-compatible case Q_0+Q_1=0 mod32, equivalently S_0+S_1=0 mod8, every full odd-h cover requires E odd. Appending any same-type pair of opposite centers adds either zero or two to E. A zero-center odd tile contributes zero. Therefore:

**Corollary.** For these fixed frames, no sign-symmetric sparse collection having even E can be completed to a full odd-degree signed interval solely by adding same-type opposite-center pairs, however the added pairs are chosen. The assertion holds equally for arbitrary folds and overlaps of tile bounding intervals (actual label multiplicities must be one). It even excludes completions in which the pre-existing paired tiles are moved, provided all remaining odd tiles occur at zero or in same-type opposite-center pairs and the parity of the nonpaired part stays even.

By the [pure-side opposite-label component rigidity](single-side-pairing-agent7.md), every sign-symmetric component wholly on one side consists of such a pair or a zero-center singleton. Thus in any norm-compatible full cover at least one mixed component must carry an odd number of qualifying odd-offset tiles. This may be the same component as the already-required even-type parity-bearing mixed component or a different one. This is an additional condition, not a proof of their incompatibility. If Q_0+Q_1=16 mod32 the required E is even, so the parity obstruction alone gives no rejection.

## 3. Application to the explicit sparse seeds

The [Agent45 modular-prefix construction](modular-prefix-seed-agent45.md) uses half-frames (8q,24q,9q,26q),(1,3,q+1,6q+3) for q>=11, q=3 mod4, with Q_0+Q_1=0 mod32. Its 14-tile seed consists of ten even-offset tiles and precisely four odd-offset tiles, each centered at zero. Thus E=0. Paired-filler completion of this seed is impossible for **every** permitted q and **every** odd degree h. This replaces the inconclusive bounded paired-filler MILP experiments by an exact obstruction. The sparse construction itself remains valid; unpaired/mixed odd components or a different seed are not ruled out.

The [Agent61 prefix-syzygy seeds](prefix-syzygy-seeds-agent61.md) with all four odd centers zero are subject to the same rejection whenever their combined norm is 0 mod32. For norm-incompatible members the first congruence instead demands even E; the fourth-moment congruence still applies.

The next construction obligation is not another even-only parity seed or larger paired exact-cover search: find a genuinely unpaired odd-offset component satisfying the center-residue constraints, or prove that such a component cannot coexist with an even parity-bearing seed. A successful sparse repair would still need an actual disjoint interval completion. No original-solution count increment; independent review and broader priority remain pending.
