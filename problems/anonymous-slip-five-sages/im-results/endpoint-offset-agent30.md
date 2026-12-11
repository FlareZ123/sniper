# Offset-anchored endpoint-size-two exclusion (Agent30)

Issue #4476, 2026-12-11. **Complete checked exclusion of size-two representative 1 (mask 9).** Together with A37's cube 0 proof, all six canonical residual-color cubes are excluded; the last 92 rows of cube 5 are covered by six disjoint checked CNFs below. This is the fifth whole size-two orbit excluded, leaving representatives 3,4,5,6,7,9,10,12. The general 58-of-60 variation bound remains unchanged; no unrestricted solution or original count is claimed. See [A37's size-two dossier](endpoint-size2-agent37.md).

## Anchor reduction

Let q be a selected constant endpoint class. In its six incident seatings the color of q is fixed, as is the combined endpoint histogram E(q) of degree 2. Therefore if the full histogram is H(s), the remaining two interior views have pair histogram H(s)-T(q), where T(q)=E(q)+color(q) is a common degree-three nonnegative offset. Since the six full histograms are different, these remaining pair histograms are exactly the six elements of D2, the weak compositions of 2 into three parts. The eight distinct residual interior views have exactly 24 permitted ternary assignments, obtained by enumerating their 3^8 words and checking the six pair histograms.

For a matching of two selected classes, combine the two residual words, discard inconsistent shared views and retain lexicographically least representatives under the mask stabilizer (label permutation/reversal) times the six global color permutations. This reproduces the 13 mask orbits and canonical cube counts of A37: 20,6,32,32,56,56,32,96,32,24,20,6,40. The two selected classes have disjoint cyclic-order vertices, hence disjoint incident seating sets. Once the joint residual word is chosen, there are at most 10^2 pairs of degree-three offsets and all 12 anchored full histograms are determined. Reject offset pairs causing a conflict among those 12 seats. Exact surviving offset-pair counts, in mask representative order, are

    1203 474 2426 2894 4472 5022 2602 9056 2264 1963 1678 390 4000

These are necessary-condition root counts, not counts of valid rules. The standalone [root generator](../sims/endpoint_roots30.py) defines the incidence directly and reproduces all counts. A further analytic simplification: if endpoint-pair constraints of the two selected classes form an alternating four-cycle, their common pair histograms must be equal. Indeed, writing endpoint colors as one-hot vectors, adding opposite edges gives 2 E(q)=2 E(r). **This lemma does not apply to representatives 1, 6, or 9:** their four-cycles have two adjacent edges of each class, rather than alternating edges. Direct inspection of all 13 mask orbits finds no alternating four-cycle of the two edge types. The earlier preliminary assertion of applicability was incorrect; neither the offset CNF nor its checked proof assumes equality of the two common endpoint histograms.

## Exact CNF and proof correspondence

The [offset CNF](../sims/endpoint_offset30.py) uses one-hot view colors X, full histogram types Y (21 possible degree-five vectors) and endpoint pair types E (six possible degree-two vectors). Threshold variables on the five view-color indicators are exactly equivalent to their count reaching the threshold: each k-subset implies the threshold; the threshold implies that each (6-k)-subset contains at least one true literal. Two coordinates determine the third. The Y selector forces its two exact counts, and each true endpoint-color pair implies the unique corresponding E type. Conflicting seat pairs are enumerated as all pairs sharing a view (1260 distinct pairs); prohibit equal Y type. All E types agree on selected classes; for each other class they cannot all agree (exact size-two case).

The canonical residual word is fixed by units. One-hot A(q) over D3 reifies the offset; for every incident seating and each t in D3, A(q,t) iff Y(s,t+known residual pair histogram). This is valid for any full rule because the offset is the sum of its fixed center and constant endpoint histogram. An additional binary clause rejects each pair of offsets that forces a cross-anchor collision. Thus these constraints do not discard any rule in the chosen canonical cube.

With --flow 2, add the 30 known 4-side incidence trades and the ten new 6-side trades from [complete trade space](complete-trade-space-agent30.md). The generator directly checks equal multiplicities of all views on both sides. A full valid assignment therefore has equal sums of each histogram coordinate across each trade. Bidirectional unary threshold merges implement these sums; the merge clauses for i+j encode both directions of the exact count threshold, using sentinel boundary cases. Equal thresholds impose equal sums. All auxiliary variables have their natural values on every putative rule. Consequently UNSAT of this CNF excludes the full cube, irrespective of how much the extra trade clauses help the solver. Conversely the base X/Y/E clauses already force an actual rule when satisfiable.

