import Std

namespace RankOuterRecursive10

-- All scalar weights and probabilities are represented with integer
-- common denominators. These certify the algebraic, not homological, steps.
theorem vClosure (W E u c v r : Int)
    (hv : v<=W+E-2*c) (hr : W-u-c+1<=r)
    (hfacet : 3*u<=W-E) : v<=2*r-2-u := by omega

theorem adjacentFaceSlack (W a v r u i j c : Int)
    (h : 6*(a+v)<=12*W-12*(c-1)-6*i+j-3)
    (hr : W-u-c+1<=r) (hj : j=u) (hi : u<=i)
    (hW : 8*u+c-1<=W) : 6*(a+v)<=13*r-3 := by omega

theorem largeCodimBudget (c h u W : Int)
    (hc : 7<=c) (hh : c+3<=h) (hu : 3<=u)
    (hW : h*u<=W) : 8*u+c-1<=W := by
  have h1 : 0<=h-8 := by omega
  have h2 : 0<=(h-8)*(u-3) := Int.mul_nonneg h1 (by omega)
  have he : (h-8)*(u-3)=h*u-8*u-3*h+24 := by grind
  rw [he] at h2
  omega

theorem slackBranchA (d M P a v r : Int)
    (ha : a<=r) (htrade : 6*(a+v)<=13*r-3)
    (hp : 0<=P) (hc : 0<=2*d-M-2*P) :
    13*d*r-6*((2*d-M-P)*a+P*v) >= (d+6*M-P)*r+3*P := by
  have h1 := Int.mul_nonneg hc (show 0<=r-a by omega)
  have h2 := Int.mul_nonneg hp (show 0<=13*r-3-6*(a+v) by omega)
  grind

theorem slackBranchB (d M P a v r : Int)
    (hv : v<=2*r-2) (htrade : 6*(a+v)<=13*r-3)
    (hq : 0<=2*d-M-P) (hc : 0<=M+2*P-2*d) :
    13*d*r-6*((2*d-M-P)*a+P*v) >= (11*d+M-11*P)*r-18*d+9*M+21*P := by
  have h1 := Int.mul_nonneg hq (show 0<=13*r-3-6*(a+v) by omega)
  have h2 := Int.mul_nonneg hc (show 0<=6*(2*r-2-v) by omega)
  grind

theorem slackBConstant (d M P : Int) (h : 0<=M+2*P-2*d) :
    3*P<= -18*d+9*M+21*P := by omega

theorem balancedBudget (h c u : Int)
    (hc : 3<=c) (hh : c+3<=h) (hu : 3<=u) :
    13*u+13*c-10<=(h+5*c)*u+3*c := by
  have h1 : 0<=h+5*c-13 := by omega
  have h2 := Int.mul_nonneg h1 (show 0<=u-3 by omega)
  have he : (h+5*c-13)*(u-3)=(h+5*c)*u-13*u-3*h-15*c+39 := by grind
  rw [he] at h2
  omega

-- For 4<=c<=6, h between c+3 and 2c-1, the common scaled
-- per-vertex coefficient bound is at least 13+(10c-10)/3.
theorem smallUnbalanced (h c : Int)
    (hc : 4<=c) (hc' : c<=6) (hh : c+3<=h) (hh' : h<2*c) :
    3*h*(h-1+5*c-6)>=(10*c+29)*(h-1) ∧
    3*h*(11*(h-1)-10*c-1)>=(10*c+29)*(h-1) := by
  have hcCases : c=4 ∨ c=5 ∨ c=6 := by omega
  rcases hcCases with he|he|he <;> subst c
  · have he : h=7 := by omega
    subst h; decide
  · have he : h=8 ∨ h=9 := by omega
    rcases he with he|he <;> subst h <;> decide
  · have he : h=9 ∨ h=10 ∨ h=11 := by omega
    rcases he with he|he|he <;> subst h <;> decide

theorem unitMinBranchA (d M P : Int)
    (hd : 0<=d) (h : P<=2*M) :
    d+6*M+6*P<=3*d+18*M := by omega

