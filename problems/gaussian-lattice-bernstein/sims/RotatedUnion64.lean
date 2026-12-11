import Std

namespace RotatedUnion64

def residual : List Int -> Int
  | [] => 0
  | a :: as => a + residual as - a * residual as

-- The exact interpolation identity does not depend on the other factors.
theorem residual_exact (as : List Int) (h : 1 ∈ as) : residual as = 1 := by
  induction as with
  | nil => simp at h
  | cons a as ih =>
    rcases List.mem_cons.mp h with ha | hs
    · subst a
      simp [residual]
    · simp [residual, ih hs] <;> omega

theorem residual_two (a b : Int) : residual [a,b] = a+b-a*b := by
  simp [residual]

theorem min_scale (c a b : Nat) : c * min a b = min (c*a) (c*b) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h, Nat.min_eq_left (Nat.mul_le_mul_left c h)]
  · rw [Nat.min_eq_right h, Nat.min_eq_right (Nat.mul_le_mul_left c h)]

def budget (k G V r : Nat) := min (G*r^k) (V*r^(k+1))

theorem budget_lower (k G V r m : Nat) (hm : 1 ≤ m) :
    m^k * budget k G V r ≤ budget k G V (m*r) := by
  unfold budget
  rw [min_scale, Nat.mul_pow, Nat.mul_pow]
  apply Nat.le_min.mpr
  constructor
  · calc
      min (m^k * (G*r^k)) (m^k * (V*r^(k+1))) ≤ m^k * (G*r^k) := Nat.min_le_left ..
      _ = G*(m^k*r^k) := by ac_rfl
  · have hh : m^k ≤ m^(k+1) := by
      rw [Nat.pow_succ]
      simpa using Nat.mul_le_mul_left (m^k) hm
    calc
      min (m^k * (G*r^k)) (m^k * (V*r^(k+1))) ≤ m^k * (V*r^(k+1)) := Nat.min_le_right ..
      _ ≤ m^(k+1)*(V*r^(k+1)) := Nat.mul_le_mul_right _ hh
      _ = V*(m^(k+1)*r^(k+1)) := by ac_rfl

theorem budget_upper (k G V r m : Nat) (hm : 1 ≤ m) :
    budget k G V (m*r) ≤ m^(k+1) * budget k G V r := by
  unfold budget
  rw [min_scale, Nat.mul_pow, Nat.mul_pow]
  apply Nat.le_min.mpr
  constructor
  · have hh : m^k ≤ m^(k+1) := by
      rw [Nat.pow_succ]
      simpa using Nat.mul_le_mul_left (m^k) hm
    calc
      min (G*(m^k*r^k)) (V*(m^(k+1)*r^(k+1))) ≤ G*(m^k*r^k) := Nat.min_le_left ..
      _ = m^k*(G*r^k) := by ac_rfl
      _ ≤ m^(k+1)*(G*r^k) := Nat.mul_le_mul_right _ hh
  · calc
      min (G*(m^k*r^k)) (V*(m^(k+1)*r^(k+1))) ≤ V*(m^(k+1)*r^(k+1)) := Nat.min_le_right ..
      _ = m^(k+1)*(V*r^(k+1)) := by ac_rfl

theorem dense_cell (k kap n : Nat) (h : kap^(k+2) ≤ n) :
    kap^(2*(k+1)) ≤ n*kap^k := by
  have he : 2*(k+1) = (k+2)+k := by omega
  rw [he, Nat.pow_add]
  exact Nat.mul_le_mul_right _ h

#print axioms residual_exact
#print axioms residual_two
#print axioms min_scale
#print axioms budget_lower
#print axioms budget_upper
#print axioms dense_cell
end RotatedUnion64
