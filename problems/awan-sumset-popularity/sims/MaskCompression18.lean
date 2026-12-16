import Std.Tactic

set_option linter.unusedVariables false
namespace MaskCompression18

-- All variables in the inequalities are rescaled logarithms of dyadic parameters.
-- Homogeneous rational polyhedral inequalities reduce to these integer cases by
-- clearing denominators; density yields the real inequalities.
theorem noaxisPair (a b A B d D n N m M c l : Int)
    (ha : a <= b) (hA : A <= B) (hB : B <= b)
    (hd : d <= b) (hD : D <= B) (hl1 : l <= a) (hl2 : l <= A)
    (h0 : 0 <= l)
    (hn1 : n <= a+b-l) (hn2 : n <= 2*b-d)
    (hN1 : N <= A+B-l) (hN2 : N <= 2*B-D)
    (hm1 : m <= 6*d) (hm2 : m <= 2*a+2*b)
    (hM1 : M <= 6*D) (hM2 : M <= 2*A+2*B)
    (hc1 : c <= m+M)
    (hc2 : (D <= d ∧ c <= 6*d) ∨ (d <= D ∧ c <= 6*D)) :
    3*(n+N-2*a-A-B+c+l) <= 19*b+l := by
  rcases hc2 with h|h <;> rcases h with ⟨h1,h2⟩ <;> omega

-- Fixed direction mask bound coefficients after multiplying by 1875.
-- (1+3a/5)^4 - (1+2a(a+1)(a+2)/3) has nonnegative coefficients.
theorem maskPolynomial (a : Nat) :
    1250*a*(a+1)*(a+2)+1875 <= 3*(5+3*a)^4 := by
  have h : 3*(5+3*a)^4 = 1250*a*(a+1)*(a+2)+1875 +
      2000*a+300*a^2+370*a^3+243*a^4 := by
    grind
  omega

-- Good near-axis count with the actual good-slice dichotomy.
theorem goodSingleNear (e x l g : Int) (he : 0<=e) (hx : 0<=x)
    (hxmax : 2*x<=3*e) (hl : 0<=l) (hlmax : l<=2*e)
    (hg : 0<=g) (hk : 3*g+2*l<=4*e)
    (h : g<=e-2*x ∨ 3*g<=3*e-2*x-l) :
    7*x+4*g+8*l <= 24*e := by
  rcases h with h|h <;> omega

theorem farExclusion (e x l g : Int) (hg : 0<=g) (hl : l<=2*e)
    (hk : 3*g+2*l<=4*e)
    (h : g<=e-2*x ∨ 3*g<=3*e-2*x-l) :
    2*(x+g+l)<=5*e := by
  rcases h with h|h <;> omega

theorem badPair (e l b : Int) (hl : 0<=l) (hb : l<=b)
    (hg : 2*b+l<=2*e) : 3*(13*b+7*l)<=40*e := by omega

theorem badSingleNear (e l b : Int) (hl : 0<=l)
    (hg : 2*b+l<=2*e) : l+4*b<=4*e := by omega

theorem badMixedNearJ (e l g j b : Int) (hl : l<=g)
    (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) (hb : b<=g) :
    9*(6*l+3*j+10*b)<=123*e := by omega

theorem badMixedFarJ (e l b : Int) (hl : 0<=l)
    (hb : 2*b+l<=2*e) : 4*l+10*b<=10*e := by omega

theorem badMixedB (e l g j b : Int) (hl : l<=g)
    (hg : 2*g+l<=2*e) (hj : j<=b) (hb : b<=g) :
    3*(4*l+4*j+3*b)<=22*e := by omega

theorem goodLowPair (e l b g : Int) (hl : 0<=l)
    (hb : b<=g) (hg : 3*g+2*l<=4*e) : 18*b+l<=24*e := by omega

theorem goodIntermediatePair (e x l b g : Int) (hx : 0<=x)
    (hl : l<=g) (hb : b<=g) (hg : 3*g<=3*e-2*x) :
    7*x+18*b+l<=19*e := by omega

theorem goodMixedNearJ (e l g j b x : Int) (hx : 0<=x)
    (hl : l<=g) (hg : 3*g<=3*e-2*x) (hj : 2*j<=g+2*l)
    (hb : b<=g) : 2*(7*x+9*j+9*b)<=45*e := by omega

theorem goodMixedNearB (e g j b x : Int) (hx : 0<=x)
    (hg : 3*g<=3*e-2*x) (hj : j<=b) (hb : b<=g) :
    14*x+12*j+19*b<=31*e := by omega

#print axioms noaxisPair
#print axioms maskPolynomial
#print axioms goodSingleNear
#print axioms farExclusion
#print axioms badPair
#print axioms badSingleNear
#print axioms badMixedNearJ
#print axioms badMixedFarJ
#print axioms badMixedB
#print axioms goodLowPair
#print axioms goodIntermediatePair
#print axioms goodMixedNearJ
#print axioms goodMixedNearB
end MaskCompression18
