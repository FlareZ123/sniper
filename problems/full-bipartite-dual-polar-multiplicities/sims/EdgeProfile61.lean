import Std

/- Scalar inequalities for the real moving-edge threshold theorem.
   Infinite products, analytic differentiation and asymptotic coefficient
   extraction are proved separately in the manuscript. -/
namespace EdgeProfile61

theorem first_odd (a Q r : Rat) (hQ : 0 < Q) (ha : a < 1)
    (hr : r * (1-Q) = a-Q) (hQ1 : Q < 1) : r < a := by
  have h := Rat.mul_lt_mul_of_pos_right ha hQ
  have hm : r * (1-Q) < a * (1-Q) := by grind
  exact Rat.lt_of_mul_lt_mul_right hm (by grind)

theorem odd_to_even (a Q u v x : Rat) (ha : 0 < a) (hQ : 0 < Q)
    (hu : 0 < u) (hua : u < a) (hrec : u*v*(1-x) = (a-Q)*u+a*Q) :
    a < v*(1-x) := by
  have h := Rat.mul_lt_mul_of_pos_right hua hQ
  have hm : u*a < u*(v*(1-x)) := by grind
  exact Rat.lt_of_mul_lt_mul_left hm (by grind)

theorem even_to_odd (a Q v w x : Rat) (hQ : 0 < Q) (ha : a < 1)
    (hx : 0 < x) (hv : 0 < v) (hd : 0 < 1-Q*x)
    (hb : a < v*(1-x)) (hrec : v*w*(1-Q*x) = (a-Q)*v+a*Q) : w < a := by
  have h := Rat.mul_lt_mul_of_pos_right ha hx
  have h1 : 1-x < 1-a*x := by grind
  have h2 := Rat.mul_lt_mul_of_pos_left h1 hv
  have h3 : a < v*(1-a*x) := by grind
  have h4 := Rat.mul_lt_mul_of_pos_left h3 hQ
  have h5 : v*(1-Q*x)*w < v*(1-Q*x)*a := by grind
  exact Rat.lt_of_mul_lt_mul_left h5 (by have hp := Rat.mul_pos hv hd; grind)

theorem paired_derivative (a b A : Rat) (ha0 : 0 < a) (ha1 : a < 1)
    (hb0 : 0 < b) (hb1 : b < 1) (hA : A ≤ 1) :
    A*(1-b)*(1+a*a*b) < (1-a*b)*(1+a*b) := by
  have h := Rat.mul_lt_mul_of_pos_left ha1 ha0
  have hp : 0 < 1-a*a := by grind
  have hs := Rat.mul_pos hb0 hp
  have hp2 := Rat.mul_pos (Rat.mul_pos ha0 ha0) hb0
  have hp3 : 0 < (1-b)*(1+a*a*b) := Rat.mul_pos (by grind) (by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right hA (by grind : 0 ≤ (1-b)*(1+a*a*b))
  grind

theorem two_step_reference (a Q x T : Rat) (hT : T*(1-Q*x) = a-Q*x)
    (ha : a < 1) (hQ : 0 < Q) (hx : 0 < x) (hd : 0 < 1-Q*x) : T < a := by
  have hp := Rat.mul_pos hQ hx
  have h := Rat.mul_lt_mul_of_pos_right ha hp
  have hm : T*(1-Q*x) < a*(1-Q*x) := by grind
  exact Rat.lt_of_mul_lt_mul_right hm (by grind)

theorem contraction_identity (a Q x r T : Rat)
    (hT : T*(1-Q*x)*((a-Q)*r+a*Q) =
       (a-Q)*((a-Q)*r+a*Q)+a*Q*(1-x)*r) :
    (1-Q*x)*((a-Q)*r+a*Q)*a*a*T -
      (a-Q*x)*((a-Q)*r+a*Q)*a*a = (a*Q)*(a*Q)*(1-x)*(r-a) := by
  have hm := congrArg (fun y : Rat => y*a*a) hT
  grind

theorem two_step_contraction (a Q x r : Rat) (hQ0 : 0 < Q) (hQa : Q < a)
    (ha1 : a < 1) (hx0 : 0 < x) (hx1 : x < 1) (hr : a ≤ r) :
    a*a*(1-x) < (1-Q*x)*((a-Q)*r+a*Q) := by
  have ha0 : 0 < a := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right (by grind : Q < 1) hx0
  have hp := Rat.mul_pos ha0 ha0
  have h6 := Rat.mul_lt_mul_of_pos_left (by grind : (1-x : Rat) < 1-Q*x) hp
  have h7 := Rat.mul_le_mul_of_nonneg_left hr (by grind : 0 ≤ a-Q)
  have h8 : a*a ≤ (a-Q)*r+a*Q := by grind
  have h9 := Rat.mul_le_mul_of_nonneg_left h8 (by grind : 0 ≤ 1-Q*x)
  grind

#print axioms first_odd
#print axioms odd_to_even
#print axioms even_to_odd
#print axioms paired_derivative
#print axioms two_step_reference
#print axioms contraction_identity
#print axioms two_step_contraction
end EdgeProfile61