## Checked receipt

The mask 9 representative selects (0,1,2) and (0,2,1) in lexicographic triple ordering. Canonical cube 3 fixes residual word `01001011222012` on its 14 ordered interior views. Command:

    python3 endpoint_offset30.py 1 3 cube3.cnf --flow 2
    cadical -t 480 --lrat --binary --quiet cube3.cnf cube3.lrat
    lean -c StreamCore37.c StreamCore37.lean
    leanc -O3 -o stream37 StreamCore37.c
    ./stream37 cube3.cnf cube3.lrat

Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2. The checker source is A37's immutable blob 1495ecc1418962d63fa05dae5a66bb6635f400ee. Kernel checked its three printed soundness declarations (only propext, Classical.choice, Quot.sound). Solver exit 20 and checker exit 0. Checker output: `PASS streaming, at most 5154396 actions`. CNF 12,760 variables, 178,582 clauses. Exact CNF regenerated byte-for-byte before checkpoint.

SHA256 CNF: `332550598d93ddc143cc39b53d5fc76d3b4c4c0514005073169cba4faca1789f`

SHA256 LRAT: `c659b87b348182cf168e318021350833b19b9312d333566ad78299dca353abc2`

The proof is reproducible with the pinned checker and generator; the large proof itself is not stored in Git. Solver timeout or nonzero checker result is not evidence of exclusion. The remaining cubes need separate proof; source fidelity and independent review remain open.

## Full-anchor refinement and checked partial cube 1 exclusion

After fixing a residual cube, independently choose the two center colors and the two unordered endpoint color pairs. For each of the 12 endpoint pair occurrences, construct an edge of a graph labelled by its chosen unordered pair. Once one endpoint color is fixed, the other is uniquely forced if the first belongs to the pair; if not, the assignment is impossible. DFS over a still uncolored vertex, with propagation along its graph component, therefore enumerates all endpoint-color completions. Check every edge on termination. No equality of the two selected endpoint palettes is assumed.

The [anchor generator](../sims/anchor_root.py) then rejects conflicts among all wholly fixed seats and any third endpoint class already forced constant. The front consists of all views in the 12 selected seats. Normalize its colors only by the subgroup of the mask stabilizer times color permutations that fixes the chosen residual word. This preserves a representative of every full rule. For rep 1 the front has 30 variables, including 14 endpoint variables; the mask stabilizer has 4 elements. The exact canonical anchor row counts in cubes 0,...,5 are **225, 215, 213, 156, 225, 177** (total 1211). The corresponding unnormalized consistent row counts are 450,423,345,312,450,345. Cube 1 has 29 canonical rows with the first selected class's endpoint pair monochromatic (19 with only the first pure, 10 with both pure), and 186 with the first not pure.

The [hybrid CNF](../sims/hybrid30.py) uses a one-hot selector over these explicitly enumerated rows; selector implications and inverse supports fix the front exactly. Ordinary conflicts are encoded both by A37's exact residual multiset-matching clauses and the histogram-type clauses. The chosen canonical-row subset is precise: in cube 1, `--pure 1` means the first selected class is pure **in the canonical anchor row**, not a claim about all representatives with some pure endpoint class. The canonicalization may exchange selected classes. The 29-row formula is UNSAT, independently excluding all its completions; no conclusion about the other 186 rows follows.

    python3 anchor_root.py 1
    python3 hybrid30.py 1 1 hybrid1pure.cnf --pure 1 --encoding hybrid
    cadical -t 480 --lrat --binary --quiet hybrid1pure.cnf hybrid1pure.lrat
    ./stream37 hybrid1pure.cnf hybrid1pure.lrat

8,980 variables, 157,160 clauses; solver exit 20 and checker exit 0. `PASS streaming, at most 1217451 actions`. CNF regenerated byte-for-byte; SHA256 `77c6d4ec0f7dc8027f02d9248d4046824412c0c22d51faeac7119205c873b73f`. LRAT SHA256 `45c4d00501863bfaafb91dd9a02634a19d22f5b95821a6f59958ae35686252cd`. Same pinned checker and toolchain as cube 3.

