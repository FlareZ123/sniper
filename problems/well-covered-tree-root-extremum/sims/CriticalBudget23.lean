import Std

namespace CriticalBudget23

/-- Budget allocated to a subtree with m critical vertices. -/
def budget (b m : Nat) : Nat := 1 + (b - 1) * m

theorem sum_budget (b : Nat) (ms : List Nat) :
    (ms.map (budget b)).sum = ms.length + (b - 1) * ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp [budget, ih, Nat.mul_add]
    omega

/-- A critical parent pays for one new unit in each of b good children.
    Other (dust) children do not consume these unit charges. -/
theorem good_children_budget (b : Nat) (good dust : List Nat)
    (h : good.length = b) (hb : 1 ≤ b) :
    (good.map (budget b)).sum ≤ budget b (1 + good.sum + dust.sum) := by
  rw [sum_budget, h]
  unfold budget
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]
  omega

theorem good_children_budget_75 (good dust : List Nat)
    (h : good.length = 75) :
    (good.map (budget 75)).sum ≤ budget 75 (1 + good.sum + dust.sum) := by
  exact good_children_budget 75 good dust h (by decide)

/-- All individual child budgets are bounded by the parent's budget. -/
theorem budget_mono (b x y : Nat) (h : x ≤ y) :
    budget b x ≤ budget b y := by
  exact Nat.add_le_add_left (Nat.mul_le_mul_left (b - 1) h) 1

/-- Counts of critical vertices never exceed subtree size. -/
theorem budget_le_size (b m n : Nat) (hm : m ≤ n) :
    budget b m ≤ 1 + (b - 1) * n := by
  exact budget_mono b m n hm

#print axioms sum_budget
#print axioms good_children_budget
#print axioms good_children_budget_75
#print axioms budget_mono
#print axioms budget_le_size

end CriticalBudget23
