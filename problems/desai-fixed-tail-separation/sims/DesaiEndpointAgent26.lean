import Std

/- Integer-power inequalities and parity core of the endpoint envelope.
   The general real-power envelope and integration by parts are written. -/
namespace DesaiEndpointAgent26

-- The total parity of the number of even parts is M-r mod 2.
theorem massCountParity (xs : List Nat) :
    (xs.sum + (xs.filter fun x => x % 2 == 0).length) % 2 = xs.length % 2 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : x % 2 = 0
    · have h' : (x % 2 == 0) = true := by simp [h]
      simp only [List.filter_cons, h', ite_true, List.length_cons, List.sum_cons]
      omega
    · have h' : (x % 2 == 0) = false := by simp [h]
      have ho : x % 2 = 1 := by omega
      simp only [List.filter_cons, h', Bool.false_eq_true, ite_false, List.length_cons, List.sum_cons]
      omega

-- An integer special case of the real-power superadditivity used in the proof.
theorem addPowLower (x y : Nat) (k : Nat) (hk : 1 ≤ k) :
    x^k + y^k ≤ (x+y)^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k = 0
    · subst k
      simp
    · have hp : 1 ≤ k := by omega
      have H := Nat.mul_le_mul_right (x+y) (ih hp)
      rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_succ]
      calc
        x^k*x + y^k*y ≤ (x^k+y^k)*(x+y) := by
          rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
          omega
        _ ≤ (x+y)^k*(x+y) := H

theorem addPowStrict (x y k : Nat) (hx : 0 < x) (hy : 0 < y) (hk : 2 ≤ k) :
    x^k + y^k < (x+y)^k := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j+2 := ⟨k-2, by omega⟩
  have H := addPowLower x y (j+1) (by omega)
  have H' := Nat.mul_le_mul_right (x+y) H
  have P : 0 < x^(j+1)*y := Nat.mul_pos (Nat.pow_pos hx) hy
  rw [show j+2 = (j+1)+1 by omega, Nat.pow_succ, Nat.pow_succ, Nat.pow_succ]
  calc
    x^(j+1)*x + y^(j+1)*y < (x^(j+1)+y^(j+1))*(x+y) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
      omega
    _ ≤ (x+y)^(j+1)*(x+y) := H'

-- Equivalent difference-of-powers form: substitute x-y for the first variable.
theorem subPowStrict (x y k : Nat) (hxy : y < x) (hy : 0 < y) (hk : 2 ≤ k) :
    (x-y)^k + y^k < x^k := by
  have hp : 0 < x-y := by omega
  have H := addPowStrict (x-y) y k hp hy hk
  rwa [Nat.sub_add_cancel (Nat.le_of_lt hxy)] at H

-- If the minimum part is removed from a genuine multi-cycle partition,
-- the exponent (N+1)/(L+1) is strictly greater than 1.
theorem endpointExponent (N L : Nat) (h : L < N) : L+1 < N+1 := by omega

-- Scalar bounds used in the minimum-gap obstruction.
theorem generalBetaStep (N d : Nat) (hd : 3 ≤ d) (hN : 3*d ≤ N) :
    3*(d+1) ≤ 2*(N+1-d) := by omega

theorem markovThird (a d : Nat) (hd : 3 ≤ d) (ha : 8*d ≤ a) :
    5*(d+1) ≤ a-1-d := by omega

theorem highRatioError (a d : Nat) (ha : 8*d ≤ a) :
    24*a*d^2 ≤ (a-2*d)^3 := by
  have h1 : 6*d ≤ a-2*d := by omega
  have h2 : 24*a ≤ 36*(a-2*d) := by omega
  have hsq := Nat.pow_le_pow_left h1 2
  calc
    24*a*d^2 ≤ (36*(a-2*d))*d^2 := Nat.mul_le_mul_right _ h2
    _ = (a-2*d)*(6*d)^2 := by rw [Nat.mul_pow]; simp; ac_rfl
    _ ≤ (a-2*d)*(a-2*d)^2 := Nat.mul_le_mul_left _ hsq
    _ = (a-2*d)^3 := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl

theorem strongGapScalar (a d C : Nat) (ha : 8*d ≤ a) (hd : 0 < d)
    (h : 768*d^3 ≤ a^2*(C+3)) :
    288*a*d^3 < (a-2*d)^3*(C+3) := by
  have h1 : 3*a ≤ 4*(a-2*d) := by omega
  have hcube := Nat.pow_le_pow_left h1 3
  have hs : 27*a^3 ≤ 64*(a-2*d)^3 := by
    simpa [Nat.mul_pow] using hcube
  have h2 := Nat.mul_le_mul_left (27*a) h
  have h3 := Nat.mul_le_mul_right (C+3) hs
  have ha0 : 0 < a := by omega
  have hp : 0 < a*d^3 := Nat.mul_pos ha0 (Nat.pow_pos hd)
  have hf : 18432*(a*d^3) < 20736*(a*d^3) := Nat.mul_lt_mul_of_pos_right (by decide) hp
  have hs2 : 64*(288*a*d^3) < 64*((a-2*d)^3*(C+3)) := by
    calc
      64*(288*a*d^3) = 18432*(a*d^3) := by calc
        64*(288*a*d^3) = (64*288)*(a*d^3) := by ac_rfl
        _ = 18432*(a*d^3) := rfl
      _ < 20736*(a*d^3) := hf
      _ = (27*a)*(768*d^3) := by calc
        20736*(a*d^3) = (27*768)*(a*d^3) := rfl
        _ = (27*a)*(768*d^3) := by ac_rfl
      _ ≤ (27*a)*(a^2*(C+3)) := h2
      _ = (27*a^3)*(C+3) := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl
      _ ≤ (64*(a-2*d)^3)*(C+3) := h3
      _ = 64*((a-2*d)^3*(C+3)) := by ac_rfl
  omega

#print axioms massCountParity
#print axioms addPowLower
#print axioms addPowStrict
#print axioms subPowStrict
#print axioms endpointExponent
#print axioms generalBetaStep
#print axioms markovThird
#print axioms highRatioError
#print axioms strongGapScalar
end DesaiEndpointAgent26
