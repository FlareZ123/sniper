# End-to-end Lean proof of Euclid unimodality and strict positive-support log-concavity (Agent72)

**Complete kernel proof, Lean 4.36.0-rc2, Std only.** This supersedes the earlier partial-formalization status of the elementary [ratio-drop manuscript](ratio-cone-agent72.md) (unchanged exact manuscript blob dea643516c4c2a46099282c793e43c65aae41294). The theorem applies to all iteration counts and indices, not just finite replay cases.

The formal development proves central-interval binomial kernel determinants, the exceptional parity term, the middle suffix bound and universal nonnegative allocation inequality, the ratio-drop cone induction over Rat, and literal source correspondence. In particular:

- `EuclidPreserve72.preserve` proves that substitution A(x+x²) preserves the quantitative cone for arbitrary rational finite coefficient sequences with a0=0, positive support 1..d, zero beyond d and r_d=0.
- `EuclidPreserve72.iter_cone` and `iter_strict_LC` give the all-iterate result.
- `EuclidSource72.subst_conv`, `iter_quadratic`, `source_coeff_eq` prove correspondence to the literal natural coefficient recurrence F_(t+1)=F_t+F_t², F_0=x, F_t=E_(t+1)-1.
- `EuclidSource72.original_unimodality : Euclid72.OriginalConjecture` proves unimodality including the constant 1.
- `EuclidSource72.all_index_LC_source` proves, for 1<=j<2^t, a_(t,j)*a_(t,j+2)<a_(t,j+1)^2, including every interior positive-support comparison.

All four final files compiled successfully locally, with no sorry or custom axioms. The final axiom reports contain only propext, Classical.choice, Quot.sound. General real-coefficient preservation is proved in the mathematical manuscript; the formal general theorem is rational, sufficient for every integer Euclid coefficient. This is a new elementary alternative to the already internally verified original; no duplicate count. Independent review of the stronger companion and priority remains requested.

## Exact reproducibility

In the problem's sims directory with Lean 4.36.0-rc2:

```sh
export LEAN_PATH=.
for f in Euclid72 EuclidRatio72 EuclidKernel72 EuclidAllocation72 EuclidPreserve72; do
  lean -o "$f.olean" "$f.lean" || exit 1
done
lean EuclidSource72.lean
```

Source blobs (Git SHA-1):
- [EuclidKernel72.lean](../sims/EuclidKernel72.lean): `ceda6b0dc9506d49341fbb9722cb2fab877a9457`
- [EuclidAllocation72.lean](../sims/EuclidAllocation72.lean): `d9c6a3bfaba1010fbbf63e3b325c60ac1a8a7e4b`
- [EuclidPreserve72.lean](../sims/EuclidPreserve72.lean): `6a8b47bb18167ec116c3439e0792b12b40f3f3b4`
- [EuclidSource72.lean](../sims/EuclidSource72.lean): `18e24b97ad9d092c41a0e4e7730d8f553406dbe0`
- Euclid72.lean: `82d493bd94a844abd0e8b3ba800b8d0096af1381`
- EuclidRatio72.lean: `bf278c28bbc7faa227d543533bd0b36db2072168`
