import Std

def Trit (a : Int) : Prop := -1 ≤ a ∧ a ≤ 1

-- At the mixed-mode S coordinate, its doubled value is -(a+b).
theorem support_sync (a b z : Int) (ha : Trit a) (hb : Trit b)
    (hz : 2*z = -(a+b)) : (a = 0 ↔ b = 0) := by
  unfold Trit at ha hb
  constructor <;> intro h <;> omega

-- The central equation and three half-integer obstructions determine precisely
-- the boundary tuples: all zero, or all full support with sum +/-1.
theorem star_boundary (a b c d x y z : Int)
    (ha : Trit a) (hb : Trit b) (hc : Trit c) (hd : Trit d)
    (hs : a+b+c+d=0)
    (hx : 2*x=-(a+b)) (hy : 2*y=-(a+c)) (hz : 2*z=-(a+d)) :
    (a=0 ∧ b=0 ∧ c=0 ∧ d=0) ∨
    (a≠0 ∧ b≠0 ∧ c≠0 ∧ d≠0 ∧ (b+c+d=1 ∨ b+c+d= -1)) := by
  have h1 := support_sync a b x ha hb hx
  have h2 := support_sync a c y ha hc hy
  have h3 := support_sync a d z ha hd hz
  by_cases h : a=0
  · exact Or.inl ⟨h,h1.mp h,h2.mp h,h3.mp h⟩
  · have hb' : b≠0 := fun e => h (h1.mpr e)
    have hc' : c≠0 := fun e => h (h2.mpr e)
    have hd' : d≠0 := fun e => h (h3.mpr e)
    unfold Trit at ha
    exact Or.inr ⟨h,hb',hc',hd',by omega⟩

-- Conversely the given full-support or zero tuple has an integral half-sum.
theorem admissible_pair (a b : Int) (ha : Trit a) (hb : Trit b)
    (hs : a=0 ↔ b=0) : ∃ z : Int, Trit z ∧ 2*z=-(a+b) := by
  unfold Trit at *
  have h1 : a = -1 ∨ a=0 ∨ a=1 := by omega
  have h2 : b = -1 ∨ b=0 ∨ b=1 := by omega
  rcases h1 with h|h|h <;> rcases h2 with k|k|k <;> subst a <;> subst b <;>
    first | exact ⟨-1, by decide, by decide⟩ | exact ⟨0, by decide, by decide⟩ |
      exact ⟨1, by decide, by decide⟩ | simp_all

#print axioms support_sync
#print axioms star_boundary
#print axioms admissible_pair
