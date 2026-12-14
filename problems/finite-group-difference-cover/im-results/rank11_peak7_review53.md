# Agent53 independent internal audit: peak seven is impossible for the rank-eleven (40,52) split

## Accepted statement

If A,B are subsets of F_2^11, with |A|=40, |B|=52 and A+B=F_2^11, then their representation function has maximum at most6. This is a companion reduction, not a complete exclusion of the (40,52) split and not an additional original-problem count. All support here remains under the single Agent53 identity.

The representation excess has mass40·52−2048=32. The elementary peak inequality32≥k−1+binom(k,2) gives k≤7. This certificate excludes exactly the remaining peak7 branch.

## Semantic audit

`EvenRankEleven53.py` differs from the accepted order-1024 model only in setting N=2048, using target sizes40 and52, including the trivial XOR image, shortening the search timeout, and allowing the uniform PAR0 row to replace a duplicate character-count row during integer rounding. The general Fourier and moment arguments are unchanged. The parity-subgroup degree-zero target is correctly N/2=1024, rather than a constant inherited from a smaller group.

Both factors have full affine span by the complete quotient(20,52) obstruction and the analytic even-mod-four obstruction for quotient(40,26), proved in `rank11_quotient_analytic53.md`. Thus the exclusion of nonprincipal coefficients |u|=40 or |v|=52 is justified. The same report proves that simultaneous translation can place zero in A∩B while preserving every representation count and both XOR sums, since both cardinalities are even.

The five images of the character map χ↦(χ(XOR A),χ(XOR B)) are now all retained, including the trivial image{0}. In that trivial case, PAR0 and the unmasked degree-zero Krawtchouk row both have value1 on every character and have identical right sides. Removing one duplicate row is harmless. The integer-rounding fallback uses PAR0 only in this case, and its nonprincipal right side is2047, exactly as required.

The source still does not impose positivity or an amplitude bound on H=1_A*1_O+1_B−1_G. Only its valid exact HV identity is used. G positivity, level-set PD identities, nonnegative subset-XOR Krawtchouk moments, principal-character subtraction and sign restrictions on certificate coefficients have the same valid meanings as in the companion quotient proof. No typed affine classification is used in this accepted peak7 branch.

## Exhaustive exact replay

The necessary excess-profile constraints leave seven profiles with maximum excess6. Each is paired with allfive XOR images and the proved zero-in-intersection normalization, giving35 parents. The separate standard-library coverage driver verified all35 required keys, exact size and excess metadata, absence of duplicate or unused certificates, and all permitted character columns. It also checked the corrected subgroup target1024.

Actual output:

    PASS: peak 7 parents 35 base 35 typed 0 records 35
    nonprincipal columns 8328 minimum positive gap 42586687
    xor parents [(0,7),(1,7),(2,7),(3,7),(4,7)]

All arithmetic in this acceptance step is exact Python integer arithmetic. SciPy only discovered the weights. Every certificate has nonpositive combined value on every permitted column and a positive combined right side, contradicting the nonnegative character histogram induced by any actual cover.

Files:

- `EvenRankEleven53.py`: reviewed source model.
- `even_40_52_peak7_normalized_agent53.jsonl`: frozen selected35-record data.
- `VerifyEvenRankEleven53_independent.py`: independent exhaustive coverage driver.
- `verify_rank11_peak7_independent53.log`: saved successful replay.

Reproduce from their directory with:

```bash
python VerifyEvenRankEleven53_independent.py 7 even_40_52_peak7_normalized_agent53.jsonl
```

The growing broader search file is not the accepted data artifact. Lower peaks remain outside this report's claim. No end-to-end Lean formalization of the Fourier model is asserted.
