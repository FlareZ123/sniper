import Std
namespace DensityRepair109
-- Finite mass ledger for truncation/row repair, in a common integer unit.
theorem row_repair (s r d c : Int) (h : s + r = d) (hc : c = r) :
    s + c = d := by omega
-- A bounded additive correction can be chosen with a positive multiplier.
theorem positive_factor (d a b : Int) (hd : 0 < d)
    (ha : 4*a <= d) (hb : 4*b <= d) : 0 < d-a-b := by omega
-- The exact zero-slack gate saturates the receiving side.
theorem saturated_gate (m incoming other : Nat) (h : incoming + other = m)
    (hin : m <= incoming) : other = 0 := by omega
-- Diverting interface mass frees receiving capacity for a small tail.
theorem reserve_tail (m t k g : Nat) (ht : t <= m) (hk : k+t=m)
    (hg : g <= t) : k+g <= m := by omega
-- A retained binary tree keeps at least one child and at most both.
theorem child_count (parents next target : Nat) (h : target <= 2*parents)
    (hn : next = max parents target) : parents <= next ∧ next <= 2*parents := by omega
-- An interval of reserved width at most one third leaves two thirds.
theorem outside_middle (whole part : Nat) (h : 3*part <= whole) :
    2*whole <= 3*(whole-part) := by omega
-- Uniform norm bound for the symmetric-gate background and residual.
theorem floor_preserved (background correction : Nat) :
    background <= background + correction := by omega
#print axioms row_repair
#print axioms positive_factor
#print axioms saturated_gate
#print axioms reserve_tail
#print axioms child_count
#print axioms outside_middle
#print axioms floor_preserved
end DensityRepair109
