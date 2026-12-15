import Std

/-! Exact scalar consequences for the all-square bivariate cap.
The analytic slice-hull and interval-enclosure arguments are in the manuscript;
this file checks the integer-linear local obstruction and rational constants.
All inequalities with rational coefficients are written after clearing denominators.
-/
namespace TwoSquare87

theorem aggregate (U V Y d : Int)
    (h1 : 14*d + U + Y <= 14*V)
    (h2 : Y >= 2*d + 3*U - 2*V) :
    4*d + U <= 4*V := by omega

theorem local_obstruction (U V Y : Int)
    (hU : 0 <= U) (hV : 0 <= V) (hY : 0 <= Y)
    (h1 : U <= 4*V) (h2 : Y >= 3*U - 2*V)
    (h3 : 24*V + 3*Y <= 10*U) : U = 0 ∧ V = 0 ∧ Y = 0 := by omega

theorem local_all_coeffs (u v s t x y z d : Int)
    (hu : 0 <= u) (hv : 0 <= v) (hs : 0 <= s) (ht : 0 <= t)
    (hx : 0 <= x) (hy : 0 <= y) (hz : 0 <= z) (hd : 0 <= d)
    (h1 : 14*d + (u+s) + (y+z) <= 14*(v+t))
    (h2 : y+z >= 2*d + 3*(u+s) - 2*(v+t))
    (h3 : 24*(v+t)+3*(y+z) <= 10*(u+s))
    (h4 : 7*d+x <= 7*t) :
    u=0 ∧ v=0 ∧ s=0 ∧ t=0 ∧ x=0 ∧ y=0 ∧ z=0 ∧ d=0 := by omega

-- Rational inequalities underlying tan(alpha)<=1/9 and the special-phase facet.
theorem tan_triple : (121 : Nat)*3 > 351 := by decide
theorem sqrt_lower : (1732050807568 : Nat)^2 < 3*(1000000000000 : Nat)^2 := by decide
theorem sqrt_upper : (1732050807569 : Nat)^2 > 3*(1000000000000 : Nat)^2 := by decide
theorem tan_b : (15 : Nat)*1000000000000 < 9*1732050807568 := by decide
theorem two_alpha : (1732050807568 : Nat)*40*4 > 12*1000000000000*9 := by decide
theorem last_amplitude : (9 : Nat) < 12 := by decide

end TwoSquare87
#print axioms TwoSquare87.aggregate
#print axioms TwoSquare87.local_obstruction
#print axioms TwoSquare87.local_all_coeffs
#print axioms TwoSquare87.tan_triple
#print axioms TwoSquare87.sqrt_lower
#print axioms TwoSquare87.sqrt_upper
#print axioms TwoSquare87.tan_b
#print axioms TwoSquare87.two_alpha
#print axioms TwoSquare87.last_amplitude
