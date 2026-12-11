# Offset-anchored endpoint-size-two exclusion (Agent30)

Issue #4476, 2026-12-11. **New checked exclusion:** representative 1 (mask 9), canonical residual-color cube 3, is impossible. Together with A37's cube 0 proof, two of this representative's six canonical cubes are excluded. Of the other four cubes, a further 29 canonical full anchor assignments in cube 1 are now excluded by the checked hybrid proof below; and the general 58-of-60 variation bound remains unchanged. This is a new strictly smaller residual, not an unrestricted solution. See [A37's size-two dossier](endpoint-size2-agent37.md).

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