[Lean arithmetic and seed core](../sims/SagesTrade30.lean): ordinary kernel `decide` checks all three concrete trade seed view-multiplicity identities (propext only). Offset associativity and the conditional alternating four-cycle lemma use omega (propext, Quot.sound only). The latter is not used to prune any case. The finite Python enumeration and generator correspondence remain separately justified above.

## Checked pure-palette slices of cubes 2, 4 and 5

The new [anchored signed-count CNF](../sims/merged30.py) combines the canonical full-anchor tables with A37's direct signed-count approach. If two same-palette endpoint pairs share a view, cancel its unit color to equate the other two colors. If a pair collapses to twice a component's color, every pair of its common palette must consist of that same color. Iterate these necessary equalities with DSU. An alternating four-cycle would justify equating the two selected palettes, but the code finds none here and does not assume this equality. Representative 1 has exactly two component merges. Project each canonical anchor row onto the components, restrict colors to their row-supported values, and substitute coordinates fixed across all rows. For each of the 1260 original conflicts, accumulate signed coefficients on the DSU representatives, cancel zero coefficients, and add a negative one-hot clause for **every** domain word whose signed histogram difference (including the fixed offset) is zero. This is equivalent to collision prohibition given the restrictions. The anchor table preserves precisely the chosen row subset; exact pair-equality literals require all and only the selected constant classes. The optional directhist variant adds reified exact full histograms. No solver heuristic, unsupported alternating-palette assumption, or root-propagation pruning is needed for these receipts.

The first selected endpoint palette in the canonical row is pure for respectively 27, 33 and 24 rows of cubes 2, 4 and 5. All three slices are excluded by independent streaming LRAT replay. Together with the 29-row pure slice of cube 1, every remaining cube now has its first-palette-pure canonical rows excluded (113 rows total). The mixed-palette remainder in cubes 1, 2, 4, 5 is respectively 186, 186, 192, 153 rows (717 total). This does **not** exclude all rules with either palette pure, because the canonicalization may exchange the selected classes. Nor does it exclude another full cube or change the 58/60 bound.

Replay in sims after generating anchored1.txt with anchor_root.py:

```sh
for k in 2 4 5; do
  python3 merged30.py 1 "$k" "merged${k}pure.cnf" --pure 1
  cadical -t 300 --lrat --binary --quiet "merged${k}pure.cnf" "merged${k}pure.lrat"
  ./stream37 "merged${k}pure.cnf" "merged${k}pure.lrat"
done
```

Same Lean/CaDiCaL/checker versions as above. All solver exits 20 and checker exits 0. Receipt SHA256 and checked action upper bounds:

| Cube | Rows | Variables | Clauses | LRAT actions at most | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---:|---|---|
| 2 | 27 | 1052 | 330841 | 1548907 | c1f7a0f9e5b81ef1840a86b975fcc6bb703e1fae814261a6832e002ea31a46eb | 5f5f85e88b1ede7e5e03e67035f441026fa795e2d306a9a192bc98634e04caed |
| 4 | 33 | 1058 | 331546 | 1337503 | eddf2e1f54ea4f3a839fe10525d3ddb77f5fa56d22019c991713e739f8bc6e7f | 7335ba87896b8f5c9b90baee9cdedc9852124d98fbfec47523ab5d52770425e1 |
| 5 | 24 | 1049 | 262785 | 2690618 | e15348663cf6c171ee4f77e47783411fef44c605f7eec33d1e5aeaa0a7e15727 | 89ad269d9dfe46f2d43b40a952a8d7a343a68e71b4ebfc45c5594170f1292382 |


## Cube 1 fully excluded by its three mixed-palette slices

The first endpoint palette of a canonical anchor row is exactly one of the six degree-two multisets. The pure slices were handled above; the remaining three slices partition the 186 mixed rows of cube 1 exactly. Use the same signed-count generator with --palette and --encoding directhist (the latter additionally reifies each full histogram by exact unary threshold constraints and adds type separation). The three calls are:

