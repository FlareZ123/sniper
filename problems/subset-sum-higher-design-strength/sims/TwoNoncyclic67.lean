import Std
namespace TwoNoncyclic67
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def gap (p q a : Int) : Int :=
  3*p*q*q*(a-1)-9*p-6*q*q*(a-2)-6*p*a-7*(p+a)^2

theorem gap_left (x y : Int) :
  gap (5+x) (7+x+y) 2 =
    3*x^3+6*x^2*y+50*x^2+3*x*y^2+72*x*y+238*x+
    15*y^2+210*y+287 := by
  unfold gap
  grind

theorem gap_right (x y : Int) :
  gap (5+x) (7+x+y) (5+x) =
    3*x^4+6*x^3*y+63*x^3+3*x^2*y^2+84*x^2*y+449*x^2+
    21*x*y^2+378*x*y+1268*x+42*y^2+588*y+1163 := by
  unfold gap
  grind

theorem gap_concave (p q a : Int) :
  (p-2)*gap p q a = (p-a)*gap p q 2+(a-2)*gap p q p+
    7*(p-a)*(a-2)*(p-2) := by
  unfold gap
  grind

theorem scalar_margin (p m : Int) (hp : 5 <= p) (hm : 15*p*p <= m) :
  13*(p*(p-1)+2*(p-1)) < m-2 := by
  have h : 0 <= (p-5)*(p-5) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem scalar_margin_shift (x : Int) :
  2*(x+5)^2-13*(x+5)+24 = 2*x*x+7*x+9 := by grind

theorem low_l2_zero : (105:Nat) + 15 + 14 + 84 < 252 := by decide
theorem low_l2_positive : (3:Nat)*14 + 27 < 5*14 := by decide
theorem large_left_margin : (5:Nat)*92 < 25*19 := by decide
theorem large_right_margin : (57:Nat)*17+57+14*17 < 2*57*17 := by decide
theorem large_l2_margin : (3:Nat)*38+3*17*38+21*17 < 4*17*38 := by decide
theorem l45_margin (m : Int) (hm : 375 <= m) : 24*(m+6) < 25*m := by omega
theorem l6_13_margin (m : Int) (hm : 375 <= m) : 14*(m+14) < 15*m := by omega
theorem high9_base : (2:Nat)^9*362880 < 25*300^3 := by decide
theorem high7_base : (2:Nat)^7*5040 < 49^3*7 := by decide

theorem scalar_expansion (n s u a : Int) :
  (n-2*s)*(a*(a-1)*(n-u-(s-a))+(s-a)*(s-a-1)*(u-a))
    -2*s*(s-1)*(u-a)*(n-u-(s-a)) =
  n*((a*a-a)*n+2*a*(u-a)+s*(-a*a+a*s-2*a*u+2*a-s*u+u))
    +2*s*(a*a-s*a+(s-1)*u*u) := by grind

theorem normalize_scalar (n s u a c : Int)
    (hc : a*a-s*a = -(s-1)*c) :
  (a*a-a)*n+2*a*(u-a)+s*(-a*a+a*s-2*a*u+2*a-s*u+u) =
  (s-1)*(a*(n-2*u)-c*(n-s-2)-s*u) := by grind

theorem affine_quadratic (a b s c : Int) :
  (a+b*s)*(s-(a+b*s))-(s-1)*c =
  b*(1-b)*s*s+(a*(1-2*b)-c)*s+c-a*a := by grind

theorem two_root_constant (a b c p q : Int)
    (hpq : Not (p = q))
    (hp : a*p*p+b*p+c=0) (hq : a*q*q+b*q+c=0) :
    c=a*p*q := by
  have h : (p-q)*(a*(p+q)+b)=0 := by grind
  have h' : a*(p+q)+b=0 := by
    rcases Int.mul_eq_zero.mp h with h0 | h1
    · exact False.elim (hpq (Int.sub_eq_zero.mp h0))
    · exact h1
  grind

#print axioms gap_left
#print axioms gap_right
#print axioms gap_concave
#print axioms scalar_margin
#print axioms scalar_margin_shift
#print axioms low_l2_zero
#print axioms low_l2_positive
#print axioms large_left_margin
#print axioms large_right_margin
#print axioms large_l2_margin
#print axioms l45_margin
#print axioms l6_13_margin
#print axioms high9_base
#print axioms high7_base
#print axioms scalar_expansion
#print axioms normalize_scalar
#print axioms affine_quadratic
#print axioms two_root_constant
end TwoNoncyclic67
