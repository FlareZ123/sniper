import Std
namespace CircularStrip47
theorem corner_addability (h p a b : Nat)
    (_ha : a ≤ h) (hp : p ≤ a + 1) (_hb : a ≤ b + 1) :
    (a + 1 ≤ h ∧ p ≤ (a + 1) + 1 ∧ a + 1 ≤ b + 1) ↔
    (a < h ∧ a ≤ b) := by omega
theorem ordinary_placements (h r : Nat) (hr : r ≤ h) :
    (h - r + 1) - 1 = h - r := by omega
theorem extend_width (h h' r : Nat) (hr : r ≤ h) (hh : h ≤ h') :
    h' - r = (h - r) + (h' - h) := by omega
def IsUnitDown (xs : List Int) : Prop := ∀ x ∈ xs, -1 ≤ x
def downCount : List Int → Nat
  | [] => 0
  | x :: xs => (if x = -1 then 1 else 0) + downCount xs
theorem negative_sum_bound (xs : List Int) (h : IsUnitDown xs) :
    -(xs.sum) ≤ (downCount xs : Int) := by
  induction xs with
  | nil => simp [downCount]
  | cons x xs ih =>
    have hx : -1 ≤ x := h x (by simp)
    have ht : IsUnitDown xs := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, downCount]
    split <;> omega
theorem quadratic_rearrangement (z r w : Int)
    (h : r*r - (1-(w-1)*z)*r+z=0) :
    z*(1+(w-1)*r)=r*(1-r) := by grind
theorem crossing_factor (r w : Int) :
    (1-r)*(1-r)-w*r*r = 1-2*r-(w-1)*r*r := by grind
theorem binomial_coefficient_algebra (n j s t u : Int)
    (h1 : n*t=(n-j)*s) (h2 : n*u=j*s) :
    n*((n+2)*s+(n-2)*(u-t)) = 2*n*(j*s+2*t) := by grind
#print axioms corner_addability
#print axioms ordinary_placements
#print axioms extend_width
#print axioms negative_sum_bound
#print axioms quadratic_rearrangement
#print axioms crossing_factor
#print axioms binomial_coefficient_algebra
end CircularStrip47
