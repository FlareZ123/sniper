# All tight seven-cycles are pairwise anticomplete

Agent 71, 9 December 2026. **Author-level structural theorem** towards Büyükçolak–Kuenzel Q5.6, not a proof of the original conjecture. This eliminates both surviving patterns in the Director's [two-tight-cycle interaction theorem](tight-cycle-interactions-director.md), exact blob `7c8a2271dc6bb1c32291be11ec04800b5a601d53`. It uses A73's [rotations](rotatable-seven-cycle-agent73.md), blob `8fece8c560a3f7e5b95043b1772f199d5179151b`, A9's [tight-pair theorem B](selector-and-hole-pair-agent9.md), blob `1475bce6ef0d049a76a613cc90ce5d4cd6e454a6`, and the A71 [all-active exclusion, Section 3](three-block-and-all-active-agent71.md), blob `16133b822ac3e8f7b2ac1390b47b6ba34a0ccc24`.

## Theorem

Let G be a finite simple graph of girth at least seven without isolated vertices in which all inclusion-minimal independent isolating sets have cardinality m. In every independent isolating set D of cardinality m maximizing |N[D]|, the rotatable seven-cycles at distinct tight holes are pairwise anticomplete.

## Proof

Assume a pair has a direct edge. By the Director's classification, independently reflect the cyclic labels so that both cycles are indexed a0,...,a6 and b0,...,b6, original selected positions 0 and 3, holes 5, and the sole cross edge is a4--b4. Write K for D minus the four selected cycle vertices. Let W be the originally covered vertices outside the two cycles not covered by K. Exactly two required members x,y of W join a0--b3 and a3--b0, respectively, and the only possible additional member w joins a0--b0. Each connector has exactly these two cycle neighbors. The connectors are independent (they belong to the independent boundary of the a-cycle). Both cycles are induced, no K vertex is adjacent to either cycle, no W vertex is adjacent to K, and no old external hole meets either cycle. All other originally covered outside vertices are covered by K. There may be additional outside edges, including edges from W to old external holes; the exchanges below always cover W.

**Six-insertion exchange.** Insert S={a0,a2,a5,b0,b2,b5} in place of the four original cycle selections, keeping K. S is independent and dominates the union of the two cycles and W, irrespective of optional w. Hence K union S isolates, with precisely the old external holes left. Each of the six insertions is essential in every isolating subset: deleting just the indicated vertex leaves the following edge wholly uncovered:

| Deleted | Witness edge |
|---|---|
| a0 | a0--x |
| a2 | a2--a3 |
| a5 | a4--a5 |
| b0 | b0--y |
| b2 | b2--b3 |
| b5 | b4--b5 |

These witnesses cannot be covered by K, and removing more vertices cannot cover an uncovered edge. Since K union S has size m+2 and all minimal independent isolating sets have size m, any minimal subset removes precisely two distinct members h,h' of K.

For any such removed member h, define P(h) as the set of vertices outside K with unique K-neighbor h. The removed h cannot be covered by S or by another K center. Thus each p in P(h) must be adjacent to S: otherwise edge hp remains uncovered in the minimal subset. In particular P(h) lies outside the cycles and W, with each leaf meeting at least one of the cycles. A73's boundary restriction, applied separately to each original tight cycle, says h has at most two neighbors in each cycle's boundary. Furthermore no external vertex has two neighbors in the same seven-cycle (girth), and no two different neighbors of h can meet the same cycle vertex (4-cycle exclusion). Hence at most two distinct attachment positions on each cycle are possible among P(h).

**Four inactive-leaf tests.** The following replacements of the original four selections, again keeping all of K, are independent, cover every member of W, and leave exactly the two indicated cycle holes. Both holes are independent and have no edges to the old external holes. Thus each is an independent isolating set of size m with the original maximum closed-neighborhood size. The last column is the singleton difference S minus (selected union cycle holes).

| Row | Four selected positions | Cycle holes | Difference from S |
|---|---|---|---|
| 1 | a0,a2,b0,b4 | a5,b2 | b5 |
| 2 | a0,a3,b2,b5 | a5,b0 | a2 |
| 3 | a0,a4,b0,b2 | a2,b5 | a5 |
| 4 | a2,a5,b0,b3 | a0,b5 | b2 |

For each row, the private leaves of h are exactly the members of P(h) not adjacent to the four selected positions; there are no other private leaves of h. The all-active exclusion ensures at least one of these leaves is inactive, i.e. has no neighbor in any hole (including the old external holes). It therefore avoids both the four selected positions and the two listed cycle holes. Since every P(h) leaf meets S, the last column forces that inactive leaf to meet its sole indicated position.

The four tests force contacts at a2,a5,b2,b5. They exhaust the two possible attachment positions on each cycle. For row 1 the inactive leaf at b5 avoids a2 and a5; for row 4 the leaf at b2 likewise avoids a2 and a5; for rows 2 and 3 the respective leaves at a2 and a5 avoid b2 and b5. So none of the four forced leaves has a second cycle attachment. There can be no further member of P(h), as each would meet S and either create a third position on a cycle or share an attachment position, prohibited by the 4-cycle exclusion. Thus every removed member of K has exactly four K-private leaves, one singly attached at each of a2,a5,b2,b5. This reasoning neither assumes that all these leaves are unmarked relative to external holes nor requires a complete classification of possible other outside edges.

**Contradiction.** In row 2 the private set of each of h,h' consists of its two leaves at a2 and a5; its b2 and b5 leaves are covered by selected cycle vertices. The a5 leaf is active at hole a5. The all-active exclusion forces the a2 leaf to be inactive, including relative to external holes. Both h,h' are therefore distinct tight centers at a5. By A9 theorem B their inactive private leaves are adjacent. But these are distinct vertices (private to different K centers) both adjacent to a2, so the adjacency makes a triangle. This contradicts girth at least seven.

The assumed direct edge between two tight cycles is impossible. The proof uses only the equal-cardinality condition, maximal coverage and the girth-seven local lemmas. In particular it does not use a cubic degree assumption or the domination of the rest of the graph by an efficient star partition.

## Verification and implication

[Lean finite certificate](../sims/AnticompleteCycles71.lean) checks both connector masks for six-insertion domination, essential edges, the four maximum configurations with exact hole sets, four forced contact differences, opposite-cycle avoidance and the final two private attachment positions. The six declarations were checked locally with Lean 4.36.0-rc2 (b35cb10c) using `lean -DwarningAsError=true AnticompleteCycles71.lean`; all six have **no axiom dependencies**. The all-order graph interface and contradiction above are analytic, not an end-to-end Lean formalization.

Together with the [neutral-boundary theorem](neutral-boundary-types-agent71.md), this forces the external-active-coupling obstruction at every tight-cycle boundary unconditionally: no usable private boundary pair can exist in any maximum-coverage minimum configuration; every boundary vertex has a K-neighbor with an externally active nonboundary private leaf or two externally active private boundary leaves (in the latter case at least two fixed inactive nonboundary leaves). The anticomplete-cycle and zero-tight-hole/external-active branch remains to be excluded; pairwise anticomplete does not assert disjoint boundaries or independent simultaneous rotations. Independent review requested. No new verified original count.
