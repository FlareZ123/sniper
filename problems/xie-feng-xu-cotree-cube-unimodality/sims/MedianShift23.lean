import Std

namespace MedianShift23

-- Coefficient formulas for the three-hub tree (3,k,k).  A hub with
-- a two-edge legs has independence polynomial (1+2x)^a+x(1+x)^a.
-- The top three coefficients of the complete tree, highest first:
def deg (k : Int) : Int := 2*k+6
def next (k : Nat) : Int := 2^(k+1)+(2*(k : Int)+11)
def next2 (k : Nat) : Int :=
  9*4^k+11*2^(k+1)+3*(k : Int)*2^k+2*(k : Int)^2+21*(k : Int)+15

def shiftedNext (k : Nat) : Int := next k + deg k
-- Twice the x^(d-2) coefficient avoids an integer division.
def twiceShiftedNext2 (k : Nat) : Int :=
  2*next2 k+2*(deg k-1)*next k+deg k*(deg k-1)

def twiceDeficit (k : Nat) : Int := twiceShiftedNext2 k-2*(shiftedNext k)^2

def deficit (k : Nat) : Int :=
  5*4^k-(9*(k : Int)+36)*2^k-8*(k : Int)^2-72*(k : Int)-204

theorem base : deficit 5 = 1764 := by decide

theorem pow_square (k : Nat) : (4 : Int)^k = ((2 : Int)^k)^2 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Int.pow_succ, ih, Int.pow_succ]
    grind

theorem shift_identity (k : Nat) : twiceDeficit k = 2*deficit k := by
  unfold twiceDeficit twiceShiftedNext2 shiftedNext next next2 deg deficit
  rw [Int.pow_succ, pow_square]
  grind

theorem step_identity (k : Nat) :
    deficit (k+1) = 2*deficit k + 10*4^k-18*2^k +
      8*(k : Int)^2+56*(k : Int)+124 := by
  unfold deficit
  simp only [Int.pow_succ, Int.natCast_succ]
  grind

theorem pow_two_lower (k : Nat) : 1 ≤ (2 : Int)^k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Int.pow_succ]; omega

theorem step (k : Nat) (hk : k ≥ 5) (h : deficit k > 0) : deficit (k+1) > 0 := by
  rw [step_identity, pow_square]
  have hp : (2 : Int)^k ≥ 2 := by
    cases k with
    | zero => omega
    | succ k => rw [Int.pow_succ]; have := pow_two_lower k; omega
  have hnon := Int.mul_nonneg (show (0 : Int) ≤ (2 : Int)^k by omega)
    (show (0 : Int) ≤ 10*(2 : Int)^k-18 by omega)
  have hk0 : (0 : Int) ≤ (k : Int) := by omega
  have hsq := Int.mul_nonneg hk0 hk0
  grind

theorem nonLogConcaveShift (k : Nat) (hk : 5 ≤ k) : twiceDeficit k > 0 := by
  rw [shift_identity]
  have h : ∀ t : Nat, deficit (5+t) > 0 := by
    intro t
    induction t with
    | zero => decide
    | succ t ih => exact step (5+t) (by omega) ih
  have hh := h (k-5)
  have he : 5 + (k-5) = k := by omega
  rw [he] at hh
  omega

-- Exact instance k=5, order 30.  The univariate polynomial coefficients
-- at degrees d,d-1,d-2 (d=16) are 1,101,11965 after translating x by 1.
theorem instance5 : deg 5 = 16 ∧ shiftedNext 5 = 101 ∧
    twiceShiftedNext2 5 = 23930 ∧ twiceDeficit 5 = 3528 := by decide

#print axioms shift_identity
#print axioms step_identity
#print axioms nonLogConcaveShift
#print axioms instance5
end MedianShift23
