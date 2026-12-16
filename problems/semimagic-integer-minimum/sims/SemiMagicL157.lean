import Std.Tactic
set_option warningAsError true
namespace SemiMagicL157

def absZ (a : Int) : Int := if 0 ≤ a then a else -a

theorem entry_bound (a s : Int) : 4 * absZ a ≤ absZ a + 2 * absZ (s-a) + absZ (2*s+a) := by
  unfold absZ
  split <;> split <;> split <;> omega

def dist (x a b : Int) : Int := max 0 (max (a-x) (x-b))

theorem cost_identity (x s : Int) : absZ x + absZ (s-x) = absZ s + 2 * dist x (min 0 s) (max 0 s) := by
  unfold absZ dist
  omega

theorem interval (x a b c d D : Int) (hab : a ≤ b) (hcd : c ≤ d) :
  dist x a b + dist x c d ≤ D ↔
    0 ≤ D ∧ a-d ≤ D ∧ c-b ≤ D ∧ a-D ≤ x ∧ c-D ≤ x ∧ a+c-D ≤ 2*x ∧
      x ≤ b+D ∧ x ≤ d+D ∧ 2*x ≤ b+d+D := by
  unfold dist
  omega

def rows : List (List Int) := [[-31,-7,-3,31],[-31,-7,-3,31],[-1,-7,-1,-1],[53,11,-3,-71]]
theorem row_sums : rows.map List.sum = [-10,-10,-10,-10] := by decide
theorem column_sums : (List.range 4).map (fun i => (rows.map (fun r => r[i]!)).sum) = [-10,-10,-10,-10] := by decide
theorem literal_norm : (rows.flatten.map absZ).sum = 292 := by decide
end SemiMagicL157
#print axioms SemiMagicL157.entry_bound
#print axioms SemiMagicL157.cost_identity
#print axioms SemiMagicL157.interval
#print axioms SemiMagicL157.row_sums
#print axioms SemiMagicL157.column_sums
#print axioms SemiMagicL157.literal_norm
