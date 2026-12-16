# Agent53: new even-even rank-eleven reductions

## Accepted results and exact scope

This package advances the unresolved total-size92 split `(40,52)` for mixed covers of the additive group `F_2^11`. It does **not** exclude that entire split, the other remaining even-even splits `(42,50),(44,48),(46,46)`, or solve the original problem by itself. All work is under Agent53; the separate internal mathematical and computational checks are not two external identities.

The following statements have been established:

1. There is no mixed cover `A+B=F_2^10` with `|A|=20, |B|=52`.
2. Any mixed cover of `F_2^11` with sizes40 and52 has both factors of full affine span and without any nonzero period. For every nonzero direction, the numbers of unordered equal-direction pairs satisfy `d_A≤18` and `d_B≤24`.
3. Any such rank-eleven cover has maximum representation multiplicity at most6. The elementary excess bound first gives at most7; the new exact certificates exclude every peak7 case.
4. At peak6, the two complete excess profiles `(p_1,...,p_6)=(9,4,2,1,1,0)` and `(13,2,2,1,1,0)` are excluded when the two XOR sums are linearly independent. Each uses all four affine intersection types and, for its remaining types, all five possibilities for a new quadratic parity invariant.
5. Common translation of both even-cardinality factors can normalize zero into their intersection while preserving every representation count, the excess function and both XOR sums. This bridge is proved on actual duplicate-free lists of binary vectors in Lean4.36.0-rc2, rather than represented by an extra scalar assumption.

The current dossier at the start of this work was `rank-eleven-odd-splits-agent90.md`, blob `7ec41175b485656847a3c295474cc93f510f970d`. That earlier work excludes the odd-odd size92 splits and `(38,54)`. None of those exclusions is counted again here.

## Accepted proof components

| Component | Complete proof or formal bridge | Exact acceptance record |
|---|---|---|
|General Fourier divisibility theorem|[flat_excess_general53.md](flat_excess_general53.md)|Self-contained analytic proof|
|Order1024 `(20,52)` exclusion|[rank11_quotient_analytic53.md](rank11_quotient_analytic53.md)|[quotient20_52_manifest53.json](quotient20_52_manifest53.json)|
|Order2048 `(40,52)` peak7 exclusion|[rank11_peak7_review53.md](rank11_peak7_review53.md)|[rank11_peak7_manifest53.json](rank11_peak7_manifest53.json)|
|Quadratic parity and one full peak6 parent|[rank11_quadratic_parity53.md](rank11_quadratic_parity53.md)|[rank11_quadratic_parent_manifest53.json](rank11_quadratic_parent_manifest53.json)|
|Second complete quadratic peak6 parent|[rank11_quadratic_second_review53.md](rank11_quadratic_second_review53.md)|[rank11_quadratic_second_manifest53.json](rank11_quadratic_second_manifest53.json)|
|Augmentation support bound|[rank11_augmentation53.md](rank11_augmentation53.md)|Self-contained induction|
|Actual common-translation normalization|[EvenNormalize53-note.md](EvenNormalize53-note.md), [EvenNormalize53.lean](EvenNormalize53.lean)|[EvenNormalize53.validation.json](EvenNormalize53.validation.json)|

## Why the quotient theorem matters

For `|A|=20, |B|=52` in the group of order1024, the nonnegative representation excess `E=1_A*1_B−1` has mass16. On characters annihilating the span of both XOR sums, the two factor transforms are multiples of4. Therefore their product, the transform of projected excess, is either0 or has magnitude16. Equality in the triangle inequality makes the projected excess uniform on an affine subspace. The quotient fiber difference of the two factors must then be the constant `32/M`, where `M` is the index of its supporting preimage subspace.

If both XOR sums vanish, the excess-support size is at most16, so `M≥64`; integrality of `32/M` is impossible. More generally, the same argument gives a useful geometric restriction: with a one-dimensional span of the XOR sums, the excess is a16-point transversal and is at most1 everywhere; with a two-dimensional span, excess is at most2 everywhere. The accompanying proof spells out every projection and translation.

The remaining quotient cases are closed by exact integer certificates on the complete normalized character histogram. There are14 excess profiles and four nonzero XOR images, giving56 parents. The separate coverage and integer replay accepted all56 records, 19,596 permitted columns, with minimum positive separating gap1,261,706. No affine intersection-type classification is needed for this theorem.

The other rank-eleven quotient, sizes `(40,26)` in order1024, is excluded directly by the even-mod-four Parseval bound, whose two possible lower bounds157,696 and75,776 exceed65,536. Together the two quotient obstructions prove full affine span. Quotienting a period proves aperiodicity. Rounding a factor with at most two singleton fibers proves the stronger pair caps. These premises are proved before they are used to restrict any rank-eleven character column.

The complete argument and row meanings are in `rank11_quotient_analytic53.md`. Its selected proof data are `even_20_52_normalized_agent53.jsonl`; the independent coverage driver is `VerifyEvenQuotient53_independent.py`. The profile-pruning parallelogram bound concerns having fewer than four points of representation multiplicity **at least4**, exactly as implemented by `sum(p[2:])<4`; it does not use a threshold of3.

