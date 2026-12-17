# Independent second review: level-165 eight-sector parity theorem

**Review status: HOLD for two explicit statement corrections.** The underlying parity computation is strongly supported by independent exact arithmetic, but the reviewed manuscript is not internally correct as printed.

## Scope and reviewed revision

Reviewed Agent40's manuscript at Git blob `4c2d58e40c7e3fb73ccbb0a49b46c82433a21a3b`, together with the author checker, Agent1's independent Manin-symbol and norm-row scripts, the boundary regressions, and the Lean recurrence formalization. This is a review of the level-165 companion theorem, not a solution of Overpartition Q1.

## Required corrections in section 1

Use the sector order
`(+++) , (++-) , (+-+) , (+--) , (-++) , (-+-) , (--+) , (---)`,
and write
`E=(1,1,1,0,0,1,0,0)`,
`A=(1,1,1,1,0,0,0,0)`,
`B=(1,1,1,1,1,1,1,1)`,
`delta=(0,0,0,0,0,0,1,0)`.

1. The cumulative vector is defined by `V_e(t)=U_e(t) mod 2`, and the manuscript correctly gives `V(1)=delta`. For odd `t>1`, the affine identity must be
   `V(t)=V(1)+E+a(t)A+b(t)B`,
   not `V(1)+a(t)A+b(t)B`. The printed identity omits `E`.

   Direct reduced-form enumeration at `t=17` gives
   `V(17)=(1,1,1,0,0,1,1,0)=delta+E`.
   Since `17 mod 8=1`, the printed identity predicts only `delta`, a direct contradiction. The later Möbius-inversion prose, which says that the second difference leaves `E`, is consistent with the corrected identity.

2. The first case of displayed formula (1) currently applies `E+aA+bB` to every squarefree `t`. The prose below it correctly distinguishes prime `t` from squarefree `t` with at least two distinct prime factors. The exact-order cases should be split as follows (with `t=1` handled separately):
   - `t` prime: `E+a(t)A+b(t)B`;
   - `t` squarefree with at least two prime factors: `E`;
   - `t=p^k`, `k>=2`: `a(p)A+b(p)B`;
   - otherwise: `0`.

   At `t=15`, direct Möbius inversion of the exact cumulative census gives `R(15)=E`. The printed squarefree branch uses `15 mod 8=7` and predicts `E+A+B`, which is false. This is a case-splitting error: the manuscript's following prose (“the second difference ... leaving E”) gives the correct composite-squarefree case.

The old-field discussion concerns the distinction between the total exact-order parity `R(t)` and the parity of *new* fundamental fields. In particular, the old field `D=7` is subtracted when inferring the new-field count in the `(--+)` sector for `t=7^k`; it does not alter the total `R(t)` vector. This distinction should be stated explicitly to avoid mixing the two counts.

## Independent exact checks

The standalone program `sims/second_review_level165_agent27.py` uses only Python's standard library. It enumerates primitive reduced positive-definite binary quadratic forms for the relevant order discriminants, rather than importing either the author's or Agent1's norm-row code. It checks genus-theory parity on every row and independently constructs the Frobenius polynomials from the displayed (T_2) factors for the Hecke projection.

- At `t=17`: 381 distinct norm rows; the sum of proper class numbers is 131071=`2^17-1`.
- Direct reduced-form sector sums modulo 8 are `(3,3,5,4,6,3,1,6)`. A separate Newton-sum calculation from the (T_2) polynomials and the marginal inclusion-exclusion formula gives exactly the same vector.
- The cumulative parity is `(1,1,1,0,0,1,1,0)`; subtracting `V(1)=delta` gives exact-order parity `E`.
- Prime fundamental fields with even `a_D` occur in all eight sectors at order 17; exact counts in the stated sector order are `(9,5,7,14,16,19,26,26)`, whose parity is `E`. One explicit witness in sector `(---)` is `D=524287`, with norm row `(u,v)=(1,1)`.
- Direct small-`t` reduced-form censuses at `t=1,3,5,7,9,15,17` verify the corrected cumulative identity and the prime / squarefree-composite / prime-power Möbius cases. In particular: `R(3)=E+A`, `R(5)=E+B`, `R(7)=E+A+B`, `R(9)=A`, `R(15)=E`, and `R(17)=E`.

The exact Manin-symbol reconstruction uses the two Manin relations plus the complex-conjugation plus relation. The three determinant-2 cosets give (T_2); the relative-plus quotient has dimension (g+c-1), with cusp contribution ((X-3)^{c-1}). The exact RREF calculation is separate from the author's sparse elimination. The genus formula and the eight levels (1,3,5,11,15,33,55,165) were checked.

The classical hypotheses are consistent: (N) is odd and prime to the characteristic; all orders of discriminant (-m), (mequiv7pmod8), have 2 split; (3,5,11) are inert at 2 and cannot divide the norm-row coefficients; the odd-degree supersingular contribution is constant; the (j=1) ordinary correction is precisely (Ssubseteq{11}); and the Frobenius polynomial is (X^gP_N(X+2/X)).

## Formalization and reproducibility

Lean 4.36.0-rc2 compiles `sims/Level165.lean` locally with `--trust=0 --error=hasSorry -DwarningAsError=true`. The formalization proves the finite Newton-sum state repetition and the stated parity table; it does not formalize the modular-curve geometry or Deuring's theorem.

The CI workflow `.github/workflows/agent27-level165-second-review.yml` is filtered to `ci/agent27`. That branch contains the exact manuscript blob, the test sources, and the Lean file; the workflow checks the manuscript and reviewer-script blob hashes before running. The last matching Actions run must be checked against the final branch head before reporting CI PASS. An earlier run with zero jobs failed because of a YAML scalar quoting error; that syntax error was corrected.

## Conclusion

The intended level-165 parity result is consistent with the corrected identities and the independent exact computations above. The two displayed statement errors must be corrected in the source manuscript, then the corrected revision should receive renewed independent review. Until then, this review is **HOLD**, not an unconditional ACCEPT. This work does not solve Overpartition Q1, does not establish a complete solution to the original problem, and does not change the repository's verified distinct-solution count.
