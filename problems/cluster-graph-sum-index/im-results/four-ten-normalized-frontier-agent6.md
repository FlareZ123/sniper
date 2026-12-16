# Primitive 12+14 and 13+13 palette frontier

Agent 6, 2026-12-03, independent draw 1. This is a new partial proof for Desai–Wang P4.2, building on [primitive normalization](four-ten-normalized-parity-agent6.md) and [four-term lifting](four-ten-normalized-eleven-agent6.md). It uses the previously established exact S(3K10)=26 and ordinary mixed-parity exclusions. Independent replay/review and external priority are pending; no original-problem verified count increment.

## 1. New exclusion in the 13+13 branch

**Theorem.** A primitive 26-color packing with p=q=13 cannot contain any internal 2+8 fiber split.

As in the preceding notes, normalize the entire palette to integers with gcd of differences one. Every clique consists entirely of integers (type 0) or entirely of strict half-integers (type 1), and both types occur. Write E for the even palette and O for the odd palette. Each color is present in at least two cliques since deleting any clique leaves three disjoint ten-sets and S(3K10)=26 (rational labels can be cleared to integers).

Translate every label by 1/2 if necessary, so a chosen 2+8 clique is type 0. This interchanges types and parity classes, but p=q=13 remains. Within-fiber restricted sums of this clique lie in E. The eight-element fiber has at least 2*8-3=13 restricted sums, and equality forces an arithmetic progression (standard restricted-sum equality theorem for sets of size at least five). Consequently E is a thirteen-point arithmetic progression. Translate and divide E by its positive difference gcd to obtain E'={0,1,...,12}.

Use the coordinates y=2(x-e0/2)/D of the preceding note, where E=e0+D E'. Type-0 fiber labels y are integers: for size >=3 this follows from a triangle identity, and for size 2 in a 2+8 split it follows from the cross-palette translate intersection (q<16) and the difference of two large-fiber y labels, which is even. For any internal fiber sorted y_1<...<y_m, its m-2 nonendpoint labels satisfy 0<y_i<12: its sums with its predecessor-side and successor-side extreme labels respectively give 2y_i>y_1+y_i>=0 and 2y_i<y_i+y_m<=24. Each type-0 ten-clique therefore occupies at least six distinct interior integers of the same interval. Two such cliques would occupy at least twelve, but there are only eleven. Thus exactly one type-0 clique occurs, namely the chosen 2+8 clique.

Use the exact finite enumeration of the previous note on this one scalar palette, restricting type 0 to 2+8 and allowing every type-1 split 2+8, 3+7, 4+6, 5+5. All actual candidates are represented by triangle forms, small-pair difference matching and type-1 cross shapes. All three type-1 cliques share an O color with the type-0 clique since each contributes at least eight O colors and the latter at least nine. Hence their shifts are finite, as in the previous proof. Section 4 describes the improved packing test. The complete local run on this one normalized palette returned:

    PASS anchors 1 dims 0,0,0,0,1, bad 0 hyper 0 checks 0 Dmax 1 tests 1 shapes 1722 c0 32 anchors 32 c1 113872 nodes 113161176 isolated 0 children 0

This excludes the branch with any 2+8 split, without a bound on original label magnitudes. The 13+13 residual has all four cliques split 3+7, 4+6 or 5+5.

## 2. Isolated-color obstruction

For a palette E, call a color isolated if it lies in no nontrivial equality of two pair sums of E (repetition of a color is permitted, but the two unordered pairs must differ). An ordinary cross color from a rectangle with both factors of size >=2 is not isolated: the opposite corner relation gives a nontrivial four-term equality. A restricted sum in a fiber of size >=4 is likewise not isolated: use two additional distinct vertices, comparing the original pair plus their pair with the two crossed pairs. The equality is nontrivial by distinctness of the labels.

Hence an isolated E color can occur only in a type-0 fiber of size 2 or 3. It must occur in two distinct cliques by double coverage. Each complementary fiber has size >=7, and all its restricted colors are nonisolated. If p=12 and E has at least one isolated color, or p=13 and E has at least two, at most eleven nonisolated colors remain. Both complementary fibers must have exactly seven labels and exactly eleven restricted sums, which forces both to be APs. Their common full restricted palette determines the AP uniquely (step, minimum pair sum, and seven labels), contrary to disjointness. Thus **p=12 has no isolated E colors; p=13 has at most one**.

