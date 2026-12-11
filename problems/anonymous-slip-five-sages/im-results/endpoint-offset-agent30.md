# Offset-anchored endpoint-size-two exclusion (Agent30)

Issue #4476, 2026-12-11. **New checked exclusion:** representative 1 (mask 9), canonical residual-color cube 3, is impossible. Together with A37's cube 0 proof, two of this representative's six canonical cubes are excluded. The other four cubes remain at this checkpoint, and the general 58-of-60 variation bound remains unchanged. This is a new strictly smaller residual, not an unrestricted solution. See [A37's size-two dossier](endpoint-size2-agent37.md).

## Anchor reduction

Let q be a selected constant endpoint class. In its six incident seatings the color of q is fixed, as is the combined endpoint histogram E(q) of degree 2. Therefore if the full histogram is H(s), the remaining two interior views have pair histogram H(s)-T(q), where T(q)=E(q)+color(q) is a common degree-three nonnegative offset. Since the six full histograms are different, these remaining pair histograms are exactly the six elements of D2, the weak compositions of 2 into three parts. The eight distinct residual interior views have exactly 24 permitted ternary assignments, obtained by enumerating their 3^8 words and checking the six pair histograms.

For a matching of two selected classes, combine the two residual words, discard inconsistent shared views and retain lexicographically least representatives under the mask stabilizer (label permutation/reversal) times the six global color permutations. This reproduces the 13 mask orbits and canonical cube counts of A37: 20,6,32,32,56,56,32,96,32,24,20,6,40. The two selected classes have disjoint cyclic-order vertices, hence disjoint incident seating sets. Once the joint residual word is chosen, there are at most 10^2 pairs of degree-three offsets and all 12 anchored full histograms are determined. Reject offset pairs causing a conflict among those 12 seats. Exact surviving offset-pair counts, in mask representative order, are

    1203 474 2426 2894 4472 5022 2602 9056 2264 1963 1678 390 4000

These are necessary-condition root counts, not counts of valid rules. The standalone [root generator](../sims/endpoint_roots30.py) defines the incidence directly and reproduces all counts. A further analytic simplification: if endpoint-pair constraints of the two selected classes form an alternating four-cycle, their common pair histograms must be equal. Indeed, writing endpoint colors as one-hot vectors, adding opposite edges gives 2 E(q)=2 E(r). This applies to representatives 1, 6, 9; it is not asserted for other reps.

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