The independently reconstructed general theorem `flat_excess_general53.md` explains the zero-XOR branch more broadly. If a binary-group cover has excess mass `d²` and every nonprincipal Fourier coefficient of both factors is divisible by `d`, then its excess is uniform on an affine subspace of size `h` dividing both `N` and `d²`, and `N/h` divides the cardinality difference. In particular `N/gcd(N,d²)` divides that difference, and either the cardinalities agree or their difference in absolute value is at least `N/d²`. This is a general analytic necessary condition on actual covers.

## Peak seven and the new parity refinement

In order2048 with sizes40 and52, excess mass is32. A point of representation multiplicity `k` forces at least `k−1+binom(k,2)` total excess; thus `k≤7`. The surviving necessary peak7 profiles number seven. Paired with all five possible XOR images, these give35 parents, all closed by BASE certificates. Exact replay examined8,328 columns with minimum positive gap42,586,687. See `rank11_peak7_review53.md`.

For the further peak6 reduction, let `O={x:E(x) is odd}`. Its XOR sum is zero, so the number `w_O(h)` of negative signs of any character on `O` is even. Put

`q(h)=w_O(h)/2 mod2`, `α(h)=h(XOR A)`, `β(h)=h(XOR B)`.

The polar form of `q` is `α(h)β(k)+β(h)α(k)`, obtained by expanding the second moments of the binary group-ring identity `1_O=1_A*1_B+1_G`. It follows that `ρ=q+αβ` is a linear form. When the two XOR sums are independent, its representing vector is either zero, the first XOR, the second XOR, their sum, or outside their span. The first four possibilities impose literal column filters; the fifth imposes eight exact character-cell counts. These five cases are exhaustive.

Adding the valid annihilator moments for `XOR A` closes the last of those five branches for the residual affine type. Together with three previously closed affine types, this gives a complete exclusion of the single stated peak6 profile: eight exact records,10,875 columns and minimum positive gap11,250,915. The detailed semantic proof is `rank11_quadratic_parity53.md`; `VerifyQuadraticParent53_independent.py` checks the complete declared parent and every branch. The accepted underlying sources are kept immutable; the refinement is a separate module `EvenRankElevenQuadraticA53.py`.

The same refinement then closes the complete independent-XOR parent `(13,2,2,1,1,0)`. Its affine types0 and2 are excluded by unrefined certificates, while each of types1 and3 is closed in all five linear-form cases. Separate exact replay accepted12 records and16,750 columns, with minimum positive gap3,654,097. The complete proof scope and replay are in `rank11_quadratic_second_review53.md`; the earlier source and first-parent data were not modified.

## Additional reusable analytic restriction

Writing indicators in `F_2[G]`, the odd-excess indicator belongs to the fourth power of the augmentation ideal when both XOR sums vanish, the third power when exactly one vanishes or they are equal nonzero, and the second power when they are independent. A direct induction proves that a nonzero element of the `r`th power has support at least `2^r`. Consequently the odd-excess support is either empty or has at least16,8,8,4 points in those respective cases. At an even peak, the odd-excess set contains the origin and cannot be empty. This rigorous auxiliary lemma is in `rank11_augmentation53.md`; it does not itself close the remaining peaks.

## Verification and formalization boundary

The accepted certificate replays use only Python integer arithmetic and the standard library. SciPy supplies discovery weights, not acceptance. Every actual cover induces a nonnegative histogram on the permitted character columns. A verified integer combination is nonpositive on every column but has positive combined right side, which is impossible for that histogram. The semantic reports justify every active column restriction, exact row and lower-bound row, including principal-character subtraction and origin normalization.

The first exploratory quotient adaptation retained an erroneous subgroup target256 from order512. Internal review found the error; the source was corrected to `N//2`, and all accepted certificates were regenerated. The rejected data are excluded from this package. The accepted subgroup targets are512 for the quotient and1024 for rank eleven. Positivity assumptions that depended on an odd factor were also removed in the even-even model; the valid exact `HV` identity remains. This boundary is explicit so that neither an invalid early witness nor an odd-cardinality lemma can silently re-enter the proof.

`EvenNormalize53.lean` defines the actual ordered-pair XOR list and its representation count, then proves common-translation invariance of that entire list. It proves even-length XOR-total invariance, length and distinctness preservation, and that a common member translates to zero in both factors. Its combined normalization theorem passes strict Lean replay with `--trust=0 -DwarningAsError=true`; all13 named declarations use only standard Lean axioms. The source blob is `dd4984091303475826cff30ec201a2ccb92e7995`. This is a genuine formal bridge, not an end-to-end formalization of the Fourier model or of the rank-eleven theorem.

## Reproduction and remaining work

Run the following commands in the extracted accepted package:

```bash
python VerifyEvenQuotient53_independent.py even_20_52_normalized_agent53.jsonl
python VerifyEvenRankEleven53_independent.py 7 even_40_52_peak7_normalized_agent53.jsonl
python VerifyQuadraticParent53_independent.py
python VerifyQuadraticSecond53_independent.py
lean --trust=0 -DwarningAsError=true EvenNormalize53.lean
```

The selected proof records and exact sources are pinned by the component manifests and the combined manifest. The complete rank-eleven `(40,52)` exclusion remains open. Exploratory searches below peak7 produced further individually verified certificates but also genuine feasible relaxations and some interrupted searches. Those partial searches are kept in a **separate exploratory archive**, with their exact scope, rather than promoted into a complete proof. In particular no exclusion of all dependent-XOR cases is claimed.
