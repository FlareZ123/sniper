import Lean
set_option maxHeartbeats 1500000

-- A degree-two real-stable component has one zero and one pole over an active tip.
-- The multiplicities of conjugate places agree, and the sum of their ramification
-- indices is at most the fiber degree, two.
theorem active_tip (e m : Nat) (he : 0 < e) (hm : 0 < m) (hle : m <= e)
    (hf : e+e <= 2) : e=1 /\ m=1 := by omega

-- The unique Laurent-profile numerator has two distinct tips, and one or both
-- active tips are factored from the two extreme coefficients.
theorem inactive_tip_product (U t1 t2 : Rat) (h : U != 0) :
  4*U*((U-t1)*(U-t2)/(4*U))=(U-t1)*(U-t2) := by grind

-- Axis equation after solving the horizontal linear map a I + q J and
-- using unit length. The squared vertical and horizontal lengths are Z,H.
theorem one_sided_axis_quadratic (X q H Z E : Rat)
    (hH : H=(X+q*q)*E) (hZ : Z=X*(1-E)) :
    X*X+(q*q-H-Z)*X-q*q*Z=0 := by grind

-- For the exponents in A64, r=5/11+1/1000, h=3/11+1/1000,
-- local point-cell exponent l=1-3h. Both local rich-curve terms are below r.
theorem one_sided_exponents :
  let r : Rat := 5/11+1/1000
  let h : Rat := 3/11+1/1000
  let l := 1-3*h
  (6/13)*r+(12/13)*l < r /\ (2/3)*r+(2/3)*l < r := by grind

theorem cubic_energy_exponent :
  let r : Rat := 5/11+1/1000
  let h : Rat := 3/11+1/1000
  (3+5*h+r)/2 = (53/22+3/1000 : Rat) /\
  (3+5*h+r)/2 < (27/11-1/10000 : Rat) := by grind

#print axioms active_tip
#print axioms inactive_tip_product
#print axioms one_sided_axis_quadratic
#print axioms one_sided_exponents
#print axioms cubic_energy_exponent
