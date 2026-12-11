import Std
namespace AngularCyclicRows35
theorem singleton_budget : ∀ n : Nat, n ≤ 6 → ∀ s : Nat, 1 ≤ s → s ≤ n → 3 * (n - s) + s ≤ 16 := by omega
theorem at_most_five : ∀ n : Nat, n ≤ 5 → 3 * n ≤ 15 := by omega
theorem two_triangles_group : 4 + 4 * 3 = 16 := by decide
theorem two_pure_group : 2 + 4 * 3 ≤ 16 := by decide
theorem one_pure_one_mixed_group : 4 + 4 * 3 = 16 := by decide
def cost (n : Nat) : Nat := if n ≤ 1 then 3*n else 4
def allCounts (m n : Nat) : List (List Nat) :=
  match m with
  | 0 => if n == 0 then [[]] else [] 
  | m+1 => (List.range (n+1)).flatMap fun k => (allCounts m (n-k)).map (k :: ·)
theorem all_mixed_counts : ((allCounts 5 6).all fun l => (l.map cost).sum ≤ 16) = true := by decide +kernel
theorem row_even_budget : ∀ m : Nat, m ≤ 5 → 2 * (m + 3) ≤ 16 := by omega
#print axioms singleton_budget
#print axioms all_mixed_counts
#print axioms row_even_budget
end AngularCyclicRows35
