# Common-run compression and alternating-ring obstructions

New author-level arbitrary-size deductions from the [minimal connector expansion](minimal-connector-expansion-agent101.md). These are partial results for Zhan's original conjecture, not a complete unrestricted solution. The separation and connector-lifting hypotheses are those of the [seven-site chain proof](seven-site-chain-agent25.md).

## 1. Common blocks

Let t=|S|<k, where S is the common site set of a longest path and longest cycle. Use the signed augmented red circuit and the ordinary blue circuit, both of weight c. Let s be the number of red singleton groups, equally the number of blue singleton groups. The other t-s groups are doubled. If the site orders differ, the subgraph of their common edges consists of s disjoint paths, including isolated vertices (trivial blocks): it is a proper spanning subgraph of the red simple site cycle, with t vertices and t-s edges. Each colored circuit traverses each block as a whole; the blocks are joined by its s singleton edges. Common block weights are sums of the equal ordinary/augmented weights of their individual doubled groups.

**Compression rule.** Retain the endpoints of every nontrivial common block and the site of each trivial block. Replace each nonempty common run by a single edge of weight equal to the sum of its individual group weights. A simple path or simple cycle in the resulting site graph lifts through the runs, selecting an avoiding actual copy of each original double separately when required. Distinct runs have disjoint internal sites. Every Hamilton tour containing all compressed common runs and its complementary tour yield equalities by the usual maximum-circuit sum argument.

One MUST NOT infer a two-copy-cycle bound 2L<=c for an aggregate run of weight L: its two colored expansions may share internal sites. The bound is valid for an actual single doubled track, not an arbitrary compressed run.

## 2. Two singleton groups, or three with a trivial block: uniform exclusion

If s=0, both singleton colors are absent, contradicting parallel-copy separation and c>=2t+2. The case s=1 is impossible for two distinct degree-two simple site cycles (one deleted/inserted edge cannot preserve degrees).

For s=2 there are two nontrivial common blocks A,B; if either were trivial, both tours would join the endpoints of the other to that one site and would have the same edges. Up to reversing/relabeling, their endpoints are 0,1 and 2,3, with red order 0123 and blue order 0132. Every red-to-blue singleton pair admits a complementary pair of simple site paths excluding those two endpoint edges. Their total incidence is red+blue minus the endpoint edges. For example, for red 12 and blue 02, use paths 1-0-3-2 and 2-3-1-0. Both use the two common blocks. Add the positive-length real first-hit connector twice and the four endpoint fragments: the resulting two simple augmented cycles have combined weight 2c+2ell>2c. All four opposite pairs follow by the endpoint symmetries.

For s=3 with a trivial block, the two other blocks must be nontrivial: with only one nontrivial block, reversing it changes at most two connections. Up to orienting the red traversal, choosing cyclic block order and reversing the blue traversal, the two nontrivial blocks must both be flipped (otherwise one connection is unchanged). The compressed orders are red 01234, blue 10324, common groups 01,23. The red singles are 12,34,04; the blue singles 03,24,14. Every one of the nine opposite singleton pairs admits the same complementary path-pair identity. For the disjoint pair red 12 and blue 03 use paths 1-0-4-2-3 and 2-3-4-1-0. The exact finite path-incidence checker in [compressed_three_singletons101.py](../sims/compressed_three_singletons101.py) checks all nine pairs by exhaustive simple Hamilton paths and complementary circuit incidences, not by weight sampling. Both path witnesses for any such identity traverse each common block because the total incidence of every common block is two. Thus the identities lift to arbitrary original block lengths and remain valid if F is in any block or singleton, using signed complementary fragments where necessary.

The occupied singleton adjacency graph in G-S is connected and has both colors. It must have an opposite-color first-hit connector. All possible opposite singleton pairs have just been excluded, contradiction. Therefore any counterexample has s>=3, and when s=3 all three common blocks are nontrivial.

## 3. Alternating-ring mass inequality, arbitrary s

Suppose the symmetric difference of the two site cycles is one simple alternating cycle, so it traverses each of the 2s singleton groups exactly once. Write L for the total common-group weight and R,B for the respective singleton-weight sums. Since both circuits weigh c, R=B and c=L+R. The alternating ring is itself an augmented simple cycle after expansion, giving 2R<=c. Hence R<=L and c<=2L. From c>=2t+2 we deduce

    L >= t+1,
    sum_{d doubled}(w_d-1) = L-(t-s) >= s+1.

