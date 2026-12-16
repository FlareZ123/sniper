import Std
import Lean

namespace Reduction18

private theorem sqLower (q n : Int) (h : n ≤ q) (hq : 0 ≤ q) : n*q ≤ q^2 := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right h hq

theorem smallB (q b : Int) (hq : 0 < q) (hb : 0 < b) (h : 14*b ≤ q) :
    18*b*(q-2*b) < q*(q+2*b) := by
  have h1 : q*(q+2*b)-18*b*(q-2*b)=(q-14*b)*(q-2*b)+8*b^2 := by grind
  have h2 := Int.mul_nonneg (show 0 ≤ q-14*b by omega) (show 0 ≤ q-2*b by omega)
  have h3 := Int.mul_pos hb hb
  have h4 : b^2=b*b := by grind
  omega

theorem indexTwoSame (j b : Int) (hj : 23 ≤ j) :
    18*b*(j-2*b+1)<2*j*(j+2*b-1) := by
  have h : (72*b-(14*j+18))^2+92*j^2-792*j-324 =
      144*(2*j*(j+2*b-1)-18*b*(j-2*b+1)) := by grind
  have hs : 0 ≤ (72*b-(14*j+18))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 23 hj (by omega)
  omega

theorem indexTwoOpp (j b : Int) (hj : 23 ≤ j) :
    9*b*(j-b+1)<2*j*(j+b) := by
  have h : (18*b-(7*j+9))^2+23*j^2-126*j-81 =
      36*(2*j*(j+b)-9*b*(j-b+1)) := by grind
  have hs : 0 ≤ (18*b-(7*j+9))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 23 hj (by omega)
  omega

theorem thinIdentity (j v w r m s U : Int) :
    m*j*(j*s+w)-18*(j*r+v)*(j*U-w) =
    j*(j-v)*(m*s-18*r*U)+j*v*(m*(s+1)-18*(r+1)*(U-1))
      -18*v*(j-v)+(w-v)*(18*j*r+18*v+m*j) := by grind

theorem thinPositive (j v w r m A B : Int)
    (hj : 23 ≤ j) (hm : 23 ≤ m) (hr : 1 ≤ r)
    (hv : 1 ≤ v) (hv2 : 2*v ≤ j) (hw : 2*v-1 ≤ w)
    (hA : 1 ≤ A) (hB : 0 ≤ B) :
    0 < j*(j-v)*A+j*v*B-18*v*(j-v)+(w-v)*(18*j*r+18*v+m*j) := by
  have hj0 : 0 ≤ j := by omega
  have hv0 : 0 ≤ v := by omega
  have hjv : 0 ≤ j-v := by omega
  have hwa : 0 ≤ w-v := by omega
  have ha := Int.mul_nonneg hj0 hjv
  have hb := Int.mul_nonneg hj0 hv0
  have ha1 := Int.mul_le_mul_of_nonneg_left hA ha
  have hb1 := Int.mul_nonneg hb hB
  have h1 := Int.mul_le_mul_of_nonneg_left hr hj0
  have h2 := Int.mul_le_mul_of_nonneg_right hm hj0
  have h3 : 36*j ≤ 18*j*r+18*v+m*j := by grind
  by_cases hv1 : v=1
  · subst v
    have hp := Int.mul_pos (show 0 < j-18 by omega) (show 0 < j-1 by omega)
    have hp1 := Int.mul_nonneg hwa (show 0 ≤ 18*j*r+18+m*j by omega)
    have hp2 : (j-18)*(j-1)=j*(j-1)-18*(j-1) := by grind
    simp at ha1 hb1 ⊢
    omega
  · have hv3 : 2 ≤ v := by omega
    have h4 := Int.mul_le_mul_of_nonneg_left h3 hwa
    have h5 := Int.mul_le_mul_of_nonneg_right (show v-1 ≤ w-v by omega) (show 0 ≤ 36*j by omega)
    have h6 := Int.mul_le_mul_of_nonneg_right (show 18*v ≤ 36*(v-1) by omega) hj0
    have h7 : (w-v)*(36*j) ≥ (v-1)*(36*j) := h5
    have h8 : (v-1)*(36*j) = (36*(v-1))*j := by grind
    have h9 : (18*v)*j - 18*v*(j-v)=18*v*v := by grind
    have h10 := Int.mul_pos (show 0 < 18*v by omega) (show 0 < v by omega)
    omega

theorem paritySame (q b t : Int) (hq : 0 < q)
    (hb2 : q < 14*b) (h : 92*t+69*b ≤ 25*q) :
    18*b*t < q*(2*b+t) := by
  have hp : (2484*b-335*q)^2+11975*q^2 =
    4968*(1242*b^2-335*b*q+25*q^2) := by grind
  have hs : 0 ≤ (2484*b-335*q)^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 1 (by omega) (by omega)
  have hprod := Int.mul_le_mul_of_nonneg_left (show 92*t ≤ 25*q-69*b by omega)
    (show 0 ≤ 18*b-q by omega)
  have hform : 184*b*q-(18*b-q)*(25*q-69*b) = 1242*b^2-335*b*q+25*q^2 := by grind
  have hform2 : (18*b-q)*(92*t) = 92*(18*b*t-q*t) := by grind
  have hform3 : 92*(q*(2*b+t)) = 184*b*q+92*(q*t) := by grind
  omega

theorem parityOpp (q b t s : Int) (hq : 0 < q) (hb : q < 14*b)
    (h : 23*t ≤ 12*q-46*b) (hs : 46*s ≥ 138*b+46*t-q) :
    18*b*t < q*s := by
  have hp : (3312*b-386*q)^2+3356*q^2 =
    6624*(1656*b^2-386*b*q+23*q^2) := by grind
  have hs1 : 0 ≤ (3312*b-386*q)^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 1 (by omega) (by omega)
  have hprod := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ 2*(18*b-q) by omega)
  have hprod2 := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ q by omega)
  have hform : 138*b*q-q*q-2*(18*b-q)*(12*q-46*b) = 1656*b^2-386*b*q+23*q^2 := by grind
  have hform2 : (2*(18*b-q))*(23*t) = 46*(18*b*t-q*t) := by grind
  have hform3 : (138*b+46*t-q)*q=138*b*q+46*t*q-q*q := by grind
  have hform4 : (46*s)*q=46*(q*s) := by grind
  have hform5 : 46*t*q=46*(q*t) := by grind
  omega

#print axioms smallB
#print axioms indexTwoSame
#print axioms indexTwoOpp
#print axioms thinIdentity
#print axioms thinPositive
#print axioms paritySame
#print axioms parityOpp
end Reduction18
