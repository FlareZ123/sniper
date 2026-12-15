import Std

namespace PrimePairPolynomial12

/-- The normalized pair equations differ by a linear polynomial in the
upper midpoint times its cofactor, plus a quadratic correction. -/
theorem pair_difference (u z E e a b cH cL tH tL X : Int)
    (hH : X = a*(u*u-E*E)-cH*u+tH)
    (hL : X = (a+b)*((u+z)*(u+z)-e*e)-cL*(u+z)+tL) :
    a*(2*z*u+z*z+E*E-e*e)+b*((u+z)*(u+z)-e*e)
      -(cL-cH)*u-cL*z+tL-tH=0 := by grind

/-- Exact remainder from division by the linear factor in the upper
midpoint. All rational coefficients may first be multiplied by a common
positive denominator. No approximate division is used here. -/
theorem pair_remainder (u z E e a b cH cL tH tL : Int)
    (h : a*(2*z*u+z*z+E*E-e*e)+b*((u+z)*(u+z)-e*e)
      -(cL-cH)*u-cL*z+tL-tH=0) :
    (2*z*u+z*z+E*E-e*e) ∣
      b*(z*z-(E+e)*(E+e))*(z*z-(E-e)*(E-e))
      +2*z*((E*E-e*e-z*z)*cL-(E*E-e*e+z*z)*cH)
      +4*z*z*(tL-tH) := by
  refine ⟨-(4*z*z*a+b*(2*z*u+z*z+E*E-e*e+2*(z*z-E*E+e*e))-2*z*(cL-cH)), ?_⟩
  have hm := congrArg (fun x : Int => 4*z*z*x) h
  grind

/-- Divisibility of a small integer in the central interval. -/
theorem small_multiple (m q : Int) (hm : 0<m) (hd : m ∣ q)
    (hs : -m<q ∧ q<m) : q=0 := by
  obtain ⟨k,hk⟩ := hd
  by_cases hk0 : k=0
  · simp [hk0] at hk; exact hk
  · have hor : k≤ -1 ∨ 1≤k := by omega
    rcases hor with hn | hp
    · have hle := Int.mul_le_mul_of_nonneg_left hn (by omega : 0≤m)
      omega
    · have hge := Int.mul_le_mul_of_nonneg_left hp (by omega : 0≤m)
      omega

/-- A nonzero exact remainder yields an exact affine midpoint in the
large dyadic variable. This is the algebraic mixed-band bridge. -/
theorem affine_midpoint (u z K T A B k : Int)
    (h : A*T+B=k*(2*z*u+z*z+K)) :
    2*z*k*u=A*T+B-k*(z*z+K) := by grind

/-- With coincident midpoints, eliminate the quadratic using the low
pair equation. The normalized rational coefficients can be scaled to
integers before applying this identity. -/
theorem coincident_midpoint (u E e T X R b s sh t th : Int)
    (hL : X*T*T=R*(u*u-e*e)-s*u+t)
    (hD : b*(u*u-E*E)+T*R*(E*E-e*e)+(sh-T*s)*u+T*t-th=0) :
    (R*sh+b*s-R*T*s)*u+b*X*T*T+(R*R*(E*E-e*e)+R*t)*T
       -b*t-b*R*(E*E-e*e)-R*th=0 := by
  have h1 := congrArg (fun x : Int => R*x) hD
  have h2 := congrArg (fun x : Int => b*x) hL
  grind

/-- Substitution into the low pair equation after the affine midpoint
bridge. The three coefficients are compared as exact rational numbers
in the manuscript, not inferred from floating-point arithmetic. -/
theorem affine_low_coefficients (R e s t X al be T : Int) :
    R*((al*T+be)*(al*T+be)-e*e)-s*(al*T+be)+t-X*T*T
      = (R*al*al-X)*T*T+al*(2*R*be-s)*T
          +R*(be*be-e*e)-s*be+t := by grind

/-- Once the linear coefficient vanishes, a positive large cofactor
makes the constant negative. Integer-scaled form of completing the
square; the rational height argument is separate. -/
theorem constant_contradiction (R e s t be : Int)
    (hR : 0<R) (he : 2≤e) (ht : t≤1)
    (hlin : 2*R*be=s)
    (hconst : R*(be*be-e*e)-s*be+t=0) : False := by
  have hsq : 0≤be*be := by simpa [Int.pow_succ] using Int.sq_nonneg be
  have h1 : R*(be*be+e*e)=t := by grind
  have he2 : 4≤e*e := by
    have h := Int.mul_le_mul_of_nonneg_right he (by omega : 0≤e)
    omega
  have h2 : 1*(be*be+e*e)≤R*(be*be+e*e) :=
    Int.mul_le_mul_of_nonneg_right (by omega : 1≤R) (by omega)
  omega

