import Std

namespace DaoTransverseBasepoints16

-- All numbers are scalar consequences of the geometric argument. The
-- canonical-divisor entries are multiplied by 3 to stay integral.
theorem canonical_cancellation (m b eps : Int)
    (h : (m = 3 ∧ b = 1 ∧ eps = 1) ∨
         (m = 4 ∧ b = 1 ∧ eps = 0) ∨
         (m = 3 ∧ b = 3 ∧ eps = 0) ∨
         (m = 4 ∧ b = 3 ∧ eps = 1)) :
    (-b) - (3 - 2*m + 2*eps) = (if b = 1 ∧ m = 4 then 4 else 0) := by
  rcases h with h | h | h | h <;> obtain ⟨rfl,rfl,rfl⟩ := h <;> decide

theorem simple_lift_types (e c s : Nat)
    (he : e = 1 ∨ e = 3) (hc : 1 ≤ c)
    (h : e*c + 2*s ≤ 3)
    (hdiv : e = 1 → s = 0 → c % 3 = 0) :
    (e = 3 ∧ c = 1 ∧ s = 0) ∨
    (e = 1 ∧ c = 3 ∧ s = 0) ∨
    (e = 1 ∧ c = 1 ∧ s = 1) := by
  rcases he with rfl | rfl
  · by_cases hs : s = 0
    · have hmod := hdiv rfl hs
      omega
    · omega
  · omega

theorem isolated_base_resolves (m : Nat) (hm : m = 3 ∨ m = 4)
    (a : Nat) (ha : 1 ≤ a) (hmin : m ≥ 3*a) : a = 1 := by omega

theorem transverse_finite_curve (c n : Nat) (hc : 1 ≤ c)
    (h : n ≤ 16*c) : n < 25*c := by omega

theorem isolated_triple_flex_budget (through other : Nat)
    (h1 : through ≤ 9) (h2 : other ≤ 6) : through+other ≤ 15 := by omega

def Lane (d l w : Nat) : Prop :=
  l + 2*d = 16+w ∧
  (d = 0 ∨ (2 ≤ w ∧ (w = 2 → d = 3 ∧ l = 12) ∧
    (w = 3 → l ≤ 8 → 8 ≤ d)))

theorem singular_exclusion (d1 d2 d3 l1 l2 l3 w1 w2 w3 : Nat)
    (h1 : Lane d1 l1 w1) (h2 : Lane d2 l2 w2) (h3 : Lane d3 l3 w3)
    (hd : d1+d2+d3 ≤ 16) (hl : l1+l2+l3 ≤ 18) : False := by
  unfold Lane at h1 h2 h3
  omega

theorem smooth_budget_exhaustion (d1 d2 d3 l1 l2 l3 w1 w2 w3 : Nat)
    (h1 : Lane d1 l1 w1) (h2 : Lane d2 l2 w2) (h3 : Lane d3 l3 w3)
    (hd : d1+d2+d3 ≤ 16) (hl : l1+l2+l3 ≤ 24) : d1+d2+d3 = 16 := by
  unfold Lane at h1 h2 h3
  omega

theorem jacobian_basepoint_gap (a eps : Nat) (ha : 1 ≤ a) :
    2*a < 3*a+eps := by omega

theorem coefficient_four_concurrent (l d1 d2 d3 : Nat)
    (hl : l = 0) (hd : d1+d2+d3 ≤ 16)
    (h : 48 ≤ l+2*(d1+d2+d3)) : False := by omega

#print axioms canonical_cancellation
#print axioms simple_lift_types
#print axioms isolated_base_resolves
#print axioms transverse_finite_curve
#print axioms isolated_triple_flex_budget
#print axioms singular_exclusion
#print axioms smooth_budget_exhaustion
#print axioms jacobian_basepoint_gap
#print axioms coefficient_four_concurrent

end DaoTransverseBasepoints16
