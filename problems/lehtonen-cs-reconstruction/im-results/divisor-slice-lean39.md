# Divisor-slice formalization: residue invariance and slice isomorphism

**Status:** substantial kernel-checked formalization of the divisor-slice mechanism in an aggregated count-vector model; the reduction is not yet connected to the original literal slot-list model or to the scaled connectivity theorem.

## Formal models

- `PairingEdge k P x y` models a literal edge by assigning every slot pair in a finite pairing (P : mathrm{List}(mathbb N\timesmathbb N)) to one of the (k) letters. The source and target contents are the coordinate-wise sums of the corresponding slot weights.
- `DivisorPairingEdge d k Q u x y` aggregates the common ((1,1))-slots into a per-letter count vector (u), and represents every nonunit slot as (d) times a scaled pair in (Q).
- `ScaledPairingEdge k Q v x' y'` is the reduced pairing with scaled common-unit counts (v).

The count-vector model records exactly how many identical common-unit slots are assigned to each letter. The remaining bridge to formalize is its equivalence with the literal slot-label list representation.

## Kernel-checked results

The Lean source `sims/DivisorSlice39.lean` proves:

1. **Literal residue invariance.** `divisorPairing_preserves_residue`: if every literal slot is either ((1,1)) or has both weights divisible by (d), every edge preserves each coordinate modulo (d). Thus paths cannot cross between distinct coordinate-residue slices.
2. **Edge equivalence on a fixed slice.** `divisorSliceEdge_iff`: whenever (u_i=r_i+d v_i), (x_i=r_i+d x'_i), and (y_i=r_i+d y'_i), the divisor-pairing edge (x\leftrightarrow y) exists exactly when the scaled edge (x'\leftrightarrow y') exists, using the same nonunit-slot assignment.
3. **Fixed-mass edge equivalence.** `divisorSliceEdgeOfMass_iff`: under (m=R+dq), where (R=sum_i r_i), an original edge in the residue slice with (m) common units exists exactly when the scaled edge with (q) common units exists.
4. **Vertex bijection.** `sliceLift_injective` and `sliceLift_residue_iff` prove that (x'\mapsto r+d x') is a bijection from scaled content vectors onto the vectors whose coordinate residues are (r).
5. **Unit-mass identity.** `divisorSlice_unit_mass`: (sum_i u_i=sum_i r_i+dsum_i v_i). Hence (q=sum_i v_i=(m-sum_i r_i)/d).
6. **Canonical quotient/remainder decomposition.** `canonical_residue_decomp` identifies (r_i=u_i\bmod d) and (v_i=\lfloor u_i/d\rfloor), with (0\le r_i<d).
7. **Residue mass bound.** `sumFin_residue_bound`: for (k) residues below (d), (sum_i r_i\le k(d-1)).
8. **Positive scaled common-unit count.** `positive_slice_units_fin`: if (m=sum_i u_i>k(d-1)), then every residue slice has (q>0).
9. **Scaled visibility rounding.** `reciprocal_slice_rounding`: from (R\le k(d-1)), (m+dt=R+d(q+t)), and ((k-1)(hd-1)\le m+dt), it follows that ((k-1)(h-1)\le q+t).

The file imports only `Std` and uses no `sorry` or custom axioms. It was checked locally with Lean 4.36.0-rc2; an independent compilation and statement audit has been requested.

## Remaining proof obligations

- Prove the equivalence between the generic literal `PairingEdge` slot-list model and the aggregated `DivisorPairingEdge` count-vector model by formally splitting common-unit labels from nonunit labels.
- Formalize the scaled-pairing connectivity theorem used after reduction, and the nonalignment obstruction when (q=0).

The fixed-slice vertex bijection and edge equivalence are now formalized in the aggregated model. These results do not yet establish the complete reconstruction criterion or solve original Problem 7.4. No new complete original-problem solution is claimed.
