import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Kummer114

/-- Coefficients of G(a,t) = F_a(-(a^2+1)t), without the alternating sign. -/
def A (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => A a n * (a*a+1)/(a^(n+1)+1)

def P (a t : Rat) (n : Nat) : Rat :=
  ((List.range (n+1)).map fun j => (-1 : Rat)^j * A a j * t^j).foldl (· + ·) 0

def D (a t : Rat) (n : Nat) : Rat :=
  ((List.range n).map fun i => (-1 : Rat)^(i+1) * (i+1 : Nat) * A a (i+1) * t^i).foldl (· + ·) 0

def B (a : Rat) : Rat := (a*a+1)/(a+1)
def C (a : Rat) : Rat := (a*a+1)^2/((a+1)*(a^3+1))
def Q3 (a : Rat) : Rat := (a^3+1)/(a*a+1)
def R4 (a : Rat) : Rat := (a*a+1)/(a^4+1)

def aBad : Rat := 391719/100000
def lo : Rat := 396422802070780279595/100000000000000000000
def hi : Rat := 396422802070780279596/100000000000000000000
def tStar : Rat := 66470193900683219653/100000000000000000000

def convexMinorant (a t : Rat) (n : Nat) : Rat := P a t n - (D a t n)^2/(2*(17/57 : Rat))

-- Exact calculations. Proof of the real-variable strong-convexity and alternating
-- truncation bridges is in the accompanying manuscript, not assumed in Lean.
theorem bad_lower_bound : convexMinorant aBad (2/3) 5 > 9/1000 := by decide +kernel

theorem bad_disk_bound : 3 ≤ B aBad ∧ C aBad/(1-R4 aBad) < 1 := by decide +kernel

theorem bad_sixth_section : P aBad (2/3) 6 > 9/1000 := by decide +kernel

theorem corrected_lower_bound : convexMinorant lo tStar 11 > 0 := by decide +kernel

theorem corrected_upper_bound : P hi tStar 12 < 0 := by decide +kernel

theorem bracket_domain : (15/4 : Rat) < aBad ∧ aBad < lo ∧ lo < hi ∧ hi < 4 ∧ 0 < tStar ∧ tStar < 1 := by decide +kernel

theorem fourth_and_tail_constants :
  (3856/50625 : Rat) < 1/12 ∧ (15424/759375 : Rat) < 1/40 ∧
  (30000/1539 : Rat)*(64/3375) < 81/100 - 2/5 ∧
  2*(241/76 : Rat)-6-5/114 = 17/57 := by decide +kernel

theorem low_cubic_guard :
  let b : Rat := 241/76
  let c : Rat := 9/10
  let t : Rat := 3/4
  let m : Rat := 9/10
  2*b-6*c ≥ m ∧ 1-b*t*(1-t)-c*t^3-(-b+2*b*t-3*c*t^2)^2/(2*m) > 0 := by decide +kernel

theorem low_disk_guard : (40/441 : Rat) < 1/10 ∧ C 3 < 9/10 ∧ C 4 < 9/10 := by decide +kernel

theorem real_part_bounds :
  Q3 (7/2) > (9/5)^2 ∧ Q3 (15/4) > (37/20)^2 ∧ Q3 4 > (19/10)^2 ∧ Q3 5 > 4 ∧
  (5/81 : Rat) < 1/10 ∧
  (1-10/9+(8/9)*(32/225) : Rat) = 31/2025 ∧
  (1-40/37+(8/9)*(1/8) : Rat) = 10/333 ∧
  (1-20/19+(8/9)*(2/25) : Rat) = 79/4275 := by decide +kernel

-- A uniform exponent-growth lemma for the infinite derivative tail.
theorem derivativeWeights (k : Nat) : (k+5)*(k+6) ≤ 30*2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h0 : k+7 ≤ 2*(k+5) := by omega
    have h : (k+6)*(k+7) ≤ 2*((k+5)*(k+6)) := by
      calc
        (k+6)*(k+7) ≤ (k+6)*(2*(k+5)) := Nat.mul_le_mul_left _ h0
        _ = 2*((k+5)*(k+6)) := by ac_rfl
    calc
      (k+1+5)*(k+1+6) = (k+6)*(k+7) := by congr 1 <;> omega
      _ ≤ 2*((k+5)*(k+6)) := h
      _ ≤ 2*(30*2^k) := Nat.mul_le_mul_left _ ih
      _ = 30*2^(k+1) := by rw [Nat.pow_succ]; omega

def lo30 : Rat := 3964228020707802795955864863312 / 10^30
def hi30 : Rat := 3964228020707802795955864863313 / 10^30
def tc30 : Rat := 664701939006832196531427218343808 / 10^33

-- Independent certificate using a lower tangent to the odd polynomial itself.
theorem lower30_independent : convexMinorant lo30 tc30 15 > 0 := by decide +kernel
theorem upper30_independent : P hi30 tc30 16 < 0 := by decide +kernel
theorem bracket30_domain : lo < lo30 ∧ lo30 < hi30 ∧ hi30 < hi ∧ 0 < tc30 ∧ tc30 < 1 := by decide +kernel

theorem secondDerivativeWeights (k : Nat) : (k+5)*(k+4) ≤ 20*2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h0 : k+6 ≤ 2*(k+4) := by omega
    calc
      (k+1+5)*(k+1+4) = (k+6)*(k+5) := by congr 1 <;> omega
      _ = (k+5)*(k+6) := by ac_rfl
      _ ≤ (k+5)*(2*(k+4)) := Nat.mul_le_mul_left _ h0
      _ = 2*((k+5)*(k+4)) := by ac_rfl
      _ ≤ 2*(20*2^k) := Nat.mul_le_mul_left _ ih
      _ = 20*2^(k+1) := by rw [Nat.pow_succ]; omega

#print axioms lower30_independent
#print axioms upper30_independent
#print axioms bracket30_domain
#print axioms secondDerivativeWeights
#print axioms bad_lower_bound
#print axioms bad_disk_bound
#print axioms bad_sixth_section
#print axioms corrected_lower_bound
#print axioms corrected_upper_bound
#print axioms bracket_domain
#print axioms fourth_and_tail_constants
#print axioms low_cubic_guard
#print axioms low_disk_guard
#print axioms real_part_bounds
#print axioms derivativeWeights
end Kummer114
