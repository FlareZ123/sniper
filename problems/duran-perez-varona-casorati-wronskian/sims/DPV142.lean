import Std

/-! Independent exact continuous-density sign seed for Garcia-Ferrero--Gomez-Ullate.

The analytic construction is in the review: on [-8,8] use four triangular
hats centered at -5,-2,1,7, of masses 1,2,2,1, radius 1/2, plus floor 1/1000.
Each normalized hat has centered moments 1,0,1/24,0,1/240,0.
The following integer formulas encode the first six moments multiplied by
30000.  The integration formula and Gram positivity are justified in prose;
this file verifies all exact arithmetic, not Sard/Baire or the real IVT.
-/
namespace DPV142

def s (n : Nat) : Int := (-5)^n + 2*(-2)^n + 2*1^n + 7^n

def m0 : Int := 30000*s 0 + 30*16
def m1 : Int := 30000*s 1
def m2 : Int := 30000*s 2 + 1250*s 0 + 30*2*8^3/3
def m3 : Int := 30000*s 3 + 3*1250*s 1
def m4 : Int := 30000*s 4 + 6*1250*s 2 + 125*s 0 + 30*2*8^5/5
def m5 : Int := 30000*s 5 + 10*1250*s 3 + 5*125*s 1

theorem exact_moments :
  m0 = 180480 ∧ m1 = 0 ∧ m2 = 2537740 ∧ m3 = 6120000 ∧
  m4 = 92823966 ∧ m5 = 411150000 := by decide

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def D : Int := det3 m0 m1 m2 m1 m2 m3 m2 m3 m4
def C : Int := det3 (-m3) m1 m2 (-m4) m2 m3 (-m5) m3 m4
def B : Int := det3 m0 (-m3) m2 m1 (-m4) m3 m2 (-m5) m4
def A : Int := det3 m0 m1 (-m3) m1 m2 (-m4) m2 m3 (-m5)

theorem positive_denominator : D > 0 := by decide

theorem p1_orthogonality : m1 = 0 := by decide

theorem p3_orthogonality :
  C*m0+B*m1+A*m2+D*m3 = 0 ∧
  C*m1+B*m2+A*m3+D*m4 = 0 ∧
  C*m2+B*m3+A*m4+D*m5 = 0 := by decide

def P3 (x : Int) : Int := D*x^3 + A*x^2 + B*x + C
def P3deriv (x : Int) : Int := 3*D*x^2 + 2*A*x + B

theorem wronskian_identity (x : Int) :
  x * P3deriv x - P3 x = 2*D*x^3 + A*x^2 - C := by
  simp only [P3, P3deriv]
  grind

-- Numerator of D * W_{1,3}(p/q), after multiplication by q^3.
def Wnum (p q : Int) : Int := 2*D*p^3 + A*p^2*q - C*q^3

theorem four_signs :
  Wnum (-1) 1 < 0 ∧ 0 < Wnum 0 1 ∧
  Wnum 4 5 < 0 ∧ 0 < Wnum 2 1 := by decide

theorem interior_order :
  (-8 : Int) < -1 ∧ (-1 : Int) < 0 ∧ (0 : Int) < 4 ∧
  (4 : Int) < 2*5 ∧ (2 : Int) < 8 := by decide

theorem partition_alternating_sum : -(1 : Int) + (3-2+1) = 1 := by decide

#print axioms exact_moments
#print axioms positive_denominator
#print axioms p1_orthogonality
#print axioms p3_orthogonality
#print axioms wronskian_identity
#print axioms four_signs
#print axioms interior_order
#print axioms partition_alternating_sum
end DPV142