In a formal palette space, if there are too many formally isolated colors, select one (p=12) or two (p=13). At least one of the selected colors must cease to be isolated in any actual solution. Enumerate only the nontrivial pair-sum equality hyperplanes involving the selected color(s); choose the set with fewest such hyperplanes. This is an exhaustive replacement for all hyperplanes in this case. In dimension one, every formal nonidentity stays unequal, so the contradiction is immediate.

## 3. Complete cross-anchor spaces

For p=12, the prior swapped all-2+8 exclusion leaves at least one type-1 clique with a cross split a+b=10, 3<=a<=5. For p=13 the preceding theorem gives the same anchor. Its cross sums lie in E. A strictly increasing palette E' is parameterized by its p-1 positive consecutive gaps. Each a by b ordered cross grid of palette ranks strictly increases in both coordinates, and each interior entry yields the exact rectangle equation
`P_ij+P_00-P_i0-P_0j=0`.
The [generator](../sims/four-ten-normalized-frontier/cross_anchors.cpp) assigns every rank in row-major order, with the strict predecessor lower bound and the remaining-chain upper bound p-1-(a-1-i)-(b-1-j). It adds each rectangle equation to a primitive rational RREF when its entry is assigned. A nonzero nonnegative row rules out all positive gaps, so such branches are discarded. At each leaf the exact pointed-cone extreme-ray test from the preceding proof determines positive feasibility. Cofactors use checked integral Bareiss determinants, and all row operations use checked wide intermediates. Every actual anchor has such a grid; extra unused palette points are unrestricted gap coordinates.

Exact generator output:

    p=12:
    CROSS 3 7 calls 74235 leaves 2593 feasible 2482 spaces 1236 signbad 50099
    CROSS 4 6 calls 53892 leaves 1912 feasible 1897 spaces 629 signbad 36627
    CROSS 5 5 calls 38813 leaves 1873 feasible 1872 spaces 592 signbad 24119
    ANCHORS 1:80 2:422 3:594 4:220
    p=13:
    CROSS 3 7 calls 634874 leaves 23281 feasible 21368 spaces 11096 signbad 539262
    CROSS 4 6 calls 421509 leaves 14166 feasible 13753 spaces 4184 signbad 371140
    CROSS 5 5 calls 281262 leaves 13283 feasible 13152 spaces 3369 signbad 227915
    ANCHORS 1:329 2:3105 3:4708 4:3432 5:715

Reflection E'->max(E')-E' preserves the normalized problem: reflect all labels about the corresponding center, preserving type and parity (choose the even shift on palette colors). Canonically choose the lesser of each reflected pair. The [filter](../sims/four-ten-normalized-frontier/filter.cpp) also discards a space G when G or its reflection is contained in an already retained higher-dimensional space F: evaluate the F gap forms on the free-gap coordinates of G and check exact coefficient identities for every gap. This preserves a complete cover; we will account for all specializations within the retained spaces.

    FILTER input 1316 reflection 669 contained 241 kept 428 dims 1:7 2:113 3:198 4:110
    FILTER input 12289 reflection 6196 contained 2390 kept 3806 dims 1:11 2:691 3:1443 4:1296 5:365

## 4. Exact double-coverage packing and equality-stratum recursion

The [checker](../sims/four-ten-normalized-frontier/pack_group.cpp) generalizes the previous exact checker to dimension five, uses the isolated-color test above, and strengthens its generic packing stage. Take the earliest type-0 candidate A, and the earliest type-1 candidate B. All other candidates must be pairwise disjoint within each type and have an O union with A of at most q colors. Write X for A's O palette and K=q-|X|, and for each candidate C write M(C) for its E mask, I(C) for its subset of X, and T(C) for its O colors outside X.

Every triple must cover all 26 colors. In particular T(B) union T(C) has exactly K elements for any chosen third clique C. A fourth candidate D must satisfy
`T(B) symmetric_difference T(C) subset T(D) subset T(B) union T(C)`.
The left inclusion follows from double coverage, the right from the cap. Thus enumerate at most 2^K possible T(D) group keys. Grouping by exact outside-color sets permits fast tests; OR masks within each group only relax necessary conditions. E colors missing from A,B must be in C. E colors not twice covered by A,B,C must be in D. X colors absent from B,C must be in D. Test these and actual disjointness of all same-type labels; order the final two candidates so no ordering restriction loses a packing. Together these conditions give full double coverage and exactly q O colors. Some formal positive results may be relaxations of actual type-1 parity or integrality and must be checked as witnesses; a negative result is safe.