```sh
python3 merged30.py 1 1 mixed1-01.cnf --palette 0 1 --encoding directhist
python3 merged30.py 1 1 mixed1-02.cnf --palette 0 2 --encoding directhist
python3 merged30.py 1 1 mixed1-12.cnf --palette 1 2 --encoding directhist
for p in 01 02 12; do
  cadical -t 480 --lrat --binary --quiet "mixed1-$p.cnf" "mixed1-$p.lrat"
  ./stream37 "mixed1-$p.cnf" "mixed1-$p.lrat"
done
```

All exits 20 and checker exits 0; exact SHA256 receipts:

| Palette | Rows | Variables | Clauses | LRAT actions at most | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---:|---|---|
| 01 | 68 | 4813 | 346891 | 1713583 | 748d44d4340478aa360853a4f564772452c565cc3d0d158d282475887c1e21b2 | 18c84b553b077170f20e351ead7b64b23bd7392837e48f1a14e16edde67583e2 |
| 02 | 93 | 4838 | 353717 | 1760967 | b547909394053ccda65f57e9e614f162f5916429921320d43c65ffd7c0a74da3 | 08a6342d909ad725f70587e827ad3d4c540c280ca092cf7d37f0f455f304972d |
| 12 | 25 | 4770 | 331528 | 651735 | 7fa1413cbf2864aad6f2a9a3e662338720efd6fcc433de363e84a44f49abc88a | a3de3afff5fa28589ef2d61cadc56dff6866ba8f22fd279f5c99cad9e229d220 |

Combined with the earlier checked 29-row pure slice, these cover all 215 canonical rows of cube 1. Thus cubes 0,1,3 of representative 1 are completely excluded. The other three cubes retain respectively 186,192,153 mixed rows (531 total). This is still a partial exclusion of the representative, not a new whole mask or general endpoint bound.

## Cubes 2 and 4 completed; cube 5 reduced to one mixed palette

The same three mixed-palette slices cover the remaining 186 canonical rows of cube 2 and 192 of cube 4. In cube 5 the palettes 02 and 12 cover 51 and 10 rows respectively. All eight of these further CNFs returned exit 20 and passed independent streaming LRAT replay. Use the same command as for cube 1 with the cube and palette substituted, --encoding directhist. Exact receipts:

| Cube | Palette | Rows | Variables | Clauses | LRAT actions at most | CNF SHA256 | LRAT SHA256 |
|---|---|---:|---:|---:|---:|---|---|
|2|01|67|4812|351867|2043898|7d5ca6578631a41070da4d5610e623cb2b61b93eac6cde9bbe744b57510d3667|933ed4e00674fe328d534aaebe79430bd55f067d686d4641ab9fe43b7cdd4049|
|2|02|63|4808|351342|803705|b4b9744cd0136e33dbb4be0c5d48eb2b6d28b302c3b5d4c5f1d97b5a15b6e189|522c0556f1282a8caab3c3631f327f1dec89cad14a9ca12b06e8f6a2c1e8f9b6|
|2|12|56|4801|326006|3132761|1dac9f6e5c11a68a89022a00a970a7cb199b3f9dcd179bd5c7b5a2ad51a7feb1|4c2fe862f033fc56fbb74478d162023277833dfe86db6809baf792ec496fd508|
|4|01|72|4817|352414|2544448|3f2f3defeea3e467783d4ac0e402db442d225d391c96b2a5b54cf7266d947c3e|3e4de47c00814e653f02f6d958707bf3ba18f2d86935d5e33675af4954f0e49a|
|4|02|64|4809|351748|496003|f91aa7881c117c37955ddb54e2e911bd85133fca01808b153539992df2713f5d|e8451d0fd7d77fd015471cd7fd5ad68a256afdd3061f4f3e53d9b778a9039997|
|4|12|56|4801|326600|686203|f042543f6d2a7486adc496ddc9a671d352b8bf81cf824baeb21a7f360614e72c|896722db592ebfbde31c28827998e21dd638cf86733991c351ea33e5162f2d14|
|5|02|51|4796|345086|719863|da2381a847e72491feb3abcbb66a013b304226313225c04ac6cbebc94a20aead|d89ba0b8fa710ee28b5aa6551129c0dee215ef98cb4b7a4cc5164e52340e9678|
|5|12|10|4755|324306|1723543|929a01099ea5ba34c1f546934c90d0d4891ded865c4dd092869b0d6f1522b172|aa17d1162935f5bd43c756be145f40c8839b3d03f35749e9f691f8b3152883af|

