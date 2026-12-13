import Std
namespace KummerSections33
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- A rational guard for the last, one-sided sign test. These are literal
-- rational constants used in the proof, not decimal approximations.
theorem terminalGuard :
    let a : Rat := 89/25
    let s : Rat := 373/200
    a*a-3*a-2 < 0 ∧ a-1/(a*a)>s*s ∧
      0 < 1-2/s+1/(a*a)-1/(27*s^3) := by decide +kernel
#print axioms terminalGuard

theorem qFourthLower (a : Rat) (ha : 1 < a) :
    0 < a^2*(a^4+1) - (a^3+1)*(a^3-1) := by
  have h : 0 < a^2+1 := by
    have := Rat.mul_pos (show 0<a by grind) (show 0<a by grind)
    grind
  grind
#print axioms qFourthLower

-- Derivative of 1-2/r^1/2+1/a^2: r=a-a^-2<a, r'>1.
-- The following polynomial guard is the square of a^(3/2)>2.
theorem monotoneGuard (a : Rat) (ha : 3 ≤ a) : 4 < a^3 := by
  have h0 : 0 ≤ a-3 := by grind
  have h1 : 0 ≤ (a-3)*(a*a+3*a+9) := by
    have hs : 0 ≤ a*a := Rat.mul_nonneg (by grind) (by grind)
    exact Rat.mul_nonneg h0 (by grind)
  grind
#print axioms monotoneGuard

def term (a t : Rat) : Nat → Rat
 | 0 => 1
 | n+1 => term a t n * (-(a*a+1)*t)/(a^(n+1)+1)

def value (a t : Rat) (n : Nat) : Rat := ((List.range (n+1)).map (term a t)).foldl (· + ·) 0

def deriv (a t : Rat) (n : Nat) : Rat := ((List.range (n+1)).map (fun (j : Nat) => (j : Rat)*term a t j/t)).foldl (· + ·) 0

-- Independent rational re-evaluation of the exact source's false endpoint
-- and corrected bracket by odd-polynomial tangent, not derivative tail.
theorem falseBoundOdd5 :
    let a : Rat := 391719/100000
    let t : Rat := 2/3
    value a t 5 - 2*(deriv a t 5)^2 > 9/1000 := by decide +kernel
#print axioms falseBoundOdd5

theorem lower30Odd15 :
    let a : Rat := 3964228020707802795955864863312 / 10^30
    let t : Rat := 664701939006832196531427218343808 / 10^33
    value a t 15 > 2*(deriv a t 15)^2 := by decide +kernel
#print axioms lower30Odd15

theorem upper30Even16 :
    value (3964228020707802795955864863313 / 10^30) (664701939006832196531427218343808 / 10^33) 16 < 0 := by decide +kernel
#print axioms upper30Even16

theorem quarticUpper : value 4 (2/3) 4 = -50149/6765525 := by decide +kernel
#print axioms quarticUpper

-- A3,C derivative positive after 15/4; cubic-only case has no R4 term.
theorem cubicDerivativeGuard (a : Rat) (ha : 15/4 ≤ a) : 0 < a*a-4*a+1 := by
  have h0 : 0 ≤ a-15/4 := by grind
  have h1 : 0 ≤ a-1/4 := by grind
  have h2 := Rat.mul_nonneg h0 h1
  grind
#print axioms cubicDerivativeGuard

-- All-length geometric weighting inequalities, not finite tests.
theorem weightSecond (m : Nat) : (m+5)*(m+4) ≤ 20*2^m := by
  induction m with
  | zero => decide
  | succ m ih =>
    have hb : (m+6)*(m+5) ≤ 2*((m+5)*(m+4)) := by
      calc
        (m+6)*(m+5) ≤ (2*(m+4))*(m+5) := Nat.mul_le_mul_right (m+5) (by omega)
        _ = 2*((m+5)*(m+4)) := by ac_rfl
    calc
      (m+1+5)*(m+1+4) = (m+6)*(m+5) := by congr 1 <;> omega
      _ ≤ 2*((m+5)*(m+4)) := hb
      _ ≤ 2*(20*2^m) := Nat.mul_le_mul_left 2 ih
      _ = 20*2^(m+1) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm]
#print axioms weightSecond

end KummerSections33
