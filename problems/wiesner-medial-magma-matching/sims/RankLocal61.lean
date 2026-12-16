import Std

namespace RankLocal61

/-- A signed cell weight, and whether the corresponding cell is used. -/
abbrev Slot := Int × Bool

def countUsed : List Slot → Int
  | [] => 0
  | (_, b) :: xs => (if b then 1 else 0) + countUsed xs

def signedCost : List Slot → Int
  | [] => 0
  | (w, b) :: xs => (if b then w else 0) + signedCost xs

def negativeBase : List Slot → Int
  | [] => 0
  | (w, _) :: xs => min w 0 + negativeBase xs

def hinge (t : Int) : List Slot → Int
  | [] => 0
  | (w, _) :: xs => max (t-w) 0 + hinge t xs

def penalty (xs : List Slot) : Int := signedCost xs - negativeBase xs

/-- Each slot's penalty relative to selecting all negative slots is nonnegative. -/
theorem penalty_nonneg (xs : List Slot) : 0 ≤ penalty xs := by
  induction xs with
  | nil => simp [penalty, signedCost, negativeBase]
  | cons hd tl ih =>
    rcases hd with ⟨w,b⟩
    have h₀ : min w 0 ≤ 0 := Int.min_le_right _ _
    have h₁ : min w 0 ≤ w := Int.min_le_left _ _
    cases b <;> simp [penalty, signedCost, negativeBase] at * <;> omega

/-- A cardinality-sensitive lower bound, valid for every integer threshold.
Choosing a threshold at the h-th ordered weight recovers the sum of the h
smallest weights; the proof itself does not need sorting or a finite solver. -/
theorem threshold_bound (xs : List Slot) (t : Int) :
    t * countUsed xs - hinge t xs ≤ signedCost xs := by
  induction xs with
  | nil => simp [countUsed, hinge, signedCost]
  | cons hd tl ih =>
    rcases hd with ⟨w,b⟩
    have h₀ : 0 ≤ max (t-w) 0 := Int.le_max_right _ _
    have h₁ : t-w ≤ max (t-w) 0 := Int.le_max_left _ _
    cases b <;> simp [countUsed, hinge, signedCost, Int.mul_add] <;> omega

theorem penalty_threshold (xs : List Slot) (t : Int) :
    t * countUsed xs - hinge t xs - negativeBase xs ≤ penalty xs := by
  have h := threshold_bound xs t
  unfold penalty
  omega

/-- Exact dual principle: the sum of local lower bounds is at most the
available slack, after also paying every pair's overlap deficit. -/
theorem rank_slack (I cap base localPenalty deficits : Int)
    (_hI : I ≤ cap) (hD : deficits = cap-I)
    (hP : localPenalty ≤ 2*(I-base)) :
    2*deficits + localPenalty ≤ 2*(cap-base) := by omega

/-- Integer-scaled dual inequalities cannot exclude a genuine feasible
collection of rows. The finite checker supplies the pointwise lower bound. -/
theorem dual_obstruction (Q S a lower potential cost : Int)
    (hQ : 0 < Q) (hFeas : cost ≤ 2*S)
    (hDual : potential + a*lower ≤ Q*cost)
    (hStrict : 2*Q*S < potential + a*lower) : False := by
  have h := Int.mul_le_mul_of_nonneg_left hFeas (Int.le_of_lt hQ)
  have he : Q*(2*S) = 2*Q*S := by ac_rfl
  omega

#print axioms penalty_nonneg
#print axioms threshold_bound
#print axioms penalty_threshold
#print axioms rank_slack
#print axioms dual_obstruction

end RankLocal61