/-- Actual denominator-cleared rational constant contradiction. Here R,Q
scale the cofactor and common denominator, and B/C is the affine constant. -/
theorem rational_constant_contradiction (R Q e s t B C : Int)
    (hQ : 0<Q) (hC : 0<C) (hR : Q≤2*R) (he : 2≤e) (ht : t≤Q)
    (hlin : 2*R*B=s*C)
    (hconst : R*(B*B-e*e*C*C)-s*B*C+t*C*C=0) : False := by
  have hB : 0≤B*B := by simpa [Int.pow_succ] using Int.sq_nonneg B
  have hC2 : 0<C*C := Int.mul_pos hC hC
  have he2 : 4≤e*e := by
    have h := Int.mul_le_mul_of_nonneg_right he (by omega : 0≤e)
    omega
  have h1 : R*(B*B+e*e*C*C)=t*C*C := by grind
  have h2 : 4*(C*C)≤e*e*(C*C) := Int.mul_le_mul_of_nonneg_right he2 (by omega)
  have hR0 : 0<R := by omega
  have h3 : R*(4*(C*C))≤R*(B*B+e*e*(C*C)) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have h4 : t*(C*C)≤Q*(C*C) := Int.mul_le_mul_of_nonneg_right ht (by omega)
  have h5 : Q*(C*C)≤(2*R)*(C*C) := Int.mul_le_mul_of_nonneg_right hR (by omega)
  have h6 : 0<R*(C*C) := Int.mul_pos hR0 hC2
  grind

/-- A power of two is cancellable modulo an odd integer. -/
theorem odd_cancel_two (m x : Int) (hm : m%2=1) (h : m ∣ 2*x) : m ∣ x := by
  obtain ⟨k,hk⟩ := h
  have hM : m=2*(m/2)+1 := by omega
  refine ⟨k*(m/2+1)-x, ?_⟩
  grind

theorem odd_cancel_dyadic (m x : Int) (d : Nat) (hm : m%2=1)
    (h : m ∣ (2:Int)^d*x) : m ∣ x := by
  induction d with
  | zero => simpa using h
  | succ d ih =>
    have he : (2:Int)^(d+1)*x=2*((2:Int)^d*x) := by rw [Int.pow_succ]; grind
    rw [he] at h
    exact ih (odd_cancel_two m ((2:Int)^d*x) hm h)

/-- Numerator reduction at the upper half-order: the modulus sees the
other half-order only through the nonzero deficit. -/
theorem left_reduced_product (E e d z : Int) (hd : E=e+d) :
    E ∣ e*((z*z-(E+e)*(E+e))*(z*z-(E-e)*(E-e)))
      +2*z*e*(E*E-e*e+z*z)
      ↔ E ∣ d*(z*z-d*d)*(z*z-d*d+2*z) := by
  have h : e*((z*z-(E+e)*(E+e))*(z*z-(E-e)*(E-e)))
      +2*z*e*(E*E-e*e+z*z)
      = E*((z*z-d*d)*(z*z-d*d+2*z)-4*e*e*(z*z-d*d)+4*z*e*d)
        -d*(z*z-d*d)*(z*z-d*d+2*z) := by grind
  rw [h]
  simp [Int.sub_eq_add_neg]

/-- Numerator reduction at the lower half-order. -/
theorem right_reduced_product (E e d z : Int) (hd : E=e+d) :
    e ∣ E*((z*z-(E+e)*(E+e))*(z*z-(E-e)*(E-e)))
      +2*z*E*(E*E-e*e-z*z)
      ↔ e ∣ d*(z*z-d*d)*(z*z-d*d-2*z) := by
  have h : E*((z*z-(E+e)*(E+e))*(z*z-(E-e)*(E-e)))
      +2*z*E*(E*E-e*e-z*z)
      = e*((z*z-d*d)*(z*z-d*d-2*z)-4*E*E*(z*z-d*d)+4*z*E*d)
        +d*(z*z-d*d)*(z*z-d*d-2*z) := by grind
  rw [h]
  simp

