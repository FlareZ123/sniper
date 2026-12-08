import GreedyPrefix9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace FifthSmall108
open GreedyBh9

theorem h1 : GreedyPrefix 1 [5,4,3,2,1] := checkPrefix_sound _ _ (by decide)
theorem h2 : GreedyPrefix 2 [20,12,7,3,1] := checkPrefix_sound _ _ (by decide)
theorem h3 : GreedyPrefix 3 [71,32,13,4,1] := checkPrefix_sound _ _ (by decide)
theorem h4 : GreedyPrefix 4 [153,55,21,5,1] := checkPrefix_sound _ _ (by decide)
theorem h5 : GreedyPrefix 5 [366,108,31,6,1] := checkPrefix_sound _ _ (by decide)

-- The strict arithmetic carry cutoffs for h>=6. They imply the inclusive
-- integer ranges |s|<=5, |u|<=5, |v|<=4 in the independent analytic proof.
theorem s_bound (h : Int) (hh : 6≤h) : 4*h*(h*h+2*h+3)<6*h*h*h := by
  have p : 0≤(h-6)*(h+1) := Int.mul_nonneg (by omega) (by omega)
  have q : 0≤h*(h-6)*(h+1) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have r : 0<h := by omega
  grind

theorem u_bound (h : Int) (hh : 6≤h) : (9*h+5)*(h+1)+9*h<12*(h*h+h+1) := by
  have p : 0≤(h-6)*(3*h+7) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem v_bound (h : Int) (hh : 6≤h) : 9*h+10<10*(h+1) := by omega

-- All published residue polynomials match the canonical quotient identities.
def W2 (h : Int) := h+1
def W3 (h : Int) := h*h+h+1
def W4 (h A B C : Int) := A*W3 h-B*W2 h+C

def checkFormula (n r q a b c A B C p3 p2 p1 p0 : Int) : Prop :=
  let h:=6*n+r
  let T:=q*W4 h A B C+a*W3 h+b*W2 h+c
  6*T=2*h^4+p3*h^3+p2*h^2+p1*h+p0

theorem formula0 (n : Int) : checkFormula n 0 (4*n) n n (n+1) (3*n+1) (3*n) (3*n) 5 8 7 6 := by simp [checkFormula,W2,W3,W4]; grind
theorem formula1 (n : Int) : checkFormula n 1 (4*n) (n+1) n (5*n+2) (3*n+2) (3*n+1) (3*n) 5 7 7 9 := by simp [checkFormula,W2,W3,W4]; grind
theorem formula2 (n : Int) : checkFormula n 2 (4*n+1) (n+1) n (n+1) (3*n+2) (3*n+1) (3*n+1) 4 10 6 4 := by simp [checkFormula,W2,W3,W4]; grind
theorem formula3 (n : Int) : checkFormula n 3 (4*n+2) n (n+1) (5*n+3) (3*n+3) (3*n+2) (3*n+1) 7 5 9 3 := by simp [checkFormula,W2,W3,W4]; grind
theorem formula4 (n : Int) : checkFormula n 4 (4*n+3) n (n+1) (n+2) (3*n+3) (3*n+2) (3*n+2) 6 6 8 8 := by simp [checkFormula,W2,W3,W4]; grind
theorem formula5 (n : Int) : checkFormula n 5 (4*n+3) (n+1) (n+1) (5*n+5) (3*n+4) (3*n+3) (3*n+2) 6 6 8 6 := by simp [checkFormula,W2,W3,W4]; grind

#print axioms h1
#print axioms h2
#print axioms h3
#print axioms h4
#print axioms h5
#print axioms s_bound
#print axioms u_bound
#print axioms v_bound
#print axioms formula0
#print axioms formula1
#print axioms formula2
#print axioms formula3
#print axioms formula4
#print axioms formula5
end FifthSmall108
