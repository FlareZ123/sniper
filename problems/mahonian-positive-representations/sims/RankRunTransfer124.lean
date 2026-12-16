import Std

namespace RankRunTransfer124

/-- The state of one increasing run just before reading the next rank. -/
inductive Status where
  | unstarted | active | ended
  deriving DecidableEq, Repr

def unstarted (xs : List Status) : Nat := xs.countP (· == .unstarted)
def active (xs : List Status) : Nat := xs.countP (· == .active)
def unfinished (xs : List Status) : Nat := xs.countP (· != .ended)

theorem unfinished_split (xs : List Status) :
    unfinished xs = unstarted xs + active xs := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    cases h <;> simp [unfinished, unstarted, active] at * <;> omega

theorem unstarted_append (xs ys : List Status) :
    unstarted (xs ++ ys) = unstarted xs + unstarted ys := by
  simp [unstarted, List.countP_append]

theorem active_append (xs ys : List Status) :
    active (xs ++ ys) = active xs + active ys := by
  simp [active, List.countP_append]

/-- The descent-top and descent-bottom charges for a non-first run letter. -/
theorem rank_charge (left right : List Status) :
    unfinished left + unstarted right =
      unstarted (left ++ [.active] ++ right) + active left := by
  rw [unfinished_split, unstarted_append, unstarted_append]
  simp [unstarted]
  omega

/-- A first letter of a run contributes one less than the global number
of unstarted runs, plus the number of earlier active runs. -/
theorem rank_charge_first (left right : List Status) :
    unfinished left + unstarted right + 1 =
      unstarted (left ++ [.unstarted] ++ right) + active left := by
  rw [unfinished_split, unstarted_append, unstarted_append]
  simp [unstarted]
  omega

/-- Active run labels have strictly increasing loop weights in their
positional order.  `h` is the same local correction in both bulk cells. -/
theorem loop_gap (left middle : List Status) (u : Nat) (h : Int) :
    (Int.ofNat (u + active (left ++ [.active] ++ middle)) + h) =
      (Int.ofNat (u + active left) + h) + (1 + Int.ofNat (active middle)) := by
  rw [active_append, active_append]
  simp [active]
  omega

/-- Potential along a stable bulk phase: both comparison bits are monotone,
so a strict update spends at least one of two available bit increments. -/
theorem bulk_tag_progress (a b a' b' : Nat)
    (ha : a ≤ a') (hb : b ≤ b') (hd : a ≠ a' ∨ b ≠ b') :
    a + b + 1 ≤ a' + b' := by omega

theorem nonloop_run_bound (marks changes : Nat)
    (hm : marks ≤ 4) (hc : changes ≤ 2) : marks + changes ≤ 6 := by omega

/-- Deleting a self-loop preserves the endpoint state.  A nonnegative
loop weight cannot lower the score below that of the loop-free path. -/
theorem erase_loop_cost (base loopSum : Int) (h : 0 ≤ loopSum) :
    base ≤ base + loopSum := by omega

/-- Score truncation is sound after shortest-distance reweighting. -/
theorem reduced_cost (w p q : Int) (h : p ≤ w + q) :
    0 ≤ w + q - p := by omega

theorem reweight_two_edges (a b p q r : Int) :
    (a + q - p) + (b + r - q) = a + b + r - p := by omega

theorem truncate_nonneg (spent next budget : Int)
    (h : 0 ≤ next) (h' : budget < spent) : budget < spent + next := by omega

/-- Arithmetic part of the compressed base-score bound. -/
theorem chamber_lower_bound (r n : Nat) (m h t u v c B : Int)
    (hn : 4 ≤ n) (hr : n ≤ 6*r)
    (hm : ((r : Int) * ((r : Int) - 1))/2 ≤ m)
    (hh : ((n : Int) - 4)*(t+u+v)+c ≤ h)
    (hB : -B ≤ t+u+v) (hb : 0 ≤ B) :
    ((r : Int) * ((r : Int) - 1))/2 - (6*(r : Int)-4)*B + c ≤ m+h := by
  have nn : 0 ≤ (n : Int) - 4 := by omega
  have mul1 := Int.mul_le_mul_of_nonneg_left hB nn
  have nr : (n : Int) - 4 ≤ 6*(r : Int) - 4 := by omega
  have mul2 := Int.mul_le_mul_of_nonneg_right nr hb
  rw [Int.mul_neg] at mul1
  omega

#print axioms unfinished_split
#print axioms rank_charge
#print axioms rank_charge_first
#print axioms loop_gap
#print axioms bulk_tag_progress
#print axioms nonloop_run_bound
#print axioms erase_loop_cost
#print axioms reduced_cost
#print axioms reweight_two_edges
#print axioms truncate_nonneg
#print axioms chamber_lower_bound

end RankRunTransfer124
