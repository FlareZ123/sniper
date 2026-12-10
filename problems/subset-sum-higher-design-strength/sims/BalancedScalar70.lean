import Std

theorem common_scalar_linear (n p u a C : Int) (h : a*a-p*a+(p-1)*C=0) :
  (a*a-a)*n+2*a*(u-a)+p*(-a*a+a*p-2*a*u+2*a-p*u+u) =
  (p-1)*(a*(n-2*u)-C*(n-p-2)-p*u) := by grind

theorem two_positive_roots_impossible (A B C p q : Int)
    (hA : 0 < A) (hC : C < 0) (hp : 0 < p) (hq : 0 < q)
    (hne : p ≠ q) (h1 : A*p*p+B*p+C=0) (h2 : A*q*q+B*q+C=0) : False := by
  have h3 : (p-q)*(A*(p+q)+B)=0 := by grind
  have h4 : p-q ≠ 0 := by omega
  have h5 : A*(p+q)+B=0 := by
    rcases Int.mul_eq_zero.mp h3 with hz | hz
    · contradiction
    · exact hz
  have h6 : C=A*p*q := by grind
  have h7 : 0<A*p*q := Int.mul_pos (Int.mul_pos hA hp) hq
  omega

theorem scalar_product_bound (p a : Int) (h : 0 < p) (ha : 1 <= a) (hb : a < p) :
    a*(p-a) < p*p := by
  have h1 : 0 < a*a := Int.mul_pos (by omega) (by omega)
  have h2 : 0 < p*(p-a) := Int.mul_pos h (by omega)
  grind

theorem scalar_cross_cancel (n p q u Ap Aq x y : Int)
    (hp : (p-1)*u*u-Ap=n*x) (hq : (q-1)*u*u-Aq=n*y) :
    (q-1)*Ap-(p-1)*Aq=n*((p-1)*y-(q-1)*x) := by grind

#print axioms common_scalar_linear
#print axioms two_positive_roots_impossible
#print axioms scalar_product_bound
#print axioms scalar_cross_cancel
