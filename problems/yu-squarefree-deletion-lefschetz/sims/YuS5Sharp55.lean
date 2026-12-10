import Std
open Lean.Grind
namespace YuS5Sharp55
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/- Exact deletion determinant remainder algebra.  The paper proves the
   determinant identity, ratio normalization, and polynomial root-count bridges. -/
def originalP {K : Type u} [CommRing K] (A B C D E F G x : K) : K :=
  -A*x^6 + B*x^5 - C*x^4 + D*x^3 - E*x^2 + F*x - G + x^7
def clearedN {K : Type u} [CommRing K] (A B C D E F G x : K) : K :=
  12*G^2*x^5*(A - x)^3 - 4*G*x^4*(A - x)^2*(F*x - G)*(-A*x + B + x^2) + x^3*(A - x)^2*(F*x - G)^2*(A*x^2 - B*x + C - x^3) + 12*x*(F*x - G)^3 - (4*A - 4*x)*(F*x - G)^2*(E*x^2 - F*x + G)
def quotientQ {K : Type u} [CommRing K] (A F G x : K) : K :=
  -A^2*F^2*x - 2*A^2*F*G + 2*A*F^2*x^2 + 4*A*F*G*x + 18*A*G^2 - F^2*x^3 - 2*F*G*x^2 - 9*G^2*x
def remainderR {K : Type u} [CommRing K] (A B C D E F G x : K) : K :=
  9*A^3*G^2*x^5 + 3*A^2*B*G^2*x^4 - 4*A^2*C*F*G*x^4 + A^2*C*G^2*x^3 + A^2*D*F^2*x^4 + 2*A^2*D*F*G*x^3 - A^2*E*F^2*x^3 - 2*A^2*E*F*G*x^2 + A^2*F^3*x^2 + A^2*F^2*G*x - 2*A^2*F*G^2 - 9*A^2*G^2*x^6 - 24*A*B*G^2*x^5 + 8*A*C*F*G*x^5 + 16*A*C*G^2*x^4 - 2*A*D*F^2*x^5 - 4*A*D*F*G*x^4 - 18*A*D*G^2*x^3 - 2*A*E*F^2*x^4 + 12*A*E*F*G*x^3 + 14*A*E*G^2*x^2 + 2*A*F^3*x^3 - 14*A*F^2*G*x^2 - 2*A*F*G^2*x + 14*A*G^3 + 12*B*G^2*x^6 - 4*C*F*G*x^6 - 8*C*G^2*x^5 + D*F^2*x^6 + 2*D*F*G*x^5 + 9*D*G^2*x^4 + 3*E*F^2*x^5 - 10*E*F*G*x^4 - 5*E*G^2*x^3 + 9*F^3*x^4 - 23*F^2*G*x^3 + 31*F*G^2*x^2 - 17*G^3*x

theorem polynomial_division {K : Type u} [CommRing K] (A B C D E F G x : K) :
    clearedN A B C D E F G x =
      originalP A B C D E F G x * quotientQ A F G x + remainderR A B C D E F G x := by
  unfold clearedN originalP quotientQ remainderR
  grind

theorem all_distinct_coefficients {K : Type u} [Field K] (A F G : K)
    (hg : G ≠ 0) (h17 : (17 : K) ≠ 0) (h18 : (18 : K) ≠ 0) (h2 : (2 : K) ≠ 0)
    (h0 : -2*A*G^2*(A*F-7*G)=0)
    (h1 : G*(A^2*F^2-2*A*F*G-17*G^2)=0) : False := by
  have hz : A=0 ∨ A*F=7*G := by grind
  rcases hz with h | h
  · have hh : (17:K)*G^3=0 := by grind
    grind
  · have hh : (18:K)*G^3=0 := by grind
    grind

def quartic {K : Type u} [CommRing K] (A : K) : K := A^4-2*A^3-12*A^2+14*A+17
theorem reciprocal_scalar {K : Type u} [Field K] (A J : K)
    (h2 : (2:K) ≠ 0) (h18 : (18:K) ≠ 0)
    (hA : 2*A*(A*J-7)=(A*J)^2-12*A*J+17)
    (hJ : 2*J*(A*J-7)=(A*J)^2-12*A*J+17) :
    A=J ∧ quartic A=0 := by
  have hn : A*J-7 ≠ 0 := by
    intro hz
    have hh : (18:K)=0 := by grind
    exact h18 hh
  have he : (2:K)*(A-J)*(A*J-7)=0 := by grind
  have h : A=J := by grind
  constructor
  · exact h
  · unfold quartic
    grind

def lin0 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  2*A^3 + A^2*D - 9*A^2 - 4*A*C - 14*A + 12*B

def lin1 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  -2*A^3*B + 2*A^3*C - 4*A^3*D + 2*A^3*E - 2*A^3*G + 9*A^3 + 8*A^2*C + 3*A^2*E - 10*A^2*G - 10*A*B - 14*A*C + 16*A*D - 14*A*E + 14*A*G - 8*C + 34*G

def lin2 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  -2*A^3*C + 7*A^3*G + 3*A^2*B + 8*A^2*D - 10*A^2*G + 2*A*C - 24*A*E + 14*A*G - 8*D + 34*G

def lin3 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  2*A^3*G + A^2*C - 9*A^2*G - 4*A*D - 14*A*G + 12*E

def lin4 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  A*G - A + B - C + D - E - G + 1

