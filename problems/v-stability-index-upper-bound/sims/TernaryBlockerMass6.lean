import Std

namespace TernaryBlockerMass6

-- A shorter dominated count cannot have blocker gain: minimality forces
-- zero excess, and removing any used generator drops no caps.
theorem minimal_blocker_gain (G gamma G' drop : Int)
    (hg : gamma+1<=G) (hd : 0<=drop)
    (hdel : G'=G-1+drop) (hshort : G'<=gamma) :
    G=gamma+1 /\ drop=0 := by omega

theorem cap_mass_budget (cM cW cN cMm cWm cNm r B : Int)
    (h : (cM-cN)+(cMm-cNm)<=r-1)
    (hm : cMm=cWm+B+1) (hmn : cNm<=cWm) (hn : cN<=cW) :
    cM-cN<=r-2-B /\ cM-cW<=r-2-B := by omega

-- Ceiling differences bound the actual integral exponent increase.
theorem ceil_mass (d cM cN zM zN rhoM rhoN r v B : Int)
    (hd : 0<d) (hrhoM : 0<=rhoM) (hrhoN : rhoN<d)
    (h : zM-zN=d*(cM-cN)+rhoN-rhoM)
    (hstep : zM-zN=r*v) (hcap : cM-cN<=r-2-B) :
    r*v<d*(r-1-B) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hcap (show 0<=d by omega)
  simp only [Int.mul_sub,Int.mul_one] at h1 ⊢ h
  omega

-- The preceding blocker has no cap drop on deleting a v factor.
theorem residual_mass (d rhoW rhoM p u r v e B : Int)
    (hd : 0<d) (hW : rhoW+v<d) (hM : 0<=rhoM)
    (h : rhoM=rhoW+p*u-r*v+d*e) (he : e<=r-2-B) :
    (r+1)*v-p*u<d*(r-1-B) := by
  have h1 := Int.mul_le_mul_of_nonneg_left he (show 0<=d by omega)
  simp only [Int.add_mul,Int.one_mul,Int.mul_sub,Int.mul_one] at h1 ⊢
  omega

-- A large required deficit at the opposite endpoint forces a large v mass.
theorem opposite_lower (d A C D p r u v h B chi : Int)
    (hu : 0<=u) (hp : p<=C)
    (hA : A=D-3-h-B) (hcorner : d*(A-chi)<=D*v-C*u)
    (hm : (r+1)*v-p*u<d*(r-1-B)) :
    d*(D-r-2-h-chi)<(D-r-1)*v := by
  have hpu := Int.mul_le_mul_of_nonneg_right hp hu
  rw [hA] at hcorner
  simp only [Int.mul_sub,Int.mul_one,Int.add_mul,Int.one_mul,Int.sub_mul] at hm hcorner ⊢
  omega

-- Combining the two mass bounds gives the quadratic improvement.
theorem combine_mass (d D r v h B chi : Int)
    (hd : 0<d) (hr : 0<r) (hD : r+2<=D)
    (hup : r*v<d*(r-1-B))
    (hlo : d*(D-r-2-h-chi)<(D-r-1)*v) :
    D+(D-r-1)*B<r*(2+h+chi)+1 := by
  have hq : 0<D-r-1 := by omega
  have h1 := Int.mul_lt_mul_of_pos_right hup hq
  have h2 := Int.mul_lt_mul_of_pos_left hlo hr
  have h3 : r*((D-r-1)*v)=(r*v)*(D-r-1) := by
    simp only [Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  rw [h3] at h2
  have h4 : d*(r*(D-r-2-h-chi))<d*((D-r-1)*(r-1-B)) := by
    have hl : r*(d*(D-r-2-h-chi))=d*(r*(D-r-2-h-chi)) := by rw [Int.mul_left_comm]
    have hh : (d*(r-1-B))*(D-r-1)=d*((D-r-1)*(r-1-B)) := by
      rw [Int.mul_assoc,Int.mul_comm (r-1-B)]
    rw [hl] at h2
    rw [hh] at h1
    omega
  have h5 : r*(D-r-2-h-chi)<(D-r-1)*(r-1-B) := by
    by_cases h5 : r*(D-r-2-h-chi)<(D-r-1)*(r-1-B)
    · exact h5
    · have h6 := Int.mul_le_mul_of_nonneg_left (show (D-r-1)*(r-1-B)<=r*(D-r-2-h-chi) by omega) (show 0<=d by omega)
      omega
  simp only [Int.mul_sub,Int.sub_mul,Int.mul_add,Int.add_mul,Int.mul_one,Int.one_mul] at h5 ⊢
  rw [Int.mul_comm D r] at h5
  omega

theorem integer_gap (D r h B chi : Int)
    (hD : r+2<=D) (hB : 0<=B)
    (hm : D+(D-r-1)*B<r*(2+h+chi)+1) : D<=r*(2+h+chi) := by
  have h1 := Int.mul_nonneg (show 0<=D-r-1 by omega) hB
  omega

-- The overrun costs at least the ceiling error; both exact and overrun
-- cases yield the same strip-deficit estimate.
theorem unified_budget (M r h delta eps chi : Int)
    (hb : h+r+delta+eps<=M) (hc : chi<=delta) :
    h+chi<=M-r-eps := by omega

theorem quadratic_budget (Q D M r h chi eps : Int)
    (hr : 1<=r) (he : 0<=eps) (hQ : Q-eps<=D)
    (hD : D<=r*(2+h+chi)) (hb : h+chi<=M-r-eps) :
    Q+(r-1)*eps<=r*(M+2-r) := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 2+h+chi<=M+2-r-eps by omega) (show 0<=r by omega)
  simp only [Int.mul_sub,Int.sub_mul,Int.one_mul] at h1 ⊢
  omega

theorem square_budget (Q M r eps : Int)
    (hr : 1<=r) (he : 0<=eps)
    (h : Q+(r-1)*eps<=r*(M+2-r)) :
    4*Q<=(M+2)*(M+2) := by
  have h1 := Int.mul_nonneg (show 0<=r-1 by omega) he
  have hs : 0<=(M+2-2*r)*(M+2-2*r) := by
    by_cases hz : 0<=M+2-2*r
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (show M+2-2*r<=0 by omega) (show M+2-2*r<=0 by omega)
  have heq : (M+2-2*r)*(M+2-2*r)=(M+2)*(M+2)-4*(r*(M+2-r)) := by
    let a := M+2
    change (a-2*r)*(a-2*r)=a*a-4*(r*(a-r))
    have e1 : a*(2*r)=2*(r*a) := by simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    have e2 : (2*r)*a=2*(r*a) := by rw [Int.mul_assoc]
    have e3 : (2*r)*(2*r)=4*(r*r) := by
      calc
        (2*r)*(2*r) = (2*2)*(r*r) := by simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
        _ = 4*(r*r) := rfl
    simp only [Int.mul_sub,Int.sub_mul,e1,e2,e3]
    omega
  rw [heq] at hs
  omega

#print axioms minimal_blocker_gain
#print axioms cap_mass_budget
#print axioms ceil_mass
#print axioms residual_mass
#print axioms opposite_lower
#print axioms combine_mass
#print axioms integer_gap
#print axioms unified_budget
#print axioms quadratic_budget
#print axioms square_budget

end TernaryBlockerMass6
