import Std
namespace StarClosure87

def PairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem adjacent_parity (a b c d e f : Nat)
    (h1 : PairEq a b b c) (h2 : PairEq b c c d)
    (h3 : PairEq c d d e) (h4 : PairEq d e e f)
    (hn : ¬ (a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f)) :
    a = c ∧ c = e ∧ b = d ∧ d = f ∧ a ≠ b := by
  unfold PairEq at *
  omega

theorem distinct_adjacent_traces (l2 l3 l4 : Int) (h : l2 ≠ l4) :
    l2 + l3 ≠ l3 + l4 := by omega

def cost (exact : Bool) : Nat := if exact then 1 else 2
def extra (e1 e2 e3 : Bool) : Nat := if e1 || e2 || e3 then 0 else 1
def centerCost (x1 x2 x3 e1 e2 e3 : Bool) : Nat :=
  cost x1 + cost x2 + cost x3 + extra e1 e2 e3

-- A deficient leaf has cost two; if a second leaf is also deficient,
-- the projection bound forces exactness at the third, at any high rank.
theorem two_deficits_force_exact (x e1 e2 e3 : Bool)
    (h : centerCost false false x e1 e2 e3 ≤ 5) :
    x = true ∧ (e1 || e2 || e3) = true := by
  cases x <;> cases e1 <;> cases e2 <;> cases e3 <;> simp_all [centerCost, cost, extra]

-- If the first two deficient leaves have no unit-center witness at all,
-- eligibility must occur at the third, which is exact.
theorem two_deficits_force_exact_eligible (x e : Bool)
    (h : centerCost false false x false false e ≤ 5) :
    x = true ∧ e = true := by
  cases x <;> cases e <;> simp_all [centerCost, cost, extra]

-- One deficient leaf already forces cost >=4. Cost four is possible
-- only when both remaining leaves are exact and some eligibility exists.
theorem four_cost_with_deficit (x y e f : Bool)
    (h : centerCost false x y false e f ≤ 4) :
    x = true ∧ y = true ∧ (e || f) = true := by
  cases x <;> cases y <;> cases e <;> cases f <;> simp_all [centerCost, cost, extra]

theorem deficit_lower (x y e f : Bool) :
    4 ≤ centerCost false x y false e f := by
  cases x <;> cases y <;> cases e <;> cases f <;> decide

-- Lifting a deficient leaf to its unit rank changes cost by exactly one
-- if eligibility is unchanged; in particular this holds if its group
-- has no unit-center witness.
theorem ineligible_deficit_lift (x y e f : Bool) :
    centerCost false x y false e f = centerCost true x y false e f + 1 := by
  cases x <;> cases y <;> cases e <;> cases f <;> decide

theorem two_eligible_deficits_cost (e : Bool) :
    centerCost false false true true true e = 5 := by cases e <;> decide

theorem one_eligible_deficit_cost (e f : Bool) :
    centerCost true false true e true f = 4 := by cases e <;> cases f <;> decide

theorem owner_only_deficit_cost :
    centerCost false false true false false true = 5 ∧
    centerCost true false true false false true = 4 := by decide

-- Scalar base (5,5) cannot be congruent to any pair containing grade 4.
theorem scalar_five_conflict (r4 r5 s : Nat) (h : r4 ≠ r5) :
    ¬ PairEq r4 s r5 r5 := by unfold PairEq; omega

#print axioms adjacent_parity
#print axioms distinct_adjacent_traces
#print axioms two_deficits_force_exact
#print axioms two_deficits_force_exact_eligible
#print axioms four_cost_with_deficit
#print axioms deficit_lower
#print axioms ineligible_deficit_lift
#print axioms two_eligible_deficits_cost
#print axioms one_eligible_deficit_cost
#print axioms owner_only_deficit_cost
#print axioms scalar_five_conflict
end StarClosure87
