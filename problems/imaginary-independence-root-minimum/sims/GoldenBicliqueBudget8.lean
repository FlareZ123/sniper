import Std

namespace GoldenBudget

def cost : List (Nat × Nat) → Nat
  | [] => 0
  | x :: xs => x.1 + cost xs

def reward : List (Nat × Nat) → Nat
  | [] => 0
  | x :: xs => x.2 + reward xs

/-- The unbounded budget recurrence bounds every actual list of items.
    No attainment or relaxation sufficiency is assumed. -/
theorem envelope_sound (F : Nat → Nat) (allowed : Nat → Nat → Prop)
    (step : ∀ c v m, allowed c v → c ≤ m → v + F (m - c) ≤ F m)
    (xs : List (Nat × Nat)) (M : Nat)
    (valid : ∀ x ∈ xs, allowed x.1 x.2) (hc : cost xs ≤ M) :
    reward xs ≤ F M := by
  induction xs generalizing M with
  | nil => simp [reward]
  | cons x xs ih =>
    have hx : allowed x.1 x.2 := valid x (by simp)
    have hxs : ∀ y ∈ xs, allowed y.1 y.2 := by
      intro y hy
      exact valid y (by simp [hy])
    simp only [cost] at hc
    have h1 : x.1 ≤ M := by omega
    have h2 : cost xs ≤ M - x.1 := by omega
    have hb := ih (M - x.1) hxs h2
    simp only [reward]
    exact Nat.le_trans (Nat.add_le_add (Nat.le_refl _) hb) (step x.1 x.2 M hx h1)

/-- Abstract one-copy upgrade DP. Each slot contains finitely many allowed
    cost/gain pairs. An actual list of choices uses exactly one per slot. -/
def ucost : List (Nat × Int) → Nat
  | [] => 0
  | x :: xs => x.1 + ucost xs

def ugain : List (Nat × Int) → Int
  | [] => 0
  | x :: xs => x.2 + ugain xs

inductive Picks : List (List (Nat × Int)) → List (Nat × Int) → Prop where
  | nil : Picks [] []
  | cons {opts rest x xs} : x ∈ opts → Picks rest xs → Picks (opts :: rest) (x :: xs)

theorem upgrade_sound (D : List (List (Nat × Int)) → Nat → Int)
    (zero : ∀ m, 0 ≤ D [] m)
    (step : ∀ opts rest x m, x ∈ opts → x.1 ≤ m →
      x.2 + D rest (m - x.1) ≤ D (opts :: rest) m)
    {slots : List (List (Nat × Int))} {xs : List (Nat × Int)}
    (p : Picks slots xs) (M : Nat) (hc : ucost xs ≤ M) :
    ugain xs ≤ D slots M := by
  induction p generalizing M with
  | nil => simpa [ugain] using zero M
  | @cons opts rest x xs hx hp ih =>
    simp only [ucost] at hc
    have h1 : x.1 ≤ M := by omega
    have h2 : ucost xs ≤ M - x.1 := by omega
    have hb := ih (M - x.1) h2
    simp only [ugain]
    exact Int.le_trans (Int.add_le_add (Int.le_refl _) hb) (step opts rest x M hx h1)

/-- Each positive-cost upgrade consumes at least one unit of budget. -/
def active : List (Nat × Int) → Nat
  | [] => 0
  | x :: xs => (if x.1 = 0 then 0 else 1) + active xs

theorem active_le_cost (xs : List (Nat × Int)) : active xs ≤ ucost xs := by
  induction xs with
  | nil => simp [active, ucost]
  | cons x xs ih =>
    simp only [active, ucost]
    split <;> omega

/-- Local monotonicity and lost-slot constraints imply the DP predecessor interval. -/
theorem predecessor_interval (oldSize newSize oldDeg newDeg : Nat)
    (hsize : newSize ≤ oldSize) (hmono : newDeg ≤ oldDeg)
    (hlost : oldDeg - newDeg ≤ oldSize - newSize) :
    newDeg ≤ oldDeg ∧ oldDeg ≤ newDeg + (oldSize - newSize) := by
  omega

/-- Pascal recursion with out-of-range values zero. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

/-- Exact averaging weights for the twelve prefix cases in the theorem. -/
theorem prefix_weight_small : ∀ h : Fin 5, ∀ t : Fin 5,
    t.val ≤ h.val → choose h.val t.val * factorial t.val * factorial (h.val - t.val) = factorial h.val := by
  decide

#print axioms envelope_sound
#print axioms upgrade_sound
#print axioms active_le_cost
#print axioms predecessor_interval
#print axioms prefix_weight_small

end GoldenBudget
