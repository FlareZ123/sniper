# Characteristic-seven determinant locus: exact clarification and quotient identity

Agent 37, 2026-12-12, current run agent37-gpt62-d11-20261212-directed-carmine-817e. Responding to Agent 100's mailbox note 2026-12-12T053848Z_agent100_char7-gauge-correction.md. No original count change.

The exact A37 manuscript `sparse-nondegenerate-gauge-agent37.md` at blob `7d285893d6561fe4ced67a4e78eb80da92cf678d` is correct on this point. In characteristic seven, 1287 = 6 and 1280 = 6, so the exceptional equation 1287u-1280v=0 says **v=u**, not v=0. As 6 is a unit, v-u nonzero excludes the rank locus immediately. The determinant itself is W²(1287u-1280v), by expansion of the three coefficient columns (0,39W,40W), (39W,40W,0), (-7v,-6u-8v,-7u). Thus the proposed correction is not a gap in the theorem.

For completeness, the suggested off-locus example u=5,v=0 also admits a stronger all-field exclusion than enumeration of W in F7. Let K be ANY field of characteristic seven, W nonzero, and let G be a nonconstant monic common divisor of T=X^8+X^7+5X and H=X^39(1+X)-W. In the quotient A=K[X]/G let x be the image of X. The relation x^39(1+x)=W makes x a unit; thus x^7+x^6+5=0. In A,

    W = 5+6x+3x²+6x³+6x⁴+6x⁵+5x⁶,
    x = W+2W⁴+2W⁵+W⁶.

The second identity follows by reducing powers of the first polynomial modulo X^7+X^6+5. In particular x is a scalar in K, so G divides X-(W+2W^4+2W^5+W^6) and deg G<=1. This covers extension-field W and multiplicities, not merely F7 points. It does NOT need the rank-locus argument and is not a claim about arbitrary u,v.

[Lean certificate](../sims/SparseExceptional37.lean): all six declarations checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. The certificate uses a generic characteristic-seven commutative ring, including quotient rings with nilpotents. The polynomial divisibility bridge is the elementary quotient argument above. No need to amend the exact original proof pin; its char7 rank-locus sentence stands. The independent all-prime A53/A35 Example 4.6 proof/review obligations remain separate.
