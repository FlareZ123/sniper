import Std
namespace ZeroCenter87

-- At an odd primary, an occurrence maximum repeated at least twice
-- permits rank zero.  With the two copies of U and singletons E,F,
-- failure to attain zero therefore means one of E,F is strictly largest.
def zeroPossible (u e f : Nat) : Prop :=
  (e ≤ u ∧ f ≤ u) ∨ (e = f ∧ u ≤ e)

theorem unique_exact_center_max (u e f : Nat) (hef : f ≤ e)
    (h : ¬ zeroPossible u e f) : u < e ∧ f < e := by
  unfold zeroPossible at h
  omega

theorem positive_exact_center_max (u e f : Nat) (hef : f ≤ e)
    (h : ¬ zeroPossible u e f) : 0 < e := by
  have := unique_exact_center_max u e f hef h
  omega

-- A repeated maximum makes the attainable zero-centre rank condition true.
def pairPairSingleZero (a b c : Nat) : Prop := c ≤ max a b

theorem duplicate_max_exact (u e f : Nat) (hef : f ≤ e)
    (h : ¬ zeroPossible u e f) : pairPairSingleZero u e f := by
  unfold pairPairSingleZero
  omega

-- Both pairs can independently cancel in an inactive primary coordinate.
def twoPairsReach (a b x : Nat) : Prop := x ≤ max a b

theorem two_pairs_cancel (a b : Nat) : twoPairsReach a b 0 := by
  unfold twoPairsReach; omega

-- At least two deficiencies plus an exact owner and a projection bound
-- force five at the centre-unit cell and an eligible group.
def cost (exact : Bool) : Nat := if exact then 1 else 2
def extra (e1 e2 e3 : Bool) : Nat := if e1 || e2 || e3 then 0 else 1
def centerCost (x1 x2 x3 e1 e2 e3 : Bool) : Nat :=
  cost x1 + cost x2 + cost x3 + extra e1 e2 e3

theorem forced_five (e1 e2 e3 : Bool)
    (h : centerCost false false true e1 e2 e3 ≤ 5) :
    centerCost false false true e1 e2 e3 = 5 ∧ (e1 || e2 || e3) = true := by
  cases e1 <;> cases e2 <;> cases e3 <;> simp_all [centerCost, cost, extra]

theorem retaining_eligible_lift (e1 e2 e3 : Bool)
    (h : (e2 || e3) = true) : centerCost true false true e1 e2 e3 = 4 := by
  cases e1 <;> cases e2 <;> cases e3 <;> simp_all [centerCost, cost, extra]

theorem owner_eligibility (e : Bool)
    (h : centerCost false false true false false e ≤ 5) : e = true := by
  cases e <;> simp_all [centerCost, cost, extra]

-- Four-coordinate rank distance is at most two when two specified
-- coordinates agree, independently of numerical exponent sizes.
def rankDistance (p q s r p' q' s' r' : Nat) : Nat :=
  (if p = p' then 0 else 1) + (if q = q' then 0 else 1) +
  (if s = s' then 0 else 1) + (if r = r' then 0 else 1)

theorem two_matching_ranks (p q s r p' s' : Nat) :
    rankDistance p q s r p' q s' r ≤ 2 := by
  unfold rankDistance
  simp
  split <;> split <;> omega

#print axioms unique_exact_center_max
#print axioms positive_exact_center_max
#print axioms duplicate_max_exact
#print axioms two_pairs_cancel
#print axioms forced_five
#print axioms retaining_eligible_lift
#print axioms owner_eligibility
#print axioms two_matching_ranks
end ZeroCenter87
