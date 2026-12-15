import Std

/-! Small exact reduction for the C6 residual. No external axioms. -/
namespace C6Partition138

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def population (n1 n2 n3 n4 : Nat) : Nat := n1 + 2*n2 + 3*n3 + 4*n4

def layerExcess (n1 n2 n3 n4 : Nat) : Nat :=
  choose2 (n1+n2+n3+n4) + choose2 (n2+n3+n4) +
  choose2 (n3+n4) + choose2 n4

def loss (n1 n2 n3 n4 : Nat) : Nat :=
  choose2 (population n1 n2 n3 n4) - layerExcess n1 n2 n3 n4

-- Counts of singleton, double, triple and quadruple groups.
-- At loss at most three there is at most one nonsingleton; its size is <=3.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finiteShape : ∀ a b c d : Fin 5,
    population a.val b.val c.val d.val ≤ 4 →
    loss a.val b.val c.val d.val ≤ 3 →
    d.val = 0 ∧ b.val + c.val ≤ 1 ∧
    (c.val = 1 → a.val = 0) := by decide

-- For an allowed shape, the exact loss is binomial(L,2) minus
-- binomial(L-g,2), where g=1 for a double, 2 for a triple, else 0.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finiteLoss : ∀ a b c d : Fin 5,
    population a.val b.val c.val d.val ≤ 4 →
    loss a.val b.val c.val d.val ≤ 3 →
    loss a.val b.val c.val d.val =
      choose2 (population a.val b.val c.val d.val) -
      choose2 (population a.val b.val c.val d.val - (b.val+2*c.val)) := by decide

-- Star has e0=4; other deficits at most 2. Thus restoration charges
-- are at least 3 per star unit and 4 per other unit, plus one when
-- two or more units occupy the star. The active-star incoming reserve
-- can only increase the charge.
theorem restorationAtMostOne (fstar fother extra reserve budget : Nat)
    (hextra : 2 ≤ fstar → 1 ≤ extra)
    (hcharge : 3*fstar + 4*fother + extra + reserve ≤ budget)
    (hbudget : budget ≤ 6) : fstar+fother ≤ 1 := by
  by_cases h : 2 ≤ fstar
  · have := hextra h
    omega
  · omega

-- In the all-heavy active star case, sigma=1. Each exact tuple of
-- costs c0...c7 and deficit D has c0>=1 and total 6. The proof of
-- cost-cut transfer only uses that all real tables map to an allowed
-- tuple, and an exact threshold encoding of each cost.
theorem forbiddenTuple (actual candidate : Fin 8 → Nat)
    (actualAllowed : Prop) (hactual : actualAllowed)
    (hcandidate : (∀ z, actual z = candidate z) → ¬ actualAllowed) :
    ∃ z, actual z ≠ candidate z := by
  classical
  by_cases h : ∃ z, actual z ≠ candidate z
  · exact h
  · apply False.elim (hcandidate (fun z => Classical.byContradiction (fun hz => h ⟨z,hz⟩)) hactual)

end C6Partition138
#print axioms C6Partition138.finiteShape
#print axioms C6Partition138.finiteLoss
#print axioms C6Partition138.restorationAtMostOne
#print axioms C6Partition138.forbiddenTuple