/-- Two distinct half-orders cannot make the final reduced factor zero:
(z plus or minus 1)^2 - d^2 = 1 has no integer solution with d>0. -/
theorem unit_gap (x d : Int) (hd : 0<d) (h : x*x-d*d=1) : False := by
  have hp : (x-d)*(x+d)=1 := by grind
  by_cases hx : 0≤x-d
  · have h1 := Int.eq_one_of_mul_eq_one_right hx hp
    have h2 : x+d=1 := by grind
    omega
  · have hneg : (d-x)*(-x-d)=1 := by grind
    have h1 := Int.eq_one_of_mul_eq_one_right (by omega : 0≤d-x) hneg
    have h2 : -x-d=1 := by grind
    omega

theorem reduced_factors_nonzero (z d : Int) (hd : 0<d)
    (hn : z*z-d*d≠0) :
    d*(z*z-d*d)*(z*z-d*d+2*z)≠0 ∧
    d*(z*z-d*d)*(z*z-d*d-2*z)≠0 := by
  have hplus : z*z-d*d+2*z≠0 := by
    intro h
    apply unit_gap (z+1) d hd
    grind
  have hminus : z*z-d*d-2*z≠0 := by
    intro h
    apply unit_gap (z-1) d hd
    grind
  constructor
  · exact Int.mul_ne_zero (Int.mul_ne_zero (by omega) hn) hplus
  · exact Int.mul_ne_zero (Int.mul_ne_zero (by omega) hn) hminus

/-- A common exact affine relation for the scaled cofactors forces a
modulus divisibility at a vertex with nonzero opposite-sign correction. -/
theorem triple_residue (e1 e2 e3 c1 c2 c3 A1 A2 A3 sig1 sig2 sig3 T1 T2 T3 : Int)
    (h : c1*T1*(A1*e1+sig1)*e2*e3
      + c2*T2*(A2*e2+sig2)*e1*e3
      + c3*T3*(A3*e3+sig3)*e1*e2=0) :
    e1 ∣ c1*T1*sig1*(e2-e1)*(e3-e1) := by
  refine ⟨-(c1*T1*A1*e2*e3+c2*T2*(A2*e2+sig2)*e3+c3*T3*(A3*e3+sig3)*e2)
      +c1*T1*sig1*(e1-e2-e3), ?_⟩
  grind

/-- After exact second-order collinearity, the large half-order times
the first-order deficit determinant equals a small quadratic determinant. -/
theorem second_order (E z1 z2 z3 d1 d2 d3 c1 c2 c3 : Int)
    (hc : c1+c2+c3=0)
    (h : c1*(3*z1*z1+(E-d1)*(E-d1))
       +c2*(3*z2*z2+(E-d2)*(E-d2))
       +c3*(3*z3*z3+(E-d3)*(E-d3))=0) :
    2*E*(c1*d1+c2*d2+c3*d3)
      =c1*(3*z1*z1+d1*d1)+c2*(3*z2*z2+d2*d2)+c3*(3*z3*z3+d3*d3) := by grind

/-- Vandermonde identity for the strictly convex quadratic on three
collinear midpoint/deficit points. Coefficients alpha and beta are
integer-scaled affine parameters. -/
theorem quadratic_collinearity (z1 z2 z3 d1 d2 d3 A B C : Int)
    (h1 : C*d1=A+B*z1) (h2 : C*d2=A+B*z2) (h3 : C*d3=A+B*z3) :
    C*C*((z2-z3)*(3*z1*z1+d1*d1)+(z3-z1)*(3*z2*z2+d2*d2)+(z1-z2)*(3*z3*z3+d3*d3))
      = -(3*C*C+B*B)*(z2-z1)*(z3-z2)*(z3-z1) := by
  have h1sq := congrArg (fun x : Int => x*x) h1
  have h2sq := congrArg (fun x : Int => x*x) h2
  have h3sq := congrArg (fun x : Int => x*x) h3
  grind

#print axioms pair_difference
#print axioms pair_remainder
#print axioms small_multiple
#print axioms affine_midpoint
#print axioms coincident_midpoint
#print axioms affine_low_coefficients
#print axioms constant_contradiction
#print axioms rational_constant_contradiction
#print axioms odd_cancel_two
#print axioms odd_cancel_dyadic
#print axioms left_reduced_product
#print axioms right_reduced_product
#print axioms unit_gap
#print axioms reduced_factors_nonzero
#print axioms triple_residue
#print axioms second_order
#print axioms quadratic_collinearity
end PrimePairPolynomial12
