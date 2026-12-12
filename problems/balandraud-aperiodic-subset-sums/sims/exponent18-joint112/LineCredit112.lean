import Std

namespace LineCredit112

/-- Fiber size and membership of the one-credit and two-credit sets. -/
abbrev Fiber := Nat × Bool × Bool

def count (b : Bool) : Nat := if b then 1 else 0

def credit (f : Fiber) : Nat := count f.2.1 + count f.2.2

def total : List Fiber → Nat
  | [] => 0
  | f :: fs => f.1 + total fs

def creditTotal : List Fiber → Nat
  | [] => 0
  | f :: fs => credit f + creditTotal fs

/-- The superposition count is valid when the second credit set is nested
in the first and both one- and two-credit lower bounds are supplied. -/
theorem perFiber (base : Nat) (f : Fiber)
    (h0 : base ≤ f.1)
    (h1 : f.2.1 = true → base + 1 ≤ f.1)
    (h2 : f.2.2 = true → f.2.1 = true ∧ base + 2 ≤ f.1) :
    base + credit f ≤ f.1 := by
  rcases f with ⟨n,x,y⟩
  cases x <;> cases y <;> simp [credit,count] at * <;> omega

theorem superpose (base : Nat) (fs : List Fiber)
    (h : ∀ f ∈ fs, base + credit f ≤ f.1) :
    base * fs.length + creditTotal fs ≤ total fs := by
  induction fs with
  | nil => simp [creditTotal,total]
  | cons f fs ih =>
    have hf := h f (by simp)
    have hs := ih (fun g hg => h g (by simp [hg]))
    simp [creditTotal,total,Nat.mul_succ]
    omega

/-- The unordered-pair count of a bin; defined without division. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

theorem bin_excess (n : Nat) : n-1 ≤ pairs n := by
  cases n with
  | zero => simp [pairs]
  | succ n => simp [pairs]

def pairTotal : List Nat → Nat
  | [] => 0
  | x :: xs => pairs x + pairTotal xs

theorem total_excess (xs : List Nat) : xs.sum ≤ xs.length + pairTotal xs := by
  induction xs with
  | nil => simp [pairTotal]
  | cons x xs ih =>
    have hx := bin_excess x
    simp [pairTotal]
    omega

theorem rankTwoEndpoint (collisions : Nat) (h : 25 ≤ 18 + collisions) :
    4 < collisions := by omega

theorem rankThreeEndpoint (collisions : Nat) (h : 25 ≤ 6 + collisions) :
    13 < collisions := by omega

#print axioms perFiber
#print axioms superpose
#print axioms bin_excess
#print axioms total_excess
#print axioms rankTwoEndpoint
#print axioms rankThreeEndpoint
end LineCredit112
