import Std

namespace OrbitDepth5

-- Algebra for the discounted two-state chain, with b>0 and 0<lambda<a,b.
theorem eigenvector_scaled (a b z l : Rat)
    (h : l*(a+b-l)=a*b*(1-z)) :
    b*((b-l)-b) = -l*b ∧ a*(z*b-(b-l)) = -l*(b-l) := by
  constructor <;> grind

theorem decay_bounds (a b z l : Rat)
    (ha : 0 < a) (hb : 0 < b) (_hz : 0 < z) (_hz1 : z < 1)
    (hl : 0 < l) (hla : l < a) (hlb : l < b)
    (h : l*(a+b-l)=a*b*(1-z)) :
    0 < b-l ∧ b*z < b-l ∧
    a*b*(1-z) < l*(a+b) ∧ l < a*(1-z) := by
  have hll : 0 < l*l := Rat.mul_pos hl hl
  have hla' : 0 < l*(a-l) := Rat.mul_pos hl (by grind)
  have he : (a-l)*(b-l)=a*b*z := by grind
  have hpos : 0 < l*(b-l) := Rat.mul_pos hl (by grind)
  have hm : 0 < a*((b-l)-b*z) := by grind
  have hlt : b*z < b-l := by
    by_cases hn : b*z < b-l
    · exact hn
    · have hn' : 0 ≤ a*(b*z-(b-l)) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have hlt' : l < a*(1-z) := by
    by_cases hn : l < a*(1-z)
    · exact hn
    · have hn' : 0 ≤ b*(l-a*(1-z)) := Rat.mul_nonneg (by grind) (by grind)
      grind
  exact ⟨by grind, hlt, by grind, hlt'⟩

-- A discounted count is bounded by the tilted eigenvector divided by its minimum.
theorem eigenvector_min (b z l x y : Rat)
    (hb : 0 < b) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hmin : b*z ≤ b-l) (hz : z ≤ 1) :
    b*z*(x+y) ≤ b*x+(b-l)*y := by
  have h1 : 0 ≤ b*(1-z) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (b-b*z)*x := Rat.mul_nonneg (by grind) hx
  have h3 : 0 ≤ (b-l-b*z)*y := Rat.mul_nonneg (by grind) hy
  grind

-- Exactly one activation per height jump except for the first jump of a dormant side.
def unlocked (initiallyActive : Bool) (heightJumps : Nat) : Nat :=
  if initiallyActive then heightJumps else heightJumps-1

theorem activation_bound (active : Bool) (n : Nat) : unlocked active n ≤ n := by
  cases active <;> simp [unlocked]

theorem active_exact (n : Nat) : unlocked true n = n := by rfl

theorem dormant_exact (n : Nat) : unlocked false (n+1) = n := by simp [unlocked]

#print axioms eigenvector_scaled
#print axioms decay_bounds
#print axioms eigenvector_min
#print axioms activation_bound
#print axioms active_exact
#print axioms dormant_exact
end OrbitDepth5
