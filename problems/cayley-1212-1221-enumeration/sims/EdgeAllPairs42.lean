import Std

namespace EdgeAllPairs42

-- Denominator-cleared adjacent mode numerators.
theorem lowerModeNumerator (i t : Int) :
    (2*t-i+1)*(2*t-i)-4*t*(t-i+1) = i*(i-1)-2*t := by
  grind

theorem upperModeNumerator (i t : Int) :
    (2*t+i+1)*(2*t+i+2)-4*(t+1)*(t+i+1) = i*(i-1)-2*(t+1) := by
  grind

-- Step-ratio numerators at two ordered split parameters.
theorem lowerStepOrder (i a c : Int) :
    (c-i)*(2*a-i-1)-(a-i)*(2*c-i-1) = (c-a)*(i-1) := by
  grind

theorem upperSummandOrder (j a c : Int) :
    (2*c+j)*(a+j+1)-(2*a+j)*(c+j+1) = (c-a)*(j+2) := by
  grind

-- Difference between the baseline fractions at the two triangular indices.
theorem forwardGap (i : Int) :
    (i+1)*(i*i+1)-(i-1)*(i*i+i+2) = i*i+3 := by
  grind

theorem reverseGap (i : Int) :
    (i-1)*(i*i+3*i+4)-(i+1)*(i*i-2*i-1) = 3*i*i+4*i-3 := by
  grind

-- Exponential bounds used beyond the finite triangular comparisons.
theorem forwardExpStep (i : Nat) (hi : 3 ≤ i) :
    2*((i+1)*(i+1)+(i+1)+4) ≤ 3*(i*i+i+4) := by
  have h := Nat.mul_le_mul_right i hi
  grind

theorem forwardExp (n : Nat) :
    ((n+10)*(n+10)+(n+10)+4)*2^(n+10) < 2*3^(n+10) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : n.succ + 10 = (n+10).succ := by omega
    rw [he, Nat.pow_succ, Nat.pow_succ]
    have hs := forwardExpStep (n+10) (by omega)
    have hm := Nat.mul_le_mul_right (2^(n+10)) hs
    have hl := Nat.mul_lt_mul_of_pos_right ih (show 0 < 3 by decide)
    grind

theorem reverseExp (n : Nat) :
    (n+3)*(n+3)+3*(n+3)+4 < 6*(2^(n+3)-1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : n.succ+3 = (n+3).succ := by omega
    rw [he, Nat.pow_succ]
    have hp : 0 < 2^(n+3) := Nat.pow_pos (by decide)
    grind

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def ch (n k : Nat) : Nat := if k ≤ n then fac n / (fac k * fac (n-k)) else 0

def tri (i : Nat) := i*(i-1)/2

def forwardCheck (i : Nat) : Bool :=
  let a := tri i
  let c := tri (i+1)+1
  -- A_{i+1}(c)/A_i(c) > B_{i+1}(a)/B_i(a)
  (2*(2^(i+1)-1)*(c-i)*(ch (2*a+i) a-ch (2*a) a)) >
    ((2^i-1)*(2*c-i-1)*(ch (2*a+i+1) a-ch (2*a) a))

-- Small cases below the simple exponential bound for i >= 10.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forwardSmall : (List.range' 2 8).all forwardCheck = true := by decide

def upperModeCheck (i : Nat) : Bool :=
  let t := tri i+1
  4*ch (2*t+i) t ≥ (i*(i+1)+4)*ch (2*t) t

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem upperSmall : (List.range' 1 6).all upperModeCheck = true := by decide

#print axioms lowerModeNumerator
#print axioms upperModeNumerator
#print axioms lowerStepOrder
#print axioms upperSummandOrder
#print axioms forwardGap
#print axioms reverseGap
#print axioms forwardExpStep
#print axioms forwardExp
#print axioms reverseExp
#print axioms forwardSmall
#print axioms upperSmall
end EdgeAllPairs42