theorem unitMinBranchB (d M P : Int)
    (h : 18*P-6*M<=14*d) :
    d+6*M+6*P<=15*d+12*M-12*P := by omega

theorem unitMinBudget (h c : Int) (hh : c+3<=h) :
    13*c+3<=h+12*c := by omega

-- For u=2, the four pointwise alternatives multiplied by h,
-- after clearing h-1, all dominate 13*c+16.
theorem quadraticMin14 (h c : Int) (hh : c+3<=h) (hc : 3<=c) :
    13*c+16<=14*h := by omega

theorem quadraticMin2 (h c : Int) (hh : c+3<=h) (hc : 3<=c) :
    (13*c+16)*(h-1)<=h*(2*(h-1)+18*c-12) := by
  have h0 : 0<=h-1 := by omega
  have hcCases : c=3 ∨ 4<=c := by omega
  rcases hcCases with he|he
  · subst c
    by_cases h6 : h=6
    · subst h; decide
    · have h1 : 0<=2*h+42-55 := by omega
      have hm := Int.mul_nonneg h1 h0
      grind
  · have h1 : 0<=2*h+18*c-12-(13*c+16) := by omega
    have hm := Int.mul_nonneg h1 h0
    grind

theorem quadraticMin3 (h c : Int) (hh : c+3<=h) (hc : 3<=c) :
    (13*c+16)*(h-1)<=h*(3*(h-1)+18*(c-1)) := by
  have h0 : 0<=h-1 := by omega
  have hcCases : c=3 ∨ 4<=c := by omega
  rcases hcCases with he|he
  · subst c
    by_cases h6 : h=6
    · subst h; decide
    · have h1 : 0<=3*h+36-55 := by omega
      have hm := Int.mul_nonneg h1 h0
      grind
  · have h1 : 0<=3*h+18*(c-1)-(13*c+16) := by omega
    have hm := Int.mul_nonneg h1 h0
    grind

theorem quadraticMin15 (h c : Int) (hh : c+3<=h) (hc : 3<=c) :
    (13*c+16)*(h-1)<=h*(15*(h-1)-12) := by
  have h0 : 0<=h-1 := by omega
  have h1 : 0<=15*h-15-(13*c+16) := by omega
  have hm := Int.mul_nonneg h1 h0
  grind

-- The direct sum cap for a>=2, and the averaged product bound.
theorem sumScalar (a g D : Int)
    (ha : 2<=a) (hG : g+2<=2*a+1) (hD : 2*a<=D) :
    4*(g+2)<=5*D := by omega

theorem productScalar (r v g : Int) (hr : 2<=r)
    (hv : 12*v<=13*r-6) (hg : g<=v) :
    4*(g+2)<=5*(r+1) := by omega

theorem leafScalar (r v g : Int) (hr : 3<=r)
    (hv : v<=r) (hg : g<=v) :
    4*(g+2)<=5*(r+1) := by omega

end RankOuterRecursive10

#print axioms RankOuterRecursive10.vClosure
#print axioms RankOuterRecursive10.adjacentFaceSlack
#print axioms RankOuterRecursive10.largeCodimBudget
#print axioms RankOuterRecursive10.slackBranchA
#print axioms RankOuterRecursive10.slackBranchB
#print axioms RankOuterRecursive10.slackBConstant
#print axioms RankOuterRecursive10.balancedBudget
#print axioms RankOuterRecursive10.smallUnbalanced
#print axioms RankOuterRecursive10.unitMinBranchA
#print axioms RankOuterRecursive10.unitMinBranchB
#print axioms RankOuterRecursive10.unitMinBudget
#print axioms RankOuterRecursive10.quadraticMin14
#print axioms RankOuterRecursive10.quadraticMin2
#print axioms RankOuterRecursive10.quadraticMin3
#print axioms RankOuterRecursive10.quadraticMin15

#print axioms RankOuterRecursive10.sumScalar
#print axioms RankOuterRecursive10.productScalar
#print axioms RankOuterRecursive10.leafScalar
