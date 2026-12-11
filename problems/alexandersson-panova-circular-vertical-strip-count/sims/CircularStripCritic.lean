import Std

set_option autoImplicit false

namespace CircularStripCritic

-- Index m+1 is the number of heights. These are the continuants obtained
-- independently by the excursion recurrence, not a matrix definition.
def den (a z : Int) : Nat → Int
  | 0 => 1-z
  | 1 => a-2*z
  | n+2 => a * den a z (n+1) - z * den a z n

-- Polynomial identity avoids dividing by the characteristic-root difference.
def Claim (s t : Int) (n : Nat) : Prop :=
    (s-t) * den (s+t) (s*t) n =
      s^(n+1)*(1-t)^2 - t^(n+1)*(1-s)^2

theorem claim_pair (s t : Int) (n : Nat) : Claim s t n ∧ Claim s t (n+1) := by
  induction n with
  | zero =>
    constructor <;> simp [Claim, den, Int.pow_succ] <;> grind
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨h1, ?_⟩
    unfold Claim at *
    rw [den]
    have heq : (s-t) * ((s+t) * den (s+t) (s*t) (n+1) - s*t * den (s+t) (s*t) n) =
      (s+t) * ((s-t) * den (s+t) (s*t) (n+1)) - s*t * ((s-t) * den (s+t) (s*t) n) := by grind
    rw [heq, h0, h1]
    simp only [Int.pow_succ]
    grind

theorem den_closed (s t : Int) (n : Nat) :
    (s-t) * den (s+t) (s*t) n =
      s^(n+1)*(1-t)^2 - t^(n+1)*(1-s)^2 := (claim_pair s t n).1

#print axioms den_closed

-- Exact source objects: a position-indexed cyclic sequence of length n,
-- heights 0,...,m-1, steps down by at most one. Top horizontal is unmarked.
def step (m a b : Nat) : Option Nat :=
  if b+1 < a then none else
    some (if a+1 < m ∧ a ≤ b then 1 else 0)

def cornerCount (m : Nat) (a : List Nat) : Option Nat :=
  match a with
  | [] => some 0
  | x :: xs =>
      ((x :: xs).zip (xs ++ [x])).foldlM (fun k (u,v) =>
        (step m u v).map (k + ·)) 0

def words (m : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range m).flatMap (fun x => (words m n).map (x :: ·))

def direct (m n j : Nat) : Nat :=
  ((words m n).filter (fun a => cornerCount m a == some j)).length

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, j+1 => choose n j + choose n (j+1)

-- Denominator-free checking of the identity for the wide range.
def stableEq (m n j : Nat) : Bool :=
  n * direct m n j + n * choose (2*n) (2*j) ==
    m*j*choose n j^2 + 2*n*choose n j*choose (n-1) j

-- Kernel reduction (not native_decide). Finite semantic checks only.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem wide_small :
    ((List.range 4).all fun m0 => (List.range 4).all fun n0 =>
      let m := m0+1; let n := n0+1
      if n ≤ m+1 then (List.range (n+1)).all (stableEq m n) else true) = true := by decide

-- First narrow-width correction: coefficient n*w^2 (m=n-2).
-- For m=1,n=3 only one height is allowed; the identity still works.
def firstCorrectionEq (m j : Nat) : Bool :=
  let n := m+2
  n * direct m n j + n * choose (2*n) (2*j) ==
    m*j*choose n j^2 + 2*n*choose n j*choose (n-1) j + (if j=2 then n*n else 0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem first_correction_small :
    ((List.range 3).all fun m0 => (List.range (m0+4)).all (firstCorrectionEq (m0+1))) = true := by decide

-- Next correction: (m+3)*(4*w^2 + 2*m*w^3) (m=n-3).
def secondCorrectionEq (m j : Nat) : Bool :=
  let n := m+3
  n * direct m n j + n * choose (2*n) (2*j) ==
    m*j*choose n j^2 + 2*n*choose n j*choose (n-1) j +
    (if j=2 then 4*n*n else 0) + (if j=3 then 2*m*n*n else 0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem second_correction_small :
    ((List.range 2).all fun m0 => (List.range (m0+5)).all (secondCorrectionEq (m0+1))) = true := by decide

#print axioms wide_small
#print axioms first_correction_small
#print axioms second_correction_small
end CircularStripCritic
