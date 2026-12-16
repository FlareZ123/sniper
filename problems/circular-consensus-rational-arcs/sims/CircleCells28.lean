import Std
namespace CircleCells28

def bit (b : Bool) : Nat := if b then 1 else 0

def mismatch (a b : Bool) : Nat := if a = b then 0 else 1

def endLabel (a : Bool) : List Bool → Bool
  | [] => a
  | b :: bs => endLabel b bs

def switches (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => mismatch a b + switches b bs

theorem switchParity (a : Bool) (bs : List Bool) :
    switches a bs % 2 = mismatch a (endLabel a bs) := by
  induction bs generalizing a with
  | nil => simp [switches, endLabel, mismatch]
  | cons b bs ih =>
    simp only [switches, endLabel]
    have hp := ih b
    generalize h : endLabel b bs = c at hp ⊢
    cases a <;> cases b <;> cases c <;>
      simp [mismatch] at hp ⊢ <;> omega

def minCost (p : Nat) (a b : Bool) : Nat :=
  p + if p % 2 = mismatch a b then 0 else 1

theorem minCostLower (p h : Nat) (a b : Bool)
    (hp : p ≤ h) (hh : h % 2 = mismatch a b) : minCost p a b ≤ h := by
  unfold minCost
  split <;> omega

theorem minCostParity (p : Nat) (a b : Bool) :
    minCost p a b % 2 = mismatch a b := by
  cases a <;> cases b <;> unfold minCost mismatch <;> simp <;> split <;> omega

theorem minCostRange (p : Nat) (a b : Bool) :
    p ≤ minCost p a b ∧ minCost p a b ≤ p + 1 := by
  unfold minCost
  split <;> omega

-- A fixed cell has prescribed 0/1 interior label; a partial cell
-- needs one transition if its entering/leaving labels differ, two otherwise.
def cellCost (isPartial : Bool) (fixed entry exit : Bool) : Nat :=
  if isPartial then (if entry = exit then 2 else 1)
  else mismatch entry fixed + mismatch fixed exit

-- Closing a partial cell to either extreme never needs additional switches.
theorem fixCellNoIncrease (f a b : Bool) :
    cellCost false f a b ≤ cellCost true f a b := by
  cases f <;> cases a <;> cases b <;> decide

-- The block formula for line lower bounds (F-type has one extra block).
theorem lineBalance (p q n t f rho : Int)
    (hq : 1 < q) (h0 : 0 ≤ rho) (h1 : rho < q)
    (h : q * (t - f) = (q - 1) * (n - 1) + rho - p) :
    t - f = ((q - 1) * n - p) / q := by
  have hpos : 0 < q := by omega
  have hh : (q - 1) * (n - 1) = (q - 1) * n - (q - 1) := by grind
  have hl : q * (t - f) ≤ (q - 1) * n - p := by omega
  have hu : (q - 1) * n - p < q * (t - f + 1) := by
    rw [Int.mul_add, Int.mul_one]
    omega
  have hle : t - f ≤ ((q - 1) * n - p) / q := by
    exact (Int.le_ediv_iff_mul_le hpos).2 (by simpa [Int.mul_comm] using hl)
  have hlt : ((q - 1) * n - p) / q < t - f + 1 := by
    exact (Int.ediv_lt_iff_lt_mul hpos).2 (by simpa [Int.mul_comm] using hu)
  omega

#print axioms switchParity
#print axioms minCostLower
#print axioms minCostParity
#print axioms minCostRange
#print axioms fixCellNoIncrease
#print axioms lineBalance
end CircleCells28
