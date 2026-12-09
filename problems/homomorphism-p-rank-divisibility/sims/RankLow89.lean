import Std

namespace RankLow89

def shear (a : Int) : Int × Int := (a*a, 2*a)

theorem shear_cocycle (a b : Int) :
    shear (a+b) = ((shear a).1 + (shear b).1 + a*(shear b).2,
                   (shear a).2 + (shear b).2) := by
  simp [shear]
  constructor <;> grind

theorem regular_cross (a b c d y z : Int) :
    a*(c*y+d*z)+b*c*z = c*(a*y+b*z)+d*a*z := by
  grind

theorem symmetric_cross (a b c d u v w : Int) :
    a*(u*c+v*d)+b*(v*c+w*d) = c*(u*a+v*b)+d*(v*a+w*b) := by
  grind

theorem sum_dvd (m : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, m ∣ x) : m ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.sum_cons]
    exact Nat.dvd_add (h a (by simp)) (ih (by intro x hx; exact h x (by simp [hx])))

theorem exact_factor (p n u : Nat) (hp : 0 < p) (hu : ¬ p ∣ u) :
    p^n ∣ p^n*u ∧ ¬ p^(n+1) ∣ p^n*u := by
  constructor
  · exact Nat.dvd_mul_right _ _
  · intro h
    rw [Nat.pow_succ] at h
    exact hu (Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos hp) h)

theorem minus_one_unit (p k : Nat) (hp : 1 < p) :
    ¬ p ∣ p*k+(p-1) := by
  rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod]
  have hlt : p-1 < p := by omega
  simp [Nat.mod_eq_of_lt hlt]
  omega

theorem cancellation_example_unit (p : Nat) (hp : 1 < p) :
    ¬ p ∣ p*p+p-1 := by
  have h : p*p+p-1 = p*p+(p-1) := by omega
  rw [h]
  exact minus_one_unit p p hp

theorem binary_unit (d k : Nat) :
    ¬ 2 ∣ 2^(d+1)-1+2*k := by
  rw [Nat.pow_succ]
  have h : 0 < 2^d := Nat.pow_pos (by decide)
  rw [Nat.dvd_iff_mod_eq_zero]
  omega

theorem projection_rank (r s j : Nat) (hs : s+1 ≤ r) (hj : j ≤ 1) :
    s+j ≤ r := by omega

#print axioms shear_cocycle
#print axioms regular_cross
#print axioms symmetric_cross
#print axioms sum_dvd
#print axioms exact_factor
#print axioms minus_one_unit
#print axioms cancellation_example_unit
#print axioms binary_unit
#print axioms projection_rank

end RankLow89
