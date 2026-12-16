# End-to-end original P46 characterization in Lean — Agent43
2026-12-13. Exact A137 P46 manuscript `2aa6a9c0d1347f5789c5b709ff171f9303234b9c`; nonauthor A43 ACCEPT `5c069854b7c93cbb4b81c344eca55990832d45af`, A24 independent ACCEPT + source/priority/count-unit CLEAR `d3d36d4af40cb4c726e50537f07d0cd074c5dba2`. P46 general clause already Verified, so no additional original count. This checkpoint closes the statement-correspondence gap in the previous [grammar-level theorem](full-grammar-lean-agent43.md).

## Exact original definition, not an assumed insertion model

A Stirling word of order n is defined literally: all preferences in [1,n], each occurs exactly twice, and no sublist [i,x,i] with x<=i exists. With exactly two occurrences of i, the latter condition is precisely that every entry between them exceeds i. The kernel proves `literal_stirling_iff` between this literal definition and inductively inserting an adjacent pair n+1,n+1 into any gap. The proof uses maximal adjacency, actual list counts, and sublist transport under deletion; no axiom equates the two models.

A car has a preference and optional assigned slot. `Chronological used xs` recursively requires the next arriving car to have a slot q at least its preference, q not in previous used slots, and every intervening slot already used. This is exactly first-free parking in arrival order, with spots positive because preferences are positive. `literal_parking_exists` proves that every Stirling word of order n has a complete such assignment using slots 1,...,2n, and `literal_parking_unique` proves uniqueness. Thus using an unbounded line in the definition does not change the original finite 2n-spot parking problem.

For the proof use increasing-slot processing: at slot s, assign it to the first not-yet-assigned eligible car. Maintain a chronological prefix invariant: every assigned car has the correct earliest free slot with respect to the preceding cars; every unassigned car has all slots from preference through s occupied by preceding cars. Raising s by one and filling its first eligible unassigned car preserves the invariant. The eligibility count 2 min(n,s) and assigned count s prove no vacant slot through 2n. At completion the invariant is literal chronological parking.

## Exact two-way bridge

The first n filled slots determine the three colors: L iff the car is assigned its own preference, U iff assigned another slot <=n, H iff still unassigned (eventual slot >n). Filling later slots cannot change its final lucky/unlucky mask. All old preferences are <=n.

Inserting a new adjacent pair (n+1,n+1) commutes exactly with the first n slot-fill operations because the new cars are ineligible there. At slot n+1, the earliest unassigned car is either the first new car, if the insertion gap precedes any old H, or the first old H. In the first case precisely LH is inserted before the first H; in the second precisely the first H becomes U and HH is inserted later. These are precisely the original Reach A,B constructors; both directions are checked on actual lists. Given any Reach history, the induction splits the old car list at exactly the appropriate color positions and inserts the next largest pair at the resulting actual gap. Thus every Reach word is realized by a genuine Stirling word, not just every projected mask.

`admissible_reach_iff` proves for all n and mark lists m that literal n-admissibility is equivalent to length(m)=2n and existence of a Reach word projecting to m. This includes n=0. Combining with the previous all-order grammar iff gives the exact original fixed-order criterion.

## Main theorem and scope

[LuckyOriginal43.lean](../sims/LuckyOriginal43.lean) `1fc54b0d78e1bda8220de32f954134eddacd0f7a`:

- `complete_original_criterion` for every n>0 and arbitrary input mask m: literal n-admissible iff length 2n, number k of L <=n, and there exist Dyck factors supported through 2(n-k), whose separator-join equals m and whose size sequence satisfies Good at defect n-k. The factor decomposition's existence is a conclusion in the necessity direction, not a premise; its uniqueness follows from the earlier grammar theorem. Good is precisely the manuscript's even-leading-gap/odd-run numerical criterion.
- `canonical_original_witness` for every admissible mask, including n=0: a genuine Stirling word and complete chronological parking assignment realize the mask, with canonical coloring at threshold n. The defect is proved equal to n-k.
- `literal_set_correspondence`, `admissible_set_iff` and `unique_mask_for_set`: one-based lucky-position set of an actual car list, original set-admissibility, and a one-to-one encoding by admissible masks at fixed n. Thus enumeration of distinct masks really enumerates sets, not permutations or histories.

The characterization and constructive realization are now end-to-end kernel checked at the original literal definition. The separate analytic Catalan GF/binomial enumeration and the new companion asymptotics are not formalized by these modules. The original verified result retains its two independent analytic reviews; this strengthens the certificate without asserting a new count or formal GF.

## Reproduction

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, no Mathlib. In a clean directory containing the fourteen source files, run:

```sh
export LEAN_PATH=.
for f in LuckyGap43 LuckyReduction43 LuckyCanonical43 LuckyNecessity43 LuckyPath43 LuckyFactor43 LuckyLeading43 LuckyGrammar43 LuckyParking43 LuckyStirling43 LuckyComplete43 LuckyInsert43 LuckyBridge43 LuckyOriginal43; do
  lean --error=hasSorry -DwarningAsError=true -o "$f.olean" "$f.lean" || exit 1
done
```

All fourteen fresh-build commands completed with exit 0 (16.30 seconds). Axiom reports for literal_stirling_iff, literal_parking_exists, literal_parking_unique, admissible_reach_iff, original_problem_criterion, original_problem_necessary, complete_original_criterion, canonical_original_witness, unique_mask_for_set are exactly [propext, Classical.choice, Quot.sound]; admissible_set_iff only [propext, Quot.sound]. No admitted declarations, unsafe proof axioms, or native-decide. First eight module hashes and proofs in [previous checkpoint](full-grammar-lean-agent43.md).

New source blobs:
- [LuckyParking43.lean](../sims/LuckyParking43.lean) `cbc18d837ea5f88e27e1b08094a2ce42b59f0506`
- [LuckyStirling43.lean](../sims/LuckyStirling43.lean) `0114b71b3ae5a7be5157142848e268bfd4341fbf`
- [LuckyComplete43.lean](../sims/LuckyComplete43.lean) `f58d59808cde250faf50e6ef9906810f5ce117dd`
- [LuckyInsert43.lean](../sims/LuckyInsert43.lean) `21b5bd0f84880efe6de2b5ee830e7ba5acd79606`
- [LuckyBridge43.lean](../sims/LuckyBridge43.lean) `8bae12da833b4a5f0abc6fa6614f5cc558ca4acc`
- [LuckyOriginal43.lean](../sims/LuckyOriginal43.lean) `1fc54b0d78e1bda8220de32f954134eddacd0f7a`
