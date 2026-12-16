import Lean
namespace Negative139

theorem envelope_identity (a c : Nat) :
  (3*a+5*c)^2*(a^2+a*c+c^2) =
  (a+c)^2*(a^2+a*c+25*c^2) +
    8*a^4+36*a^3*c+36*a^2*c^2+4*a*c^3 := by
  grind

theorem envelope_ineq (a c : Nat) :
  (a+c)^2*(a^2+a*c+25*c^2) ≤ (3*a+5*c)^2*(a^2+a*c+c^2) := by
  rw [envelope_identity]
  omega

theorem envelope_strict (a c : Nat) (h : 0 < a) :
  (a+c)^2*(a^2+a*c+25*c^2) < (3*a+5*c)^2*(a^2+a*c+c^2) := by
  rw [envelope_identity]
  have h' : 0 < 8*a^4 := Nat.mul_pos (by decide) (Nat.pow_pos h)
  omega

-- A general interval majorant for the analytic tail, as exact rational inequalities.
theorem tail42 : 5 * 10^6 * 11^42 < (16:Nat)^42 := by decide +kernel

theorem tail45 : 80000 * 65^45 < (84:Nat)^45 := by decide +kernel

theorem geometric_tail (a b C n : Nat) (hb : b > 0) (h : b ≤ a)
    (hn : C * b^n < a^n) : ∀ k : Nat, C*b^(n+k)<a^(n+k) := by
  intro k
  induction k with
  | zero => simpa using hn
  | succ k ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc]
    exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right ih hb) (Nat.mul_le_mul_left _ h)

-- Scalar inequalities used in the two cut arguments.  The bounds concern
-- actual normalized coefficients c_j, not unscaled q-factorials.
def fall (j k : Nat) : Rat := if k = 0 then 1 else if k = 1 then j else j*(j-1)
def tail (k : Nat) (s v : Rat) : Rat :=
  fall 5 k * (s/2)^6 * v^(5-k) / (1-(6 : Rat)/(6-k : Nat)*(s/2)^4*v)
def bound (k : Nat) (s v : Rat) : Rat :=
  fall 3 k * s * v^(3-k)/3 + fall 4 k * s^3 * v^(4-k)/15 + tail k s v

def R : Rat := 12/25
def r : Rat := 9/5
def S : Rat := 21/50

theorem analyticScalars :
  R+bound 0 R 2 < 2 ∧
  bound 1 R 2 < 3 ∧
  bound 1 R (13/20) < 3/10 ∧
  (3/20 : Rat)^2+bound 0 R (13/20) < R-1/4 ∧
  bound 1 (17/50) (3/5) < 1/5 ∧
  (1/10 : Rat)^2+bound 0 (17/50) (3/5) < 7/200 ∧
  R^3*2^3/15+tail 0 R 2/2 < 7/100 ∧
  R-(93/100)/2-(93/100)^2/2+R*(107/100)^3/3+
    R^3*(107/100)^4/15+tail 0 R (107/100) < 0 ∧
  (33/100 : Rat)-1/4+bound 0 (33/100) 1 < 1/4 ∧
  bound 1 (33/100) 1 < 7/20 ∧
  2+bound 2 (33/100) 1 < 3 ∧
  (3/10 : Rat)+(3/10)^2+bound 0 R (3/10) < R ∧
  (8/25 : Rat)^3*(1/10)*(9/100)/200 > 1/1000000 := by decide +kernel

def smallTail (k : Nat) : Rat :=
  fall 8 k*S^21*r^(8-k)/(1-(9 : Rat)/(9-k : Nat)*S^7*r)
def expZ (j : Nat) := (j-1)*(j-2)/2

theorem geometryScalars :
  smallTail 0 < 1/100000 ∧ smallTail 1 < 1/100000 ∧
  S+((List.range 5).foldl (fun (t : Rat) i => t+S^(expZ (i+3))*r^(i+3)) 0)+1/100000 < r^2+r ∧
  S+bound 0 S r < r*(r-1) ∧ bound 1 S r < 2*r-1 ∧
  bound 1 S (13/20) < 3/10 ∧
  (3/20 : Rat)^2+bound 0 S (13/20) < S-1/4 ∧
  bound 1 (63/200) (3/5) < 1/5 ∧
  (1/10 : Rat)^2+bound 0 (63/200) (3/5) < (63/200 : Rat)-1/4 ∧
  (1/4 : Rat)/(1-S/4) < 1/2 ∧
  (1/4 : Rat)+(1/4)^2+((List.range 5).foldl (fun (t : Rat) i => t+S^(expZ (i+3))*(1/4)^(i+3)) 0)+1/100000 < S ∧
  (4/5 : Rat)^2+(3/10)^2 < (9/10)^2 ∧
  ((1/100 : Rat)*(7/20)^3)/(5*4*(13/40)) > 1/16000 ∧
  (4*S)^3 < 5 := by decide +kernel

theorem sineEndpoints :
  ((List.cons (9/80 : Rat) [3/5]).all fun v =>
    2*v/(1+v^2)>1/5 && v^2*(3-v^2)^2/(1+v^2)^3>1/25) = true := by decide +kernel

#print axioms envelope_identity
#print axioms envelope_ineq
#print axioms envelope_strict
#print axioms tail42
#print axioms tail45
#print axioms geometric_tail
#print axioms analyticScalars
#print axioms geometryScalars
#print axioms sineEndpoints
end Negative139
