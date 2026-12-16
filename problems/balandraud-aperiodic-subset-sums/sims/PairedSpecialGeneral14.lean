import Std
namespace PairedSpecialGeneral14

def F (m : Int) : Int := 1+(m+1)*(m+1)/4
private theorem sq_nonneg (a : Int) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Int.mul_nonneg h h
  · have h' : 0 <= -a := by omega
    have hp := Int.mul_nonneg h' h'
    grind

theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  have he : (m+1)*(m+1)=m*m+2*m+1 := by grind
  have hdiv : 4*((m+1)*(m+1)/4)+(m+1)*(m+1)%4=(m+1)*(m+1) := by omega
  let n := (m+1)/2
  have hr : m+1=2*n ∨ m+1=2*n+1 := by omega
  have hmod : (m+1)*(m+1)%4 <= 1 := by
    rcases hr with h | h
    · have hsq : (m+1)*(m+1)=4*(n*n) := by grind
      omega
    · have hsq : (m+1)*(m+1)=4*(n*n+n)+1 := by grind
      omega
  have hm0 : 0 <= (m+1)*(m+1)%4 := by omega
  unfold F
  omega

/-- At least three disjoint t-pairs, given the actual-defect inequality. -/
theorem reserve_count (m v d delta : Int) (hm : 11 <= m)
    (_hv : 0 <= v) (hd : m=2*d+v) (hdelta : 1 <= delta)
    (hdefect : v*v+4*delta <= 2*m-3) : 3 <= d := by
  by_cases h : 3 <= d
  · exact h
  · exfalso
    have hv' : m-4 <= v := by omega
    have hp := Int.mul_nonneg (show 0 <= v-(m-4) by omega) (show 0 <= v+(m-4) by omega)
    have he : (v-(m-4))*(v+(m-4))=v*v-(m-4)*(m-4) := by grind
    have hm' := Int.mul_nonneg (show 0 <= m-11 by omega) (show 0 <= m+1 by omega)
    have he' : (m-11)*(m+1)=m*m-10*m-11 := by grind
    have he'' : (m-4)*(m-4)=m*m-8*m+16 := by grind
    omega

/-- A three-bin cap cannot survive from m=11 onward. -/
theorem high_weight (m z delta : Int) (hm : 11 <= m) (hd : 1 <= delta)
    (hz : 12+(m-4)*(m-4)+6*(m-4) <= 12*z) : F m <= 4*z+3*delta := by
  have hb := (F_bounds m).2
  have hp := Int.mul_nonneg (show 0 <= m-11 by omega) (show 0 <= m-3 by omega)
  have he : (m-11)*(m-3)=m*m-14*m+33 := by grind
  have he' : (m-4)*(m-4)=m*m-8*m+16 := by grind
  omega

/-- A repeated two-copy support has the exact even-argument payment. -/
theorem F_even (u : Int) : F (2*u)=u*u+u+1 := by
  have he : (2*u+1)*(2*u+1)=4*(u*u+u)+1 := by grind
  unfold F
  omega

/-- Four merged-layer square sum. -/
theorem square_pay (u a b : Int) : (4*u+a+b)*(4*u+a+b) <= 4*(8*u*u+a*a+b*b) := by
  have h1 := sq_nonneg (2*u-a)
  have h2 := sq_nonneg (2*u-b)
  have h3 := sq_nonneg (a-b)
  have he : 4*(8*u*u+a*a+b*b)-(4*u+a+b)*(4*u+a+b)=2*(2*u-a)*(2*u-a)+2*(2*u-b)*(2*u-b)+(a-b)*(a-b) := by grind
  have h4 : 2*(2*u-a)*(2*u-a)=2*((2*u-a)*(2*u-a)) := by grind
  have h5 : 2*(2*u-b)*(2*u-b)=2*((2*u-b)*(2*u-b)) := by grind
  omega

/-- Two translated two-copy supports plus two merged pairs suffice. -/
theorem four_copy_payment (m u a b y : Int) (hm : 11 <= m)
    (htotal : m-2=4*u+a+b)
    (hy : 2*F (2*u)+F a+F b-5 <= y) : F m <= 4*y+3 := by
  have ha := (F_bounds a).1
  have hb := (F_bounds b).1
  have hM := (F_bounds m).2
  have hs := square_pay u a b
  have hu := F_even u
  have hx : 8*u*u=8*(u*u) := by grind
  have he1 : (4*u+a+b)*(4*u+a+b)=(m-2)*(m-2) := by rw [← htotal]
  have he2 : (m-2)*(m-2)=m*m-4*m+4 := by grind
  omega

#print axioms F_bounds
#print axioms reserve_count
#print axioms high_weight
#print axioms F_even
#print axioms square_pay
#print axioms four_copy_payment
end PairedSpecialGeneral14
