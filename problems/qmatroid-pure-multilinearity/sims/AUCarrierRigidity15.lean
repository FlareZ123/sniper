import Std

namespace AUCarrierRigidity15

-- A function of disjoint independent variables can only agree with both
-- factorizations when it is constant. This is the set-theoretic analogue
-- of the rational-function intersection argument in the proof.
theorem separate_variables {X Y Z : Type} (x0 : X) (y0 : Y)
    (f : X → Z) (g : Y → Z) (h : ∀ x y, f x = g y) :
    (∀ x, f x = f x0) ∧ (∀ y, g y = f x0) := by
  constructor
  · intro x
    exact (h x y0).trans (h x0 y0).symm
  · intro y
    exact (h x0 y).symm

-- The elementary affine-plane packing obstruction: at least r kernel
-- directions would require q^2*(q^r-1)/(q-1) distinct parameters.
theorem packing_forbids_big_kernel (q d r : Nat) (hq : 2 ≤ q)
    (hd : 3 ≤ d) (hp : q^2 * (q^r - 1) ≤ (q-1) * q^d) : r ≤ d-2 := by
  by_cases hn : r ≤ d-2
  · exact hn
  · exfalso
    have hr : d-1 ≤ r := by omega
    have hq1 : 0 < q := by omega
    have hqm : 1 ≤ q := by omega
    have hpow : q^(d-1) ≤ q^r := Nat.pow_le_pow_right hq1 hr
    have hpow1 : q ≤ q^(d-2) := by
      have h : 1 ≤ d-2 := by omega
      simpa using Nat.pow_le_pow_right hq1 h
    have hd1 : d-1 = (d-2)+1 := by omega
    have hd2 : d = (d-2)+2 := by omega
    have h1 : q^2 * (q^(d-1)-1) ≤ (q-1)*q^d :=
      Nat.le_trans (Nat.mul_le_mul_left _ (Nat.sub_le_sub_right hpow 1)) hp
    rw [hd1, Nat.pow_add] at h1
    rw [show q^1 = q by simp] at h1
    have heq : q^d = q^2*q^(d-2) := by
      calc
        q^d = q^((d-2)+2) := congrArg (fun k : Nat => q^k) hd2
        _ = q^(d-2)*q^2 := Nat.pow_add _ _ _
        _ = q^2*q^(d-2) := Nat.mul_comm _ _
    rw [heq] at h1
    rw [Nat.mul_comm (q-1) (q^2*q^(d-2)), Nat.mul_assoc] at h1
    have h1' : q^2*(q^(d-2)*q-1) ≤ q^2*(q^(d-2)*(q-1)) := h1
    have hq2 : 0 < q^2 := Nat.pow_pos hq1
    have h2 := Nat.le_of_mul_le_mul_left h1' hq2
    rw [Nat.mul_sub_left_distrib, Nat.mul_one] at h2
    have h3 : q^(d-2)*q ≥ q^(d-2) := by
      simpa using Nat.mul_le_mul_left (q^(d-2)) hqm
    omega

-- Injectivity of a zero-kernel bilinear quotient can be used to pass from
-- parameters to matrices; this is its linear-map-free logical core.
theorem injective_of_difference_zero {A B : Type} [Sub A] [OfNat A 0]
    (f : A → B) (zero : B) (hf : ∀ x y, f x = f y → f (x-y) = zero)
    (hz : ∀ x, f x = zero → x = 0)
    (hs : ∀ x y : A, x-y = 0 → x = y) : Function.Injective f := by
  intro x y heq
  exact hs x y (hz (x-y) (hf x y heq))

#print axioms separate_variables
#print axioms packing_forbids_big_kernel
#print axioms injective_of_difference_zero
end AUCarrierRigidity15
