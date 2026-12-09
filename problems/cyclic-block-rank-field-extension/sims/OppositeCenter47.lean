import Std

namespace Center47

/-- The two agreement-space quotas can fit exactly under the dimension bounds. -/
theorem agreement_budget (p q ra rc h z w u v : Nat)
    (hra : ra ≤ q) (hrc : rc ≤ p) (hker : h + z ≤ q)
    (himg : w + rc ≤ p) (hu : u ≤ q) (hv : v ≤ p)
    (hlocalA : q - ra ≤ u) (hlocalC : p - rc ≤ v)
    (htotal : h + z + w ≤ u + v) :
    q - u ≤ ra ∧ p - v ≤ rc ∧
      (q - u) - ((q - h - z) + (p - w - rc)) ≤ rc - (p - v) := by
  omega

/-- Conversely the dimension inequality forces the joint rank budget. -/
theorem budget_necessary (p q rc h z w u v : Nat)
    (hker : h + z ≤ q) (himg : w + rc ≤ p)
    (hu : u ≤ q) (hv : v ≤ p) (hm : p - v ≤ rc)
    (hc : (q - u) - ((q - h - z) + (p - w - rc)) ≤ rc - (p - v)) :
    h + z + w ≤ u + v := by
  omega

/-- Clamping budgets does not change the feasible region. -/
theorem clamp_budget (p q na nc h z w u v : Nat)
    (hna : na ≤ q) (hnc : nc ≤ p)
    (hzq : h + z ≤ q) (hwp : w ≤ nc)
    (hzp : h + w ≤ p) (hzna : z ≤ na)
    (ha : na ≤ u) (hc : nc ≤ v) (ht : h + z + w ≤ u + v) :
    na ≤ min u q ∧ nc ≤ min v p ∧ h + z + w ≤ min u q + min v p := by
  omega

/-- The rank in the completed rectangular cross is the maximum possible rank. -/
theorem cross_rank (p q m : Nat) (hp : m ≤ p) (hq : m ≤ q) :
    m + min (q - m) (p - m) = min p q := by
  omega

/-- Local capacity at a rectangular defect is the same from both paths. -/
theorem local_capacity (p q r a : Nat) (hp : p ≤ r) (hq : q ≤ r)
    (ha : a ≤ min p q) :
    (q - a ≤ r - p) ↔ (p + q - a ≤ r) := by
  omega

theorem local_capacity_dual (p q r a : Nat) (hp : p ≤ r) (hq : q ≤ r)
    (ha : a ≤ min p q) :
    (p - a ≤ r - q) ↔ (p + q - a ≤ r) := by
  omega

/-- Exact strict gap example in the separated-defect formula. -/
theorem old_gap : max (3+3-2) ((3+3+1+1+1+1)/2) = 5 := by decide

#print axioms agreement_budget
#print axioms budget_necessary
#print axioms clamp_budget
#print axioms cross_rank
#print axioms local_capacity
#print axioms local_capacity_dual
#print axioms old_gap
end Center47
