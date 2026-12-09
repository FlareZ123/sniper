import Std
open Lean.Grind

namespace AUJordanLocal15

-- Degree <= 2 coefficients of a product of linear factors 1+aZ.
def moments {R : Type} [CommRing R] : List R -> R × R × R
  | [] => (0, 0, 0)
  | a :: xs =>
    let (s, t, u) := moments xs
    (a+s, t+a*s, a*a+u)

theorem quadratic_coefficient {R : Type} [CommRing R] (xs : List R) :
    (2:R) * (moments xs).2.1 = (moments xs).1 * (moments xs).1 - (moments xs).2.2 := by
  induction xs with
  | nil => simp [moments]; grind
  | cons a xs ih =>
    simp only [moments]
    grind

theorem nonzero_quadratic {R : Type} [Field R] (xs : List R)
    (hs : (moments xs).1 = 0) (hu : (moments xs).2.2 ≠ 0) :
    (moments xs).2.1 ≠ 0 := by
  have h := quadratic_coefficient xs
  intro ht
  rw [hs, ht] at h
  grind

-- An invertible constant term plus a nilpotent multiple is invertible
-- on the cyclic orbit module. The following avoids division by a ring element.
theorem nilpotent_cancel {R : Type} [CommRing R] (z b : R) (n : Nat)
    (hn : z^n = 0) (h : z^2 * (1 + z*b) = 0) : z^2 = 0 := by
  have step : ∀ k : Nat, z^2 = z^(2+k) * (-b)^k := by
    intro k
    induction k with
    | zero => grind
    | succ k ih =>
      rw [ih]
      have hh : z^2 = z^3 * (-b) := by grind
      have hm := congrArg (fun x : R => x * (z^k * (-b)^k)) hh
      rw [Nat.add_succ, Semiring.pow_succ]
      have he : z^(2+k) = z^2*z^k := by rw [Semiring.pow_add]
      rw [he]
      grind
  have hfinal := step n
  rw [Semiring.pow_add, hn] at hfinal
  grind

-- Degree bounds used for the inverse-slope trace and second-moment test.
theorem pole_degree (p h d : Nat) (_hp : 3 ≤ p) (hd : d ≤ p) :
    d * p^h ≤ p^(h+1) := by
  rw [Nat.pow_succ, Nat.mul_comm (p^h) p]
  exact Nat.mul_le_mul_right (p^h) hd

-- For a doubled carrier, an invariant row space of dimension 2d-1
-- cannot be a vector space over the degree-d coefficient field.
theorem one_short_not_multiple (d k : Nat) (hd : 2 ≤ d) :
    d*k ≠ 2*d-1 := by
  intro h
  have hk : k ≤ 1 ∨ 2 ≤ k := by omega
  cases hk with
  | inl hsmall =>
    have hh := Nat.mul_le_mul_left d hsmall
    omega
  | inr hbig =>
    have hh := Nat.mul_le_mul_left d hbig
    omega

theorem doubled_proper_factor (d : Nat) (hd : 3 ≤ d) : d < 2*d-2 := by omega

#print axioms quadratic_coefficient
#print axioms nonzero_quadratic
#print axioms nilpotent_cancel
#print axioms pole_degree
#print axioms one_short_not_multiple
#print axioms doubled_proper_factor

end AUJordanLocal15
