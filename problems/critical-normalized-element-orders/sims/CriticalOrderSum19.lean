import Std
namespace CriticalOrderSum19
def cyclicPsi (n : Nat) : Nat :=
  (List.range n).foldl (fun s i => s + n / Nat.gcd i n) 0
theorem v4_active_table :
    ∀ a : Fin 10, 3 ≤ a.val → a.val % 2 = 1 →
      (144 * (3 * cyclicPsi a.val + 4 * a.val) ≥ 31 * 16 * a.val^2 ↔
       a.val = 3) := by decide
theorem c4_active_table :
    ∀ a : Fin 19, 3 ≤ a.val → a.val % 2 = 1 →
      (144 * (3 * cyclicPsi a.val + 8 * a.val) ≥ 31 * 16 * a.val^2 ↔
       a.val = 3 ∨ a.val = 5 ∨ a.val = 7 ∨ a.val = 11) := by decide
theorem active_ratios :
    31 * 16 * 3^2 = 31 * 144 ∧
    144 * (3 * cyclicPsi 3 + 4 * 3) = 33 * 144 ∧
    144 * (3 * cyclicPsi 3 + 8 * 3) = 45 * 144 ∧
    31 * 16 * 5^2 * 927 = 775 * 144 * (3 * cyclicPsi 5 + 8 * 5) ∧
    31 * 16 * 7^2 * 1665 = 1519 * 144 * (3 * cyclicPsi 7 + 8 * 7) ∧
    31 * 16 * 11^2 * 3789 = 3751 * 144 * (3 * cyclicPsi 11 + 8 * 11) := by decide
theorem forced_ratios_exceed_c3 :
    9 * 775 > 7 * 927 ∧ 9 * 1519 > 7 * 1665 ∧ 9 * 3751 > 7 * 3789 ∧
    927 % 3 = 0 ∧ 1665 % 3 = 0 ∧ 3789 % 3 = 0 ∧
    Nat.gcd 775 927 = 1 ∧ Nat.gcd 1519 1665 = 1 ∧ Nat.gcd 3751 3789 = 1 := by decide
theorem odd_hall_bound : 11 * 25 * 144 < 31 * 16 * 81 := by decide
theorem scalar_bounds :
    13 * 81 < 25 * 63 ∧ 7 * 81 < 25 * 27 ∧ 81 < 25 * 5 ∧
    3 * 144 < 31 * 16 ∧ 11 * 144 < 31 * 80 ∧
    7 * 36 < 13 * 20 ∧ (11 * 3 + 32) * 64 < 27 * 64 * 3 := by decide
theorem joint_action_endpoint : 63 * 3600 < 211 * 1075 := by decide
#print axioms v4_active_table
#print axioms c4_active_table
#print axioms active_ratios
#print axioms forced_ratios_exceed_c3
#print axioms odd_hall_bound
#print axioms scalar_bounds
#print axioms joint_action_endpoint
end CriticalOrderSum19
