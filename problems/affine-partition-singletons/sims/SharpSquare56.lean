import Std

namespace SharpSquare56

/-- Coplanar partner lines each cost at least q/2 of the pencil excess. -/
theorem coplanar_gap (q m s d : Int) (hm : 4<=m) (hq : m*m<=q)
    (hs : 1<=s) (hsm : s<=m-1) (hd : d<=m-1) :
    s*q<=2*(s*(q-m)-d)-s*(s-1) := by
  have h1 := Int.mul_nonneg (show 0<=m-1 by omega) (show 0<=m-4 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul] at h1
  have h2 : 2*(m-1)<=q-2*m-(s-1) := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (show 0<=s by omega)
  have h4 := Int.mul_le_mul_of_nonneg_right hs (show 0<=m-1 by omega)
  simp only [Int.mul_sub, Int.mul_one, Int.one_mul] at h3 h4
  have h31 : s*(2*m)=2*(s*m) := by rw [← Int.mul_assoc, Int.mul_comm s 2, Int.mul_assoc]
  rw [h31] at h3
  simp only [Int.mul_sub, Int.mul_one]
  omega

/-- Missing and double incidences are bounded by l(m-1), so all signed
    plane masses are nonnegative even at the equality q=m^2. -/
theorem improved_defect (q m l n B : Int) (hm : 2<=m)
    (hq : m*m<=q) (hl : 1<=l) (hn : 0<=n) (hln : l+n=m)
    (hB : B<=l*(m-1)) : B+n+1<q := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 0<=m-2 by omega) (show 0<=n by omega)
  simp only [Int.mul_sub, Int.mul_zero] at h1
  have h2 : l*(m-1)+n*(m-1)=m*(m-1) := by rw [← Int.add_mul,hln]
  simp only [Int.mul_sub,Int.mul_one] at h2 hB
  omega

/-- Pair ratio and final square gap also hold at q=m^2. -/
theorem square_pair_gap (q m : Int) (hm : 2<=m) (hq : m*m<=q) :
    m*(m*q-1)<(q-1)*(m*m+1) ∧ (2*m-1)*(m*m+1)<q*q := by
  have h1 : m*(m*q-1)=q*(m*m)-m := by rw [Int.mul_sub,Int.mul_one,← Int.mul_assoc,Int.mul_comm (m*m) q]
  have h2 : (q-1)*(m*m+1)=q*(m*m)+q-m*m-1 := by
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.one_mul]
    omega
  have h3 := Int.mul_nonneg (show 0<=m by omega) (show 0<=m-2 by omega)
  simp only [Int.mul_sub] at h3
  rw [Int.mul_comm m 2] at h3
  have h4 := Int.mul_le_mul_of_nonneg_right (show 2*m-1<=m*m-1 by omega) (show 0<=m*m+1 by omega)
  have h5 : (m*m-1)*(m*m+1)=(m*m)*(m*m)-1 := by
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.one_mul]
    omega
  have h6 := Int.mul_le_mul_of_nonneg_left hq (show 0<=m*m by omega)
  have h7 := Int.mul_le_mul_of_nonneg_right hq (show 0<=q by omega)
  constructor <;> omega

/-- Boundary dual-mass parameter: weighted pair slack forces e<=1. -/
theorem e_bound (m e : Int) (hm : 2<=m) (he : 0<=e)
    (h : e*(m*(m-1)*(m-1))<=m*(m-1)*(m-1)) : e<=1 := by
  have hp := Int.mul_pos (Int.mul_pos (show 0<m by omega) (show 0<m-1 by omega)) (show 0<m-1 by omega)
  by_cases hn : e<=1
  · exact hn
  · have hx := Int.mul_lt_mul_of_pos_right (show 1<e by omega) hp
    simp only [Int.one_mul] at hx
    omega

#print axioms coplanar_gap
#print axioms improved_defect
#print axioms square_pair_gap
#print axioms e_bound
end SharpSquare56
