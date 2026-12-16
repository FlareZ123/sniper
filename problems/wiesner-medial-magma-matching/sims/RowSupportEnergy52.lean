import Std

def bit (b : Bool) : Nat := if b then 1 else 0

def pos (n : Nat) : Bool := decide (n > 0)

/-- One pair of rows pays for the common own-heavy bit and, independently,
    for receiving the same off-heavy colour in both rows. -/
theorem pairwise_min_bound (ownX ownY : Bool) (incomingX incomingY : Nat) :
    min (bit ownX + incomingX) (bit ownY + incomingY) >=
      bit (ownX && ownY) + bit (pos incomingX && pos incomingY) := by
  apply Nat.le_min.mpr
  constructor
  all_goals
    cases ownX <;> cases ownY <;>
      by_cases hx : incomingX > 0 <;> by_cases hy : incomingY > 0 <;>
      simp [bit, pos, hx, hy] <;> omega

/-- A non-heavy row receiving a colour overlaps every own-heavy row in it. -/
theorem rescue_against_heavy (incomingHeavy incomingRescue : Nat)
    (hRescue : 0 < incomingRescue) :
    min (1 + incomingHeavy) incomingRescue >= 1 := by
  apply Nat.le_min.mpr
  constructor <;> omega

/-- Two own-heavy rows that both receive the colour pay one unit beyond
    the baseline common own-heavy bit. -/
theorem two_active_heavy_rows_pay_one (x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    min (1 + x) (1 + y) >= 2 := by
  apply Nat.le_min.mpr
  constructor <;> omega

/-- Two non-heavy rows that both receive the same colour contribute one
    additional unit of overlap. -/
theorem two_rescue_rows_pay_one (x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    min x y >= 1 := by
  apply Nat.le_min.mpr
  constructor <;> omega

#print axioms pairwise_min_bound
#print axioms rescue_against_heavy
#print axioms two_active_heavy_rows_pay_one
#print axioms two_rescue_rows_pay_one