This excludes the all-doubles-unit case for every s in this family, even if a singleton F has a negative signed weight. For s=3 with all three blocks nontrivial, the singleton edges are two disjoint matchings on six endpoints. Their union has no 2-edge component (no common singleton edge), so it is necessarily a single alternating six-cycle. The mass inequality applies to both possible flip types.

## 4. Finite source-template reduction independent of t

For a heavy doubled source d of the globally shortest opposite-copy quotient path, retain its two actual site endpoints in addition to the common-block endpoints. Preserve d itself, and compress the common run on each side of d if nonempty. This leaves at most 2s+2 sites. The singleton bins, their entry/exit orders, and the actual source copies are unchanged. The proof of simultaneous avoidance still applies original-group by original-group, so compressed common paths use one chosen avoiding copy of each constituent double, not necessarily a whole red or blue block. A simple expanded cycle cannot repeat an omitted site because each compressed run is used at most once and run interiors are mutually disjoint. Only the preserved actual d receives the parallel two-copy cycle bound.

For fixed s, the block permutation, orientations, trivial-block choices, source block and whether the common prefix/suffix of d is nonempty form finitely many templates. F has only finitely many modes: a red singleton, the actual source d, or a constituent of a different common run. In the last case the affected run still has positive weight by equality with its blue run, and the signed track is not an endpoint of any connector in the recorded chain. Treat all these placements conservatively as one common-run F mode. All expanded-cycle constraints are unbounded integer-affine in original group sums and split coordinates. This is a parameter reduction, not a finite circumference assumption.

For s=3 with all three blocks nontrivial, reverse/orient the blue traversal so its cyclic block order agrees with red. At least two flips are required, so up to block relabeling the flip types are (1,1,0) and (1,1,1). Three source blocks x four prefix/suffix choices x five F modes x two flip types = 120 templates. [Push CI 49457992324](https://github.com/FlareZ123/sniper/actions/runs/49457992324), revision dd54b4b864e4ac5850689de8e08e9ce5778003ab, discovers/replays exact certificates. Local exact checks now close 100/120 templates (55/60 for two flips, 45/60 for three). Every survivor has a strictly interior actual source, and for two flips that source is in the unflipped block. The complete s=3 exclusion is not claimed. A two-terminal site-window extension has also been tested: for each retained site, enumerate two distinct singleton terminal vertices; for two in the same tail/track use the exact projected coordinate-gap inequality L+1<=U, otherwise two independent one-coordinate projections. This does not yet close the interior-source survivors.

## 5. New ten-site structural census

The [exact uniform structural census](../sims/ten_site_structural101.py) has run locally on all 9,468 dihedral blue-order orbits with red order 0123456789 and all ten F placements. It excludes 8,427 whole orders and 86,675 of 94,680 placements, leaving exactly 8,005 placements in 1,041 orders, with 8,025 residual support branches. Every computation uses the inherited exact structural solver, no numerical feasibility verdict. The local two-shard union was checked against the complete orbit generator. [Push CI 49457109394](https://github.com/FlareZ123/sniper/actions/runs/49457109394), revision 8d7f84795852abfca3e0b55688e856344c4c68a1, is the independent executable replay of the same census.

| Doubled groups | All order types | Residual placements |
|---:|---:|---:|
| 0 | 828 | 0 |
| 1 | 2142 | 0 |
| 2 | 2777 | 40 |
| 3 | 2132 | 1287 |
| 4 | 1096 | 3694 |
| 5 | 380 | 2199 |
| 6 | 92 | 718 |
| 7 | 16 | 67 |
| 8 | 4 | 0 |
| 10 | 1 | 0 |

No complete k=11 proof follows. The subsequent [targeted ten-site work](boundary-clique-and-hypertree-agent101.md) closes 40/40 placements with two doubles and 57/67 with three singleton groups per color, leaving 7,908 ten-site placements overall; the only remaining three-singleton order is 0123789456. The new spaced boundary-clique and full-bin hypertree expansions give uniform stronger constraints.
