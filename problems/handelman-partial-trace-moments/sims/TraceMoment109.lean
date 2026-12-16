import Lean
namespace TraceMoment109
open Lean.Grind
variable {R : Type} [CommRing R]

def tr6 (a : Fin 6 → R) : R := a 0 + a 1 + a 2 + a 3 + a 4 + a 5

theorem cube_expansion (x y c q : R) :
    (c*x-3*q*y)^3 =
    c^3*x^3 - 9*c^2*q*x^2*y + 27*c*q^2*x*y^2 - 27*q^3*y^3 := by grind

theorem tr_tangent_cube (a u : Fin 6 → R) (c q : R)
    (ha : tr6 (fun i => (a i)^3) = 0)
    (ht : tr6 (fun i => (a i)^2 * u i) = 0)
    (hq : tr6 (fun i => a i * (u i)^2) = q)
    (hc : tr6 (fun i => (u i)^3) = c) :
    tr6 (fun i => (c*a i-3*q*u i)^3) = 0 := by
  have he : tr6 (fun i => (c*a i-3*q*u i)^3) =
       c^3*tr6 (fun i => (a i)^3)
       - 9*c^2*q*tr6 (fun i => (a i)^2*u i)
       + 27*c*q^2*tr6 (fun i => a i*(u i)^2)
       - 27*q^3*tr6 (fun i => (u i)^3) := by
    simp only [tr6, cube_expansion]
    grind
  rw [he, ha, ht, hq, hc]
  grind

theorem tr_tangent_first (a u : Fin 6 → R) (c q : R)
    (ha : tr6 a = 0) (hu : tr6 u = 0) :
    tr6 (fun i => c*a i-3*q*u i) = 0 := by
  have he : tr6 (fun i => c*a i-3*q*u i) = c*tr6 a-3*q*tr6 u := by
    simp only [tr6]
    grind
  rw [he,ha,hu]
  grind

theorem fifth_linear_term (x y t : R) :
    (x+t*y)^5 = x^5 + 5*t*x^4*y + t^2*(10*x^3*y^2 + 10*t*x^2*y^3 + 5*t^2*x*y^4 + t^3*y^5) := by grind
#print axioms tr_tangent_cube
#print axioms tr_tangent_first
#print axioms fifth_linear_term
theorem fifth_remainder (x y z t : R) :
    (x+t*y+t^2*z)^5 =
    x^5 + 5*t*x^4*y + t^2*(5*x^4*z + 10*x^3*(y+t*z)^2
    +10*t*x^2*(y+t*z)^3 + 5*t^2*x*(y+t*z)^4 + t^3*(y+t*z)^5) := by
  grind

def rem5 (x y z t : R) : R :=
  5*x^4*z + 10*x^3*(y+t*z)^2
  +10*t*x^2*(y+t*z)^3 + 5*t^2*x*(y+t*z)^4 + t^3*(y+t*z)^5

theorem tr_fifth_coefficient (a u w : Fin 6 → R) (c t : R) :
    tr6 (fun i => (c*a i-36*t*u i+t^2*w i)^5) =
    c^5*tr6 (fun i => (a i)^5) - 180*t*c^4*tr6 (fun i => (a i)^4*u i)
      +t^2*tr6 (fun i => rem5 (c*a i) (-36*u i) (w i) t) := by
  have he (x y z : R) :
      (c*x-36*t*y+t^2*z)^5 =
      (c*x)^5 + 5*t*(c*x)^4*(-36*y) + t^2*rem5 (c*x) (-36*y) z t := by
    have h := fifth_remainder (c*x) (-36*y) z t
    unfold rem5
    calc
      (c*x-36*t*y+t^2*z)^5 = (c*x+t*(-36*y)+t^2*z)^5 := by grind
      _ = _ := h
  simp only [tr6, he]
  grind

theorem triple_cube (x y z : R) (h : x+y+z=0) :
    x^3+y^3+z^3=3*x*y*z := by grind

theorem linear_term_nonzero {F : Type} [Field F] [IsCharP F 0] (c m : F)
    (hc : c ≠ 0) (hm : m ≠ 0) : -180*c^4*m ≠ 0 := by grind

#print axioms fifth_remainder
#print axioms tr_fifth_coefficient
#print axioms triple_cube
#print axioms linear_term_nonzero
end TraceMoment109
