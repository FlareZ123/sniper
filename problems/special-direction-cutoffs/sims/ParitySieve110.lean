import Std

namespace ParitySieve110

/-- The arithmetic identity behind splitting a pair of opposite arguments. -/
theorem pair_square (a b : Int) :
    (a+b)*(a+b) + (a-b)*(a-b) = 2*(a*a+b*b) := by
  grind

/-- An absolute-value-minimal residue is no larger in square than any lift.
    Here the lift is represented by the signed multiple k of the modulus. -/
theorem lift_square (p r k : Int) (hp : 0 < p)
    (hr1 : -p < 2*r) (hr2 : 2*r < p) :
    r*r ≤ (r+k*p)*(r+k*p) := by
  by_cases hk : k = 0
  · simp [hk]
  · have hk' : k ≤ -1 ∨ 1 ≤ k := by omega
    rcases hk' with hk' | hk'
    · have hkp : k*p ≤ -1*p := Int.mul_le_mul_of_nonneg_right hk' (by omega)
      have h1 : r+k*p ≤ r := by omega
      have h2 : r+k*p ≤ -r := by omega
      by_cases hr : 0 ≤ r
      · have h : 0 ≤ -(r+k*p)-r := by omega
        have h' : 0 ≤ -(r+k*p)+r := by omega
        have hh := Int.mul_nonneg h h'
        grind
      · have h : 0 ≤ r-(r+k*p) := by omega
        have h' : 0 ≤ -r-(r+k*p) := by omega
        have hh := Int.mul_nonneg h h'
        grind
    · have hkp : 1*p ≤ k*p := Int.mul_le_mul_of_nonneg_right hk' (by omega)
      have h1 : r ≤ r+k*p := by omega
      have h2 : -r ≤ r+k*p := by omega
      have h : 0 ≤ r+k*p-r := by omega
      have h' : 0 ≤ r+k*p+r := by omega
      have hh := Int.mul_nonneg h h'
      grind

/-- The two modular lifts can be replaced by their least signed representatives. -/
theorem pair_residue_bound (p a b e o k l : Int) (hp : 0 < p)
    (he1 : -p < 2*e) (he2 : 2*e < p)
    (ho1 : -p < 2*o) (ho2 : 2*o < p)
    (hs : a+b=e+k*p) (hd : a-b=o+l*p) :
    e*e + o*o ≤ 2*(a*a+b*b) := by
  have h1 := lift_square p e k hp he1 he2
  have h2 := lift_square p o l hp ho1 ho2
  rw [← hs] at h1
  rw [← hd] at h2
  have h3 := pair_square a b
  omega

/-- Summing a list of pointwise bounds preserves the inequality. -/
theorem sum_bound (xs : List (Int × Int))
    (h : ∀ a ∈ xs, a.1 ≤ a.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := h a (by simp)
    have h2 := ih (by intro b hb; exact h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms pair_square
#print axioms lift_square
#print axioms pair_residue_bound
#print axioms sum_bound
end ParitySieve110
