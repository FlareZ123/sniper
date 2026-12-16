import Std.Tactic

namespace FanoCrossSlack2

/-- The nonnegative slack in min-superadditivity, as two one-sided terms.
The mixed coordinates are a,b; the symmetric-block coordinates are c,d. -/
theorem min_split (a b c d : Nat) :
    min (a+c) (b+d) = min a b + min c d +
      ((a-b) - (a+c-(b+d))) + ((b-a) - (b+d-(a+c))) := by
  omega

/-- A lower bound using an interval for each mixed coordinate. -/
theorem interval_slack (a b c d lA uA lB uB : Nat)
    (ha : lA ≤ a) (ha' : a ≤ uA) (hb : lB ≤ b) (hb' : b ≤ uB) :
    min a b + min c d +
      (lA-uB-(a+c-(b+d))) + (lB-uA-(b+d-(a+c))) ≤
      min (a+c) (b+d) := by
  omega

/-- Nonnegative star residual overlap beyond aligned equalities and swaps.
This scalar implication is used after a combinatorial matching count. -/
theorem split_budget (I J U X W L C : Nat)
    (h : I = J+U+X) (hu : W+L ≤ U) (hc : C ≤ X) :
    J+W+L+C ≤ I := by omega

/-- A per-color lower affine envelope of the Fano mixed layer penalty. -/
def delta (a b : Nat) : Nat := 6*a+a*a+b*b-a*b

theorem delta_cuts (a b : Nat) (hb : b ≤ 2) (ha : a ≤ 2*b) :
    b ≤ delta a b ∧ 6*a+b ≤ delta a b ∧
      5*a+3*b ≤ delta a b+2 := by
  have h1 : a ≤ 4 := by omega
  have hb' : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  have ha' : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by omega
  rcases hb' with rfl | rfl | rfl <;>
    rcases ha' with rfl | rfl | rfl | rfl | rfl <;>
    (first | contradiction | decide | omega)

#print axioms min_split
#print axioms interval_slack
#print axioms split_budget
#print axioms delta_cuts
end FanoCrossSlack2
