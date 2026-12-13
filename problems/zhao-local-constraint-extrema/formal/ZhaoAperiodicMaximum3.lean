import Std

namespace ZhaoAperiodicMaximum3

-- The three internal quotient groups have sizes 1, 2, 3.
-- A and B cannot both be occupied; w touches both terminals.
def W (u v : Bool) : Nat :=
  ([false,true].flatMap fun w =>
    [false,true].flatMap fun a =>
      [false,true].map fun b =>
        if (w && (u || v)) || (a && u) || (b && v) || (a && b)
        then 0 else (if a then 2 else 1) * (if b then 3 else 1)).foldl (· + ·) 0

theorem W00 : W false false = 12 := by decide
theorem W01 : W false true = 3 := by decide
theorem W10 : W true false = 4 := by decide
theorem W11 : W true true = 1 := by decide
theorem rankOne : W false false * W true true = W false true * W true false := by decide

def linkCount : Nat := ([false,true].flatMap fun u =>
    [false,true].flatMap fun y => [false,true].map fun v =>
      if (u && y) || (v && y) then 0 else 1).foldl (· + ·) 0

theorem linkFive : linkCount = 5 := by decide

theorem regularity : 4+1+1+1+2=9 ∧ 4+1+1+3=9 ∧ 2+4+3=9 ∧ 3+2+4=9 ∧ 1+4+4=9 := by decide

def traceScaled : Nat → Nat
  | 0 => 2
  | 1 => 10
  | n+2 => 10 * traceScaled (n+1) - 12 * traceScaled n
-- An iterative equivalent avoids the naive exponential recurrence.
def step (p : Nat × Nat) : Nat × Nat := (p.2, 10*p.2 - 12*p.1)
def A (n : Nat) : Nat := ((List.range n).foldl (fun p _ => step p) (2,10)).1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem strictDefect : A 58 ^ 56 < A 56 ^ 58 := by decide

-- Verify all 11 distinct, odd, strictly increasing gap codes for q0=56.
def gaps (t : Nat) : Nat × Nat × Nat × Nat := (1,3,2*t+5,47-2*t)
def goodGap (t : Nat) : Bool :=
  let (a,b,c,d) := gaps t
  a < b && b < c && c < d && a%2==1 && b%2==1 && c%2==1 && d%2==1 && a+b+c+d==56

theorem allEleven : (List.range 11).all goodGap = true := by decide
theorem defectGap : 1+3+5+49=58 ∧ 1<3 ∧ 3<5 ∧ 5<49 := by decide

#print axioms W00
#print axioms rankOne
#print axioms strictDefect
#print axioms allEleven
end ZhaoAperiodicMaximum3