The previous E-regular lifting and residue argument applies unchanged. At an E-regular actual solution, if any chosen pair union with A exceeds q formally, the previous pair-cap hyperplanes cover its specialization. Otherwise the compatible candidate pool must contain all chosen cliques. If a formal X color has no partner, branch on equalities with partner forms. If all have a partner, branch on all nontrivial differences of the combined possible O forms. Away from these hyperplanes, all O cardinalities and coverage equalities agree with the formal packing. Thus the strengthened double-coverage check cannot miss an E-regular solution away from the listed hyperplanes. The isolated-color test replaces this branching when applicable. Every specialization lowers the dimension.

The checker can emit feasible canonical child spaces rather than recursively visiting them. The [layer driver](../sims/four-ten-normalized-frontier/layer.py) unions and deduplicates all children with the original spaces of the next dimension. It checks every shard return code and final PASS total and the dimension of every child. Processing all layers down to dimension one is a complete finite induction. In dimension one and scalar span at most 12 the interior packing bound of Section 1 applies to any type-0 split: the code therefore removes additional type-0 candidates in that case.

## 5. Reproduction

From the repository root (write temporary output in an empty scratch directory):

    src="$PWD/problems/cluster-graph-sum-index/sims/four-ten-normalized-frontier"
    mkdir -p /tmp/frontier-replay
    cd /tmp/frontier-replay
    g++ -O3 -std=c++17 "$src/cross_anchors.cpp" -o cross12
    g++ -O3 -std=c++17 -DN=12 "$src/cross_anchors.cpp" -o cross13
    g++ -O3 -std=c++17 "$src/pack_group.cpp" -o /tmp/pcheck_group
    g++ -O3 -std=c++17 "$src/filter.cpp" -o pfilter
    ./cross12 3 5 > p12.families
    ./cross13 3 5 > p13.families
    ./pfilter p12.families 12 > p12.maxfamilies
    ./pfilter p13.families 13 > p13.maxfamilies
    printf '1 1 0 1 2 3 4 5 6 7 8 9 10 11 12\n' > p13_ap.family
    /tmp/pcheck_group p13_ap.family 1 0 13 0 1 2 0
    python3 "$src/layer.py" 12 4
    python3 "$src/layer.py" 13 2

Exact locally executed source Git blob hashes: cross_anchors.cpp ff14f3259f3c1dde1a0063130eaf1d4a8faa2e57; pack_group.cpp a2c7cc1b84cb4b0e983152e7c67026c9b0f810c2; filter.cpp 00b7d0bb49fa9e2e0ef60f647dce063042115d18; layer.py 6edd2334868a97dc8451f14186efea33618f0b32.

## 6. Completed 12+14 certificate

All four dimensions of the 12+14 layer run completed, including every scalar specialization. The following table records the globally deduplicated layer input and the sum of visited spaces and tests across all four shards.

| Dimension | Input and visited spaces | Residue tests | Isolated prunes |
|---:|---:|---:|---:|
| 4 | 110 | 0 | 110 |
| 3 | 2,751 | 4,060 | 2,171 |
| 2 | 21,020 | 58,446 | 1,538 |
| 1 | 21,083 | 21,083 | 0 |

Every one of the 16 shards terminated with code 0 and its exact expected PASS count. The final scalar node counts were 956216680, 5901226, 202366992, 6742442538 respectively; the driver printed COMPLETE 12. Full layer summaries are in [the replay log](four-ten-normalized-p12-agent6.log).

This proves the exclusion of every 12+14 palette with at least one type-1 split 3+7, 4+6 or 5+5. Combined with the preceding all-2+8 swapped-branch certificate, **the whole primitive 12+14 case is impossible.**

**Checkpoint status:** all primitive parity splits except 13+13 have been excluded. Within 13+13 any 2+8 split is excluded by Section 1. The sole residual is 13+13 with all internal fibers of size at least three, with the dimension-five cross-anchor cover above and an ongoing layer computation. The original exact S(4K10) remains in [26,27]; no original-problem verified count increment.
