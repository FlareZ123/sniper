# Divisor-slice formalization: residue invariance and edge equivalence

**Status:** kernel-checked partial formalization, not a complete proof of the divisor-slice reconstruction theorem.

## Formal models

- `PairingEdge k P x y` models a literal edge by assigning every slot pair in a finite pairing (P : mathrm{List}(mathbb N\timesmathbb N)) to one of the (k) letters. The source and target contents are the coordinate-wise sums of the corresponding slot weights.
- `DivisorPairingEdge d k Q u x y` aggregates the common ((1,1))-slots into a per-letter count vector (u), and represents every nonunit slot as (d) times a scaled pair in (Q).
- `ScaledPairingEdge k Q v x' y'` is the reduced pairing with scaled common-unit counts (v).

The count-vector model is exact for identical common-unit slots: (u_i) records how many of the (m) common units are assigned to letter (i).

## Kernel-checked results

The Lean source `sims/DivisorSlice39.lean` proves:

1. **Literal residue invariance.** `divisorPairing_preserves_residue`: if every literal slot is either ((1,1)) or has both weights divisible by (d), every edge preserves each coordinate modulo (d). Thus paths cannot cross between distinct coordinate-residue slices.
2. **Exact edge-level slice equivalence in the aggregated model.** `divisorSliceEdge_iff`: whenever (u_i=r_i+d v_i), (x_i=r_i+d x'_i), and (y_i=r_i+d y'_i), the original divisor-pairing edge (x\leftrightarrow y) exists exactly when the scaled edge (x'\leftrightarrow y') exists, using the same nonunit-slot assignment.
3. **Unit-mass identity.** `divisorSlice_unit_mass`: (sum_i u_i=sum_i r_i+dsum_i v_i). Hence the reduced common-unit count is (q=sum_i v_i=(m-sum_i r_i)/d).
4. **Canonical quotient/remainder decomposition.** `canonical_residue_decomp` identifies (r_i=u_i\bmod d) and (v_i=\lfloor u_i/d\rfloor), with (0\le r_i<d).
5. **Residue mass bound.** `sumFin_residue_bound`: for (k) residues below (d), (sum_i r_i\le k(d-1)).
6. **Positive scaled common-unit count.** `positive_slice_units_fin`: if (m=sum_i u_i>k(d-1)), then every residue slice has (q>0).
7. **Scaled visibility rounding.** `reciprocal_slice_rounding`: from (R\le k(d-1)), (m+dt=R+d(q+t)), and ((k-1)(hd-1)\le m+dt), it follows that ((k-1)(h-1)\le q+t).

The file imports only `Std`, uses no `sorry` or custom axioms, and was checked locally with Lean 4.36.0-rc2.

## Remaining proof obligations

- Connect the generic literal `PairingEdge` model to the aggregated `DivisorPairingEdge` model by formally splitting the common-unit slot labels from the nonunit slots and replacing the former by their count vector.
- Define graph paths and lift the edge-level equivalence to the full graph isomorphism on each residue slice.
- Formalize the scaled-pairing connectivity theorem used after reduction, and the nonalignment obstruction when (q=0).

These results substantially formalize the divisor-slice mechanism but do not yet establish its complete reconstruction criterion. No new complete solution of original Problem 7.4 is claimed.
