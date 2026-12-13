import Std

open Lean.Grind

-- Algebraic kernels only. Complex numbers are used in prose as a field with
-- bilinear (not Hermitian) squares. Incidence and Galois theory are not formalized.

def normSq3 [CommRing R] (x y z : R) : R := x*x+y*y+z*z

theorem conjugatePlane [CommRing R] (a b c u v w x y z : R)
    (h : normSq3 (x-a) (y-b) (z-c) = normSq3 (x-u) (y-v) (z-w)) :
    2*(x*(a-u)+y*(b-v)+z*(c-w)) = normSq3 a b c - normSq3 u v w := by
  simp [normSq3] at *
  grind

theorem conjugateCollinear [Field R] (a b q t : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) (hq : q ≠ 0)
    (h1 : 2*a*t + a*a*q = 0) (h2 : 2*b*t + b*b*q = 0) : False := by
  have ha1 : a * (2*t+a*q) = 0 := by grind
  have hb1 : b * (2*t+b*q) = 0 := by grind
  have ha2 : 2*t+a*q = 0 := by grind
  have hb2 : 2*t+b*q = 0 := by grind
  have h3 : (a-b)*q = 0 := by grind
  grind

theorem distinctCircleCenters [CommRing R] (x y z u v w a b c : R)
    (h1 : normSq3 (x-a) (y-b) (z-c) = 1)
    (h2 : normSq3 (u-a) (v-b) (w-c) = 1) :
    2*(a*(x-u)+b*(y-v)+c*(z-w)) = normSq3 x y z - normSq3 u v w := by
  exact conjugatePlane x y z u v w a b c (by simp [normSq3] at *; grind)

theorem highOrbitFraction (k : Rat) (h : 3 ≤ k) :
    2*k*k ≤ 9*(k-1)*(k-2) := by
  have h1 : 0 ≤ (k-3)*(7*k-6) := by
    have ha : 0 ≤ k-3 := by grind
    have hb : 0 ≤ 7*k-6 := by grind
    exact Rat.mul_nonneg ha hb
  grind

theorem nestedCutExponent : (1:Rat) + (4:Rat)/11 * ((11:Rat)/12) = 4/3 := by grind

theorem totalFieldThreshold : (1:Rat) + (98:Rat)/197 * ((2:Rat)/3) < 4/3 := by grind

theorem exactFieldThreshold : (1:Rat) + (98:Rat)/197 * ((197:Rat)/294) = 4/3 := by grind

theorem nestedTermSlack : (1:Rat) + (4:Rat)/11 * ((2:Rat)/3) < 4/3 := by grind

#print axioms conjugatePlane
#print axioms conjugateCollinear
#print axioms distinctCircleCenters
#print axioms highOrbitFraction
#print axioms nestedCutExponent
#print axioms totalFieldThreshold
#print axioms exactFieldThreshold
#print axioms nestedTermSlack