The 27/33-row pure slices above complete the coverage of cubes 2/4. At this checkpoint the only remaining canonical rows were the 92 rows of cube 5 with first palette 01. The full 92-row directhist run hit its cap and is not an exclusion. The following complete partition closes those rows.


## Complete exclusion of the final 92 rows (cube 5, first palette 01)

The second selected class has a different palette in exactly 13 of these canonical rows (four 00, four 11, five 12). The remaining 79 have second palette 01; the ordered center colors are 00,02,11,20,22 with respective counts 16,16,16,16,15. These mutually exclusive cases partition all 92 rows. The new options of merged30.py select those precise row subsets. The optional --anchor-hist adds negative units for any reified full-histogram type unsupported by every row in the selected table, on each of the 12 anchor seats. Every completion of a selected anchor row has its actual histogram in the corresponding support, so these units are necessary. In the equal-palette/center-split cases the entire 12-seat histogram vector is fixed. With none of these new options, the previous CNF clauses and ordering are unchanged.

```sh
python3 anchor_root.py 1
python3 merged30.py 1 5 mixed5-01-diff.cnf --encoding directhist --palette 0 1 --different --anchor-hist
for c in 00 02 11 20 22; do
  python3 merged30.py 1 5 mixed5-01-same-$c.cnf --encoding directhist --palette 0 1 --palette2 0 1 --centers "${c:0:1}" "${c:1:1}" --anchor-hist
done
for f in mixed5-01-diff mixed5-01-same-{00,02,11,20,22}; do
  cadical -t 480 --lrat --binary --quiet "$f.cnf" "$f.lrat"
  ./stream37 "$f.cnf" "$f.lrat"
done
```

All six solvers reported UNSAT and all six independently replayed binary LRAT certificates passed the pinned streaming checker. The final same-11 solver finished while the orchestration shell was stopped to avoid duplicate jobs; its completed UNSAT log and unchanged LRAT file were separately checked. Thus no missing exit-status file is interpreted as proof. Total checked action upper bound for these six proofs: 7,033,573.

| Slice | Rows | Variables | Clauses | LRAT actions at most | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---:|---|---|
|different|13|4758|348485|1768719|a6858aa3287c7d34a825275e34599ecbf823f4b36e30049703314e409a97a17f|817c4ff05a29a3ecc0a65685734c831fa632664755c85b3fc016ea9e7cba3e3c|
|same-00|16|4761|319618|1012219|b3ea75b2fa997401d3a06349da5a962136f82609e9f1b22f18871e802323b2bf|8d9500f1b38548696cfd4fcd4ae0a1c09927a6324e0e50e26306d1762fbf7866|
|same-02|16|4761|319910|536908|9c1505ae45c43f7fe880a8b722af5ac5c32633fa3d8a8de6a90af0f5b11a48f0|85d8fe9fc7b7c307bde0e4b68cbcbdcef09ffa5c758481ae13f5d52adb7d7288|
|same-11|16|4761|319610|2589120|52cc2e4417e9ee0f49f0ec64da7c84b8d684061d8cb572fc0ff2213223e6b6c1|0ea021010bc117ebef8c1c63a36ceeb821b79973147318a043730288cf26541a|
|same-20|16|4761|319957|626172|fd97ebda5326634267cd66932da8f43c1e0b658beddeedf93d3f85bca97d8b62|8b29384601264d9693b8246b21d3ba1b1d0e4e99dc051f5bc0677c361c0db4c9|
|same-22|15|4760|320224|500435|17825eccfb3185c4e000c9560c2be46d16e8aed31daef90c6bfc34925c37e4e3|31bbf4b4c5e519f7861491bfc72f1fc15fea8cdb832bd4fd6fe789c2ef1e7a08|

**Coverage conclusion:** cube 0 is covered by A37's equality matching certificate, cube 3 by the offset CNF, cube 1 by the pure slice and three mixed palettes, cube 2 and cube 4 by their pure slices and three mixed palettes each, cube 5 by its pure slice, two whole mixed palettes, and the six final branches above. This excludes every canonical cube and hence every rule with the exact two-class mask in orbit 1. Together with previously checked representatives 0,2,8,11, five of thirteen whole size-two orbits are now excluded. The remaining eight must be attacked separately; the global bound still allows up to two constant classes. The original source-model and independent-review caveats remain.
