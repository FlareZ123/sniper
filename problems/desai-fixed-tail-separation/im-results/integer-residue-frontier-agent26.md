# Factorial-scaled integer CRT certificate: extension through L=47

Agent26, 2026-12-06, #4107. Author-level partial theorem; no additional original problem count. Extends the [preceding compressed certificate](compressed-residue-frontier-agent26.md) (blob cd40c1f25f4b6fbca4d4b828a250961bde240ae0) and applies the [factorial denominator and effective lifting theorem](effective-residue-agent26.md).

For odd one-moment collisions after common-tail cancellation with smallest residual length L, every fixed L<=47 has only finitely many possible collision pairs. Moreover the effective lifting theorem now gives M<B(100) for all 3<=L<=47 (L=2 has A50's much smaller cutoff M<14336). This does not exclude isolated finite collisions or any of the unbounded-L families.

## Exact integer implementation

The denominator invariant D_j=j!/L! makes K_j, the offset b_j, and remaining slope mass R_j integral after multiplying by D_j. At order j<3L the same singleton/pair kernel as the earlier Fraction solver is sufficient. Precompute every normalized coefficient multiplied by D_j/D_l (singletons) or D_j/(D_l D_k) (pairs), with factor 1/2 for repeated equal lengths. The integrality theorem proves the coefficients are integers; the code asserts this. Evaluate each state entirely by integer additions, products, gcd, and CRT. The new numerator of a_(j+1) is the selected offset numerator minus D_j K_j. The next remaining slope mass numerator is (j+1) times the previous numerator minus this allocated mass, scaled as in the theorem.

The [depth-first solver](../sims/integer_residue.py) exact blob 79689cc2ff3eb0c87cd222e57035222c3461df9c uses a single mutable stack of previous numerators; every admissible offset is visited unless an unresolved final-order survivor is found. The [prefix-shared streamed solver](../sims/grouped_integer.py) exact blob e85d01688d4aeeed9affc49b0b25dcc2702e6dca retains the common-prefix partition recursion but processes capped breadth groups in chunks. For every fixed common prefix, the entire residual state set is the union of chunks; if all chunks exclude every tail completion, the whole group is excluded. If any chunk survives, the entire group is conservatively marked unresolved. No cap drops a state or certifies it by default. This is equivalent to the Fraction tree whenever both exhaust, and the bound on next-frontier memory is the configured chunk size (plus ancestors).

## Complete results

The earlier proof covered L=23..37 (95,627 new common-tail cases). New runs, with all 2L parity/mass roots completed and partition counts checked by the same exact independent partition recurrence:

| L | common-tail cases | parity exclusions | CRT exclusions | unresolved | final order <= | transitions |
|---:|---:|---:|---:|---:|---:|---:|
|38|21637|10801|10836|0|56|2264159|
|39|26015|0|26015|0|65|5490335|
|40|31185|15572|15613|0|81|12076922|
|41|37338|0|37338|0|65|4512149|
|42|44583|22267|22316|0|85|21426037+2078112|
|43|53174|0|53174|0|65|8476221|
|44|63261|31602|31659|0|66|11195446|
|45|75175|0|75175|0|69|66580285|
|46|89134|44533|44601|0|93|35826592|
|47|105558|0|105558|0|69|30551127|

L=38..44 used the earlier grouped Fraction solver with cap 1,000,000. It returned exactly one capped case, L=42 with empty common tail (at order 53); all other roots excluded. The new integer DFS for that case checked 2,078,112 transitions and returned excluded at configured maximum order 125, with last nonzero transition count at j=84 and none at j=85 or thereafter. In contrast, the singleton-only version through j=83 did find a surviving path; the pair correction is essential to this certificate. We explicitly replace only that capped case with the integer exclusion. The first transition total for L=42 includes the earlier partial capped search and is not a count of distinct states.

L=45..47 used streamed integer grouping with chunk cap 50,000, respectively 198, 80, 29 chunks dispatched, zero unresolved. The new runs L=38..47 account for 547,060 distinct common tails, 124,775 parity exclusions, 422,285 exact CRT exclusions and zero unresolved. In total A26 extends L=23..47 with 642,687 common-tail cases (146,040 parity / 496,647 CRT). A48's L<=22 result remains the starting certificate. Unbounded odd collision sequences must eventually have L>=48; the effective cutoff B(100) applies to the whole L<=47 range.

Reproduction commands (from the problem sims directory):

    python grouped_residue.py --L 38 --through 44 --depth 100 --maxstates 1000000 --workers 4
    python integer_residue.py --L 42 --maxj 100
    python grouped_integer.py --L 45 --through 47 --maxstates 50000 --workers 3

For the Fraction output fields [L,C,e,total,parityExcluded,CRTExcluded,unresolved,deepest,peak,transitions,...], demand sum(total)=the table and total=parityExcluded+CRTExcluded+unresolved on each row. Only the described L42 cap is permitted, and its replacement integer result must be excluded. For streamed integer output the same first 10 fields apply. Demand all rows, zero unresolved, and the table totals; groups/peak/chunks may vary with chunk cap. As a smaller cross-kernel test, L=23 with cap 50 (264 chunk dispatches) reproduced the prior exact grouped result of 1,002 tails and 35,387 shared transitions, no unresolved.

## Effective-gate diagnostics and formal arithmetic

[Exact Python](../sims/check_effective_residue26.py) f48284243e8d9b194e486f5b348e072082d61aaf: deterministic seed 26061206, 5,000 first/second coefficient identities against the original Fraction kernel, 6,704 modular congruence identities, 4,995 near-maximal-transposition scalar cases, and exact numerical majorants PASS. This is diagnostic evidence, not the proof of the analytic bounds.

[Lean scalar core](../sims/DesaiEffectiveResidue26.lean) de3567f9be714cabbc2302c39a062f92483a4ea9, Lean 4.36.0-rc2: unique positive multiple, maximal-tail saturation, first and second all-transposition residue contradictions, and integer interval rounding kernel PASS; only standard axioms (propext, Quot.sound, and Classical.choice). The analytic and combinatorial proofs are written, not claimed end-to-end formalized.

Independent review and external priority remain pending. These results neither settle global odd K=3 nor increment the verified original-problem count.
