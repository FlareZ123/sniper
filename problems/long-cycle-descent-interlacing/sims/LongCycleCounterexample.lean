import Std

namespace LongCycleCounterexample

/-- Insert x in each position of a list. -/
def inserts (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (inserts x ys).map (fun zs => y :: zs)

/-- All orders of the given distinct vertices. -/
def orders : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (orders xs).flatMap (inserts x)

/-- Each n-cycle has a unique cycle notation starting at vertex 0. -/
def cycles (n : Nat) : List (List Nat) :=
  (orders ((List.range (n-1)).map (·+1))).map (fun xs => 0 :: xs)

/-- One-line notation for the permutation represented by a cyclic word. -/
def oneLine (n : Nat) (cyc : List Nat) : List Nat :=
  let edges := cyc.zip (cyc.drop 1 ++ cyc.take 1)
  (List.range n).map fun i =>
    match edges.find? (fun p => p.1 == i) with
    | some p => p.2
    | none => n

/-- Descents of the ordinary one-line permutation. -/
def descents (xs : List Nat) : Nat :=
  (xs.zip (xs.drop 1)).countP (fun p => p.1 > p.2)

/-- Coefficients in increasing order for n-cycle descents. -/
def coeffs (n : Nat) : List Nat :=
  let ds := (cycles n).map (fun c => descents (oneLine n c))
  (List.range n).map fun d => ds.countP (· == d)

set_option maxHeartbeats 0 in
theorem five_counts : coeffs 5 = [0,6,12,6,0] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem six_counts : coeffs 6 = [0,9,53,47,11,0] := by decide

/-- Polynomial evaluation using Horner's rule on ascending coefficients. -/
def eval (c : List Nat) (x : Int) : Int :=
  c.foldr (fun (a : Nat) (y : Int) => (a : Int) + x*y) 0

/-- The nonzero value is incompatible with the forced common double root. -/
theorem eval_six_neg_one : eval (coeffs 6) (-1) = 8 := by
  rw [six_counts]
  decide

/-- The factor 6*x*(x+1)^2 can also be read off directly from five_counts. -/
theorem eval_five_neg_one : eval (coeffs 5) (-1) = 0 := by
  rw [five_counts]
  decide

def derivative (c : List Nat) : List Nat :=
  ((List.range c.length).zip c).drop 1 |>.map (fun p => p.1*p.2)

theorem eval_five_derivative_neg_one : eval (derivative (coeffs 5)) (-1) = 0 := by
  rw [five_counts]
  decide

end LongCycleCounterexample
