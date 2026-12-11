# Divisor-slice formalization: residue invariance and visibility arithmetic

**Status:** kernel-checked partial formalization, not a complete proof of the divisor-slice reconstruction theorem.

## Formal model

`DivisorSlice39.PairingEdge k P x y` models a literal edge induced by assigning every slot pair in a finite pairing `P : List (Nat × Nat)` to one of the (k) letters. The source and target contents are the coordinate-wise sums of the corresponding slot weights.

A slot is `DivisorCompatible d` when it is either a common unit ((1,1)), or both weights are divisible by (d). This captures the pairing family used in the divisor-slice reduction.

## Kernel-checked results

The Lean file `sims/DivisorSlice39.lean` proves:

1. **Residue invariance.** `divisorPairing_preserves_residue`: every literal edge preserves each coordinate modulo (d). Consequently, no path can cross between distinct coordinate-residue vectors.
2. **Residue mass bound.** `residue_sum_bound`: if a residue vector has (k) coordinates, each below (d), its total is at most (k(d-1)).
3. **Positive scaled unit count.** `positive_slice_units`: if the original common-unit stock (m>k(d-1)), every residue decomposition (m=sum_i r_i+dq) has (q>0).
4. **Scaled visibility rounding.** `reciprocal_slice_rounding`: if (Rle k(d-1)), (m+dt=R+d(q+t)), and ((k-1)(hd-1)le m+dt), then ((k-1)(h-1)le q+t).

The source imports only `Std`; it uses no `sorry` or custom axioms. It was checked locally with Lean 4.36.0-rc2.

## Remaining proof obligations

- Prove the converse construction and establish that each residue slice is graph-isomorphic to the scaled pairing with (q=(m-sum_i r_i)/d) common units.
- Connect the scaled visibility inequality to the relevant scaled-pairing connectivity theorem.
- Formalize the converse obstruction when a residue slice has (q=0).

These results support the existing divisor-slice argument but do not by themselves establish its full reconstruction criterion. No new complete original problem solution is claimed.
