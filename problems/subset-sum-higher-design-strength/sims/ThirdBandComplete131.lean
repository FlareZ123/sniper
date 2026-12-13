import Std

namespace ThirdBandComplete131

theorem row_bound (p q M k : Int) (hp : 7<=p) (hq : 5<=q) (hM : 0<=M)
    (hk : k<=4*p) (h : q*M<=k) : M<p := by
  have h1 : 5*M<=q*M := Int.mul_le_mul_of_nonneg_right hq hM
  omega

theorem resonance_row_bound (p q M : Int) (hp : 7<=p) (hq : 5<=q)
    (hM : 0<=M) (h : q*M<=4*p-1) : M+1<p := by
  have h1 : 5*M<=q*M := Int.mul_le_mul_of_nonneg_right hq hM
  omega

theorem mass_range (p q r a u : Int) (hp : 7<=p) (hq : 5<=q)
    (hq2 : q<=p-2) (hr : 1<=r ∧ r<=p) (ha : 0<=a ∧ a<q)
    (h : u=3*p+r+a+2-q) : 2*p<u ∧ u<5*p := by omega

theorem mass_interior (p q r a : Int) (hq : q<=p-2) (ha : 0<=a)
    (h : 3*p+r+a+2-q=3*p) : r<=p-4 := by omega

theorem mass_top (p q r a : Int) (hr : r<=p) (ha : 0<=a ∧ a<q)
    (h : 3*p+r+a+2-q=4*p) : r=p ∨ (r=p-1 ∧ a=q-1) := by omega

theorem coefficient_margin (p : Int) (hp : 7<=p) :
    2*(2*(p-1)*(p+1)) < 4*((p-1)*(p+2)) := by
  have e1 : 2*(2*(p-1)*(p+1))=4*(p*p)-4 := by
    simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_assoc]; omega
  have e2 : 4*((p-1)*(p+2))=4*(p*p)+4*p-8 := by
    simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_assoc]; omega
  omega

theorem scalar_product_margin (m : Int) (hm : 35<=m) :
    714 <= (m-1)*(m-14) := calc
  714 = 34*21 := by decide
  _ <= (m-1)*21 := Int.mul_le_mul_of_nonneg_right (by omega) (by decide)
  _ <= (m-1)*(m-14) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)

theorem top_raw_gap (p : Int) (hp : 7<=p) :
    2*(8*p*p+2*p)<119*(p*p) := by
  have h : p <= p*p := calc
    p = 1*p := by omega
    _ <= p*p := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  simp only [Int.mul_add, Int.mul_assoc]
  omega

theorem p_square_C (p : Int) (hp : 7<=p) : p*p <= (p-1)*(p+2) := by
  have e : (p-1)*(p+2)=p*p+p-2 := by
    simp only [Int.mul_add,Int.sub_mul]; omega
  omega

#print axioms row_bound
#print axioms resonance_row_bound
#print axioms mass_range
#print axioms mass_interior
#print axioms mass_top
#print axioms coefficient_margin
#print axioms scalar_product_margin
#print axioms top_raw_gap
#print axioms p_square_C
end ThirdBandComplete131
