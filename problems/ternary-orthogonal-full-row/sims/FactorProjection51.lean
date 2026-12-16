import Std
namespace FactorProjection51

/-- The nonnegative slack for an integer entry in one residue class. -/
theorem residue_slack (g r k : Int) (hg : 0 ≤ g) :
    let x := r+g*k
    0 ≤ x*x-(2*r-g)*x-r*(g-r) := by
  dsimp
  have hk : 0 ≤ k*(k+1) := by
    by_cases h : 0 ≤ k
    · exact Int.mul_nonneg h (by omega)
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he : (r+g*k)*(r+g*k)-(2*r-g)*(r+g*k)-r*(g-r) = (g*g)*(k*(k+1)) := by grind
  rw [he]
  exact Int.mul_nonneg (Int.mul_nonneg hg hg) hk

/-- The two equality-case diagonals when 52 is absent at order 91. -/
theorem order91_diag (d : Nat) (hd : d < 42) (hc : d % 7 = 1)
    (hb : 540 ≤ (42-d)*(d+5)) : d = 15 ∨ d = 22 := by
  have h : ∀ t : Fin 42, t.val % 7 = 1 → 540 ≤ (42-t.val)*(t.val+5) → t.val = 15 ∨ t.val = 22 := by decide
  exact h ⟨d,hd⟩ hc hb

/-- The absolute point count after the elementary Cauchy bound. -/
theorem abs91 (a : Nat) (h1 : 1 ≤ a) (h2 : a ≤ 28)
    (hr : (286-a)%12 = 0) : a = 10 ∨ a = 22 := by omega

theorem trace91 (a : Nat) (ha : a = 10 ∨ a = 22) :
    (286-a)/6 = 46 ∨ (286-a)/6 = 44 := by omega

/-- Every auxiliary minimum-size group with q >= 5 exceeds the support cap. -/
theorem support91 (q c : Nat) (hq : 5 ≤ q) (hc : 14 ≤ c) : 80 < (q+1)*c := by
  have h := Nat.mul_le_mul_right c (show 6 ≤ q+1 by omega)
  have h' := Nat.mul_le_mul_left 6 hc
  omega

/-- Minimum positive mass in a plane of order nine by the pair budget. -/
theorem plane9_mass (h : Nat) (hp : 0 < h) (hb : 6*h ≤ h*(h-1)) : 7 ≤ h := by
  by_cases hh : 7 ≤ h
  · exact hh
  · have h' : h*(h-1) ≤ h*5 := Nat.mul_le_mul_left h (by omega)
    omega

#print axioms residue_slack
#print axioms order91_diag
#print axioms abs91
#print axioms trace91
#print axioms support91
#print axioms plane9_mass
end FactorProjection51
