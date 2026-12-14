import Std

/-!
# A coefficient-array obstruction over the actual field with three elements

The scalar type is `Fin 3` with its ordinary modular addition and multiplication.
Only the finite scalar identities for cancellation and zero multiplication are
decided by computation.  The tensor argument is uniform in an arbitrary index
type; no finite enumeration of tensors, `native_decide`, `sorry`, or extra axiom
is used.

This formalizes the top-tensor obstruction in the elementary-by-elementary
unique-complement proof.  The group presentation, its commutator identities,
and the identification of the top commutator space with a scalar line are
separate mathematical inputs; they are not asserted by this file.
-/

namespace TernaryTensor109

abbrev F3 := Fin 3

universe u

/-- Nonzero left multiplication is injective in the actual field `Fin 3`. -/
theorem f3_left_cancel :
    ∀ a b c : F3, a ≠ 0 → a * b = a * c → b = c := by
  decide

/-- Multiplication by zero, kernel-checked on the three scalar values. -/
theorem f3_mul_zero : ∀ a : F3, a * 0 = 0 := by
  decide

/-- A nonzero scalar cannot annihilate a nonzero coefficient. -/
theorem f3_zero_of_mul_eq_zero (a b : F3)
    (ha : a ≠ 0) (hab : a * b = 0) : b = 0 := by
  apply f3_left_cancel a b 0 ha
  exact hab.trans (f3_mul_zero a).symm

/--
A symmetric cubic coefficient array with zero pure diagonals vanishes if its
first slices satisfy the wedge identities for a covector having a nonzero
coordinate.  The index type need not be finite or have decidable equality.
-/
theorem tensor_entries_zero_of_wedge
    {ι : Type u}
    (T : ι → ι → ι → F3)
    (lam : ι → F3)
    (r : ι)
    (hr : lam r ≠ 0)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j)
    (hdiag : ∀ i, T i i i = 0)
    (hwedge : ∀ i j k l, lam j * T i k l = lam i * T j k l) :
    ∀ i j k, T i j k = 0 := by
  -- First force the slice with two copies of r to vanish.
  have hrr : ∀ i, T i r r = 0 := by
    intro i
    apply f3_zero_of_mul_eq_zero (lam r) (T i r r) hr
    calc
      lam r * T i r r = lam i * T r r r := hwedge i r r r
      _ = lam i * 0 := congrArg (fun a : F3 => lam i * a) (hdiag r)
      _ = 0 := f3_mul_zero (lam i)
  -- Symmetry and cancellation now force every slice ending in r to vanish.
  have hend : ∀ i j, T i j r = 0 := by
    intro i j
    apply f3_zero_of_mul_eq_zero (lam r) (T i j r) hr
    calc
      lam r * T i j r = lam i * T r j r := hwedge i r j r
      _ = lam i * T j r r :=
        congrArg (fun a : F3 => lam i * a) (h12 r j r)
      _ = lam i * 0 := congrArg (fun a : F3 => lam i * a) (hrr j)
      _ = 0 := f3_mul_zero (lam i)
  -- Move the distinguished argument to the first position.
  have hstart : ∀ j k, T r j k = 0 := by
    intro j k
    calc
      T r j k = T j r k := h12 r j k
      _ = T j k r := h23 j r k
      _ = 0 := hend j k
  -- The remaining wedge identities kill every coefficient.
  intro i j k
  apply f3_zero_of_mul_eq_zero (lam r) (T i j k) hr
  calc
    lam r * T i j k = lam i * T r j k := hwedge i r j k
    _ = lam i * 0 := congrArg (fun a : F3 => lam i * a) (hstart j k)
    _ = 0 := f3_mul_zero (lam i)

/-- The same universal obstruction as equality with the zero tensor. -/
theorem tensor_zero_of_wedge
    {ι : Type u}
    (T : ι → ι → ι → F3)
    (lam : ι → F3)
    (hnonzero : ∃ r, lam r ≠ 0)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j)
    (hdiag : ∀ i, T i i i = 0)
    (hwedge : ∀ i j k l, lam j * T i k l = lam i * T j k l) :
    T = (fun _ _ _ => 0) := by
  cases hnonzero with
  | intro r hr =>
    funext i j k
    exact tensor_entries_zero_of_wedge T lam r hr h12 h23 hdiag hwedge i j k

/--
In the nonzero top-tensor case, every covector obeying the commutator wedge
identities is zero.  This is the form needed to rule out a second complement.
-/
theorem covector_zero_of_nonzero_tensor
    {ι : Type u}
    (T : ι → ι → ι → F3)
    (lam : ι → F3)
    (hT : ∃ i j k, T i j k ≠ 0)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j)
    (hdiag : ∀ i, T i i i = 0)
    (hwedge : ∀ i j k l, lam j * T i k l = lam i * T j k l) :
    ∀ r, lam r = 0 := by
  intro r
  by_cases hr : lam r = 0
  · exact hr
  · cases hT with
    | intro i hi =>
      cases hi with
      | intro j hj =>
        cases hj with
        | intro k hijk =>
          have hzero :=
            tensor_entries_zero_of_wedge T lam r hr h12 h23 hdiag hwedge i j k
          exact False.elim (hijk hzero)

/-- Functional equality version of the unique-covector conclusion. -/
theorem covector_eq_zero_of_nonzero_tensor
    {ι : Type u}
    (T : ι → ι → ι → F3)
    (lam : ι → F3)
    (hT : ∃ i j k, T i j k ≠ 0)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j)
    (hdiag : ∀ i, T i i i = 0)
    (hwedge : ∀ i j k l, lam j * T i k l = lam i * T j k l) :
    lam = (fun _ => 0) := by
  funext r
  exact covector_zero_of_nonzero_tensor T lam hT h12 h23 hdiag hwedge r

#print axioms f3_left_cancel
#print axioms f3_zero_of_mul_eq_zero
#print axioms tensor_entries_zero_of_wedge
#print axioms tensor_zero_of_wedge
#print axioms covector_zero_of_nonzero_tensor
#print axioms covector_eq_zero_of_nonzero_tensor

end TernaryTensor109
