import Std

namespace DenseThreeRows70

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def c2 (n : Nat) : Nat := n * (n-1) / 2
def c3 (n : Nat) : Nat := n * (n-1) * (n-2) / 6

def deficit (c : Nat) : Nat := min c ((37+c-1)/c) - 3
def pairs (k c : Nat) : Nat :=
  (c-k%c)*c2 (k/c) + (k%c)*c2 (k/c+1)

-- Fixed direction: balanced row populations give the required local budgets.
theorem fixed_row_budgets :
    ∀ k : Fin 10, ∀ c : Fin 10, 5 ≤ k.val → 3 ≤ c.val → c.val ≤ k.val →
    (if k.val ≤ 7 then deficit c.val + pairs k.val c.val ≥
      (if k.val = 5 then 2 else 3)
     else 2 * deficit c.val + pairs k.val c.val ≥ 4) := by decide

-- The fixed-direction global budget exceeds d ≤ 14 in each K ≥ 5 case.
theorem fixed_global_budgets :
    ∀ k : Fin 10, 5 ≤ k.val →
    (if k.val ≤ 7 then
       17 * (if k.val = 5 then 2 else 3) > 14 + c2 k.val
     else 17 * 4 > 2 * 14 + c2 k.val) := by decide

-- A class has at most three trajectories in the nonglobal branch.
theorem small_class_cost : ∀ a : Fin 4, 1 ≤ a.val →
    a.val ≤ c2 a.val + 1 ∧ 2 * a.val ≤ c2 a.val + 3 := by decide

-- Plotkin inequality for the family code over three row labels.
theorem large_global_curve : ∀ h : Fin 18, ∀ k : Fin 28,
    9 ≤ h.val → 3 ≤ k.val →
    (h.val-6)*k.val ≤ 3*h.val-6 → k.val ≤ 7 := by decide

theorem global_seven_exclusion : ∀ h : Fin 18, 9 ≤ h.val →
    5*h.val > 2*c2 7 := by decide

-- Non-global curves meet either three or four high times.
-- Three and four block contributions to weighted pair incidences.
theorem weight_comparison : ∀ n : Fin 52, 37 ≤ n.val →
    2*n.val-57 ≤ 3*(n.val-27) := by decide

-- H≥10, stability H+T≥54, and maximum row-pair incidence contradict.
theorem incidence_ten : ∀ n : Fin 52, ∀ h : Fin 18,
    37 ≤ n.val → 10 ≤ h.val → 54 ≤ h.val+n.val →
    h.val*(272+c2 (n.val-34)) < c3 h.val*(2*n.val-57) := by decide

-- H=9: each of the 36 pairs requires an odd number of triple blocks;
-- so there are at most 18 four-blocks. The resulting stronger budget fails.
theorem incidence_nine : ∀ n : Fin 52, 45 ≤ n.val →
    9*(272+c2 (n.val-34)) < 180*n.val-5076 := by decide

theorem nine_triple_bound (b3 b4 : Nat)
    (ht : b3 + 4*b4 = 84) (hp : 12 ≤ b3) : b4 ≤ 18 := by omega

theorem transverse_lower (n d h : Nat)
    (hs : 68 ≤ h+n+d) (hh : h ≤ 8) : 60 ≤ n+d := by omega

#print axioms fixed_row_budgets
#print axioms fixed_global_budgets
#print axioms small_class_cost
#print axioms large_global_curve
#print axioms global_seven_exclusion
#print axioms weight_comparison
#print axioms incidence_ten
#print axioms incidence_nine
#print axioms nine_triple_bound
#print axioms transverse_lower

end DenseThreeRows70