def lin5 {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  A*G - 6*A + 5*B - 4*C + 3*D - 2*E + 7

def cof0 {K : Type u} [CommRing K] (A : K) : K :=
  -729268*A^3 + 2033855*A^2 + 7272692*A - 16212315

def cof1 {K : Type u} [CommRing K] (A : K) : K :=
  746351*A^3 - 2070892*A^2 - 7348339*A + 16201260

def cof2 {K : Type u} [CommRing K] (A : K) : K :=
  -752170*A^3 + 2099987*A^2 + 7377434*A - 16323459

def cof3 {K : Type u} [CommRing K] (A : K) : K :=
  758363*A^3 - 2109502*A^2 - 7348339*A + 16264686

def cof4 {K : Type u} [CommRing K] (A : K) : K :=
  3629881*A^3 - 9782232*A^2 - 36686679*A + 78302000

def cof5 {K : Type u} [CommRing K] (A : K) : K :=
  29095*A^3 - 192027*A^2 + 122199*A + 878669

def cofactorQ {K : Type u} [CommRing K] (A B C D E G : K) : K :=
  -1492702*A^2*B + 2997042*A^2*C - 2985404*A^2*D + 1492702*A^2*E - 5241166*A^2*G + 5258623*A^2 - 1100130*A*B + 4381497*A*C - 4433868*A*D + 1082673*A*E - 2626720*A*G + 2510340*A - 6579555*B - 12436868*C + 12442687*D + 6771582*E - 4850398*G + 4635095

theorem linear_certificate {K : Type u} [CommRing K] (A B C D E G : K) :
    cof0 A * lin0 A B C D E G +
    cof1 A * lin1 A B C D E G +
    cof2 A * lin2 A B C D E G +
    cof3 A * lin3 A B C D E G +
    cof4 A * lin4 A B C D E G +
    cof5 A * lin5 A B C D E G =
      5656068 + quartic A * cofactorQ A B C D E G := by
  unfold cof0 cof1 cof2 cof3 cof4 cof5 lin0 lin1 lin2 lin3 lin4 lin5 quartic cofactorQ
  grind

theorem six_distinct_linear_obstruction {K : Type u} [CommRing K] (A B C D E G : K)
    (hn : (5656068:K) ≠ 0) (hq : quartic A=0)
    (h0 : lin0 A B C D E G=0)
    (h1 : lin1 A B C D E G=0)
    (h2 : lin2 A B C D E G=0)
    (h3 : lin3 A B C D E G=0)
    (h4 : lin4 A B C D E G=0)
    (h5 : lin5 A B C D E G=0)
    : False := by
  have h := linear_certificate A B C D E G
  rw [h0, h1, h2, h3, h4, h5, hq] at h
  simp only [Semiring.mul_zero, Semiring.add_zero, Semiring.zero_mul] at h
  exact hn h.symm

theorem linear_reduction_0 {K : Type u} [CommRing K] (A B C D E G : K) :
    2*A^3 + A^2*D - 9*A^2 - 4*A*C - 14*A + 12*B =
      lin0 A B C D E G + quartic A * (0) := by
  unfold lin0 quartic
  grind

theorem linear_reduction_1 {K : Type u} [CommRing K] (A B C D E G : K) :
    -2*A^4*G - 2*A^3*B + 2*A^3*C - 4*A^3*D + 2*A^3*E + 2*A^3*G + 9*A^3 + 8*A^2*C + 3*A^2*E + 14*A^2*G - 10*A*B - 14*A*C + 16*A*D - 14*A*E - 14*A*G - 8*C =
      lin1 A B C D E G + quartic A * (-2*G) := by
  unfold lin1 quartic
  grind

theorem linear_reduction_2 {K : Type u} [CommRing K] (A B C D E G : K) :
    A^4*D - 2*A^4*G - 2*A^3*C - 2*A^3*D + 11*A^3*G + 3*A^2*B - 4*A^2*D + 14*A^2*G + 2*A*C + 14*A*D - 24*A*E - 14*A*G + 9*D =
      lin2 A B C D E G + quartic A * (D - 2*G) := by
  unfold lin2 quartic
  grind

theorem linear_reduction_3 {K : Type u} [CommRing K] (A B C D E G : K) :
    -A^4*E + 2*A^3*E + 2*A^3*G + A^2*C + 12*A^2*E - 9*A^2*G - 4*A*D - 14*A*E - 14*A*G - 5*E =
      lin3 A B C D E G + quartic A * (-E) := by
  unfold lin3 quartic
  grind

theorem linear_reduction_4 {K : Type u} [CommRing K] (A B C D E G : K) :
    A*G - A + B - C + D - E - G + 1 =
      lin4 A B C D E G + quartic A * (0) := by
  unfold lin4 quartic
  grind

theorem linear_reduction_5 {K : Type u} [CommRing K] (A B C D E G : K) :
    A*G - 6*A + 5*B - 4*C + 3*D - 2*E + 7 =
      lin5 A B C D E G + quartic A * (0) := by
  unfold lin5 quartic
  grind

theorem reciprocal_relation {K : Type u} [CommRing K] (A J G : K) :
    -A^2*G*J^2 + 2*A^2*G*J + 12*A*G*J - 14*A*G - 17*G =
      G*(2*A*(A*J-7)-((A*J)^2-12*A*J+17)) := by grind

#print axioms polynomial_division
#print axioms all_distinct_coefficients
#print axioms reciprocal_scalar
#print axioms linear_certificate
#print axioms six_distinct_linear_obstruction
#print axioms linear_reduction_0
#print axioms linear_reduction_1
#print axioms linear_reduction_2
#print axioms linear_reduction_3
#print axioms linear_reduction_4
#print axioms linear_reduction_5
#print axioms reciprocal_relation
end YuS5Sharp55
