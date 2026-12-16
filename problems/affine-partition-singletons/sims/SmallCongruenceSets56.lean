import Std

namespace SmallCongruenceSets56

/-- The arithmetic obstruction in the all-short-line pair estimate:
    the constant and e coefficients are both strictly positive. -/
theorem short_gap (q m : Int) (hm : 2 <= m) (hq : m*m+1 <= q) :
    0 < q*(q-m*m)-(m-1)*(m-1) ∧
    0 < q*(q-1)-m*(m-1)*(q+1) := by
  have hm0 : 0 <= m := by omega
  have hms : m*m >= 0 := Int.mul_nonneg hm0 hm0
  have hq0 : 0 < q := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left (show 1 <= q-m*m by omega) (by omega : 0 <= q)
  simp only [Int.mul_one] at h1
  have h2 : (m-1)*(m-1)=m*m-2*m+1 := by
    simp only [Int.sub_mul,Int.mul_sub,Int.mul_one,Int.one_mul]
    omega
  have h3 : m*(m-1)=m*m-m := by rw [Int.mul_sub,Int.mul_one]
  have h4 : m <= q-1-m*(m-1) := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h4 (by omega : 0 <= q)
  have h6 : m-1 < q := by
    have := Int.mul_le_mul_of_nonneg_left (show 1 <= m by omega) hm0
    simp only [Int.mul_one] at this
    omega
  have h7 := Int.mul_lt_mul_of_pos_left h6 (by omega : 0 < m)
  rw [Int.mul_comm m q] at h7
  rw [Int.mul_sub] at h5
  have h8 : m*(m-1)*(q+1)=q*(m*(m-1))+m*(m-1) := by
    rw [Int.mul_add,Int.mul_one,Int.mul_comm (m*(m-1)) q]
  constructor <;> omega

/-- In a parallel class with a negative plane mass -d, all negative
    planes have that mass if total negative mass B<q. The remaining
    planes have mass at least q-d. This arithmetic contradicts q>B+n+1. -/
theorem negative_plane (q n B a d : Int)
    (hn : 0<=n) (hB : 0<=B) (hq : B+n+1<q)
    (ha : 1<=a) (hd : 1<=d) (hbad : a*d<=B)
    (hclass : (q-a)*(q-d)<=n*q+a*d) : False := by
  have hp := Int.mul_nonneg (show 0<=a-1 by omega) (show 0<=d-1 by omega)
  simp only [Int.sub_mul,Int.mul_sub,Int.mul_one,Int.one_mul] at hp
  have hsum : a+d+n<q := by omega
  have h := Int.mul_lt_mul_of_pos_left hsum (show 0<q by omega)
  simp only [Int.mul_add] at h
  simp only [Int.sub_mul,Int.mul_sub] at hclass
  rw [Int.mul_comm a q, Int.mul_comm n q] at hclass
  omega

/-- Subtracting l near-full lines creates at most l(m-1) missing
    incidences and l(l-1)/2 overlap defects. The threshold guarantees
    nonnegative signed plane masses even for the worst l<=m. -/
theorem defect_threshold (q m l n B : Int)
    (hm : 2<=m) (hl : 0<=l) (hn : 0<=n) (hln : l+n=m)
    (hB : 2*B<=2*l*(m-1)+l*(l-1))
    (hq : 3*m*(m-1)+4<=2*q) : B+n+1<q := by
  have h0 := Int.mul_le_mul_of_nonneg_left (show l-1<=m-1 by omega) hl
  have h1 : 2*B<=3*l*(m-1) := by
    have h : 3*l*(m-1)=2*l*(m-1)+l*(m-1) := by
      rw [show (3:Int)=2+1 by decide,Int.add_mul,Int.add_mul,Int.one_mul]
    omega
  have h2 : 2*n<=3*n*(m-1) := by
    have h := Int.mul_le_mul_of_nonneg_left (show 2<=3*(m-1) by omega) hn
    rw [← Int.mul_assoc,Int.mul_comm n 3] at h
    rw [Int.mul_comm n 2] at h
    exact h
  have h3 : 3*l*(m-1)+3*n*(m-1)=3*m*(m-1) := by
    rw [← Int.add_mul,← Int.mul_add,hln]
  omega

/-- The weighted pair bound for a signed residual is strictly below q^2.
    The main ratio m(mq-1)/(q-1) is <m^2+1. -/
theorem ratio_gap (q m : Int) (hm : 1<=m) (hq : m*m+1<=q) :
    m*(m*q-1)<(q-1)*(m*m+1) := by
  have h1 : m*(m*q-1)=q*(m*m)-m := by
    rw [Int.mul_sub,Int.mul_one,← Int.mul_assoc,Int.mul_comm (m*m) q]
  have h2 : (q-1)*(m*m+1)=q*(m*m)+q-m*m-1 := by
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.one_mul]
    omega
  omega

theorem square_gap (q m : Int) (hm : 1<=m) (hq : m*m+1<=q) :
    (2*m-1)*(m*m+1)<q*q := by
  have h := Int.mul_nonneg (show 0<=m-1 by omega) (show 0<=m-1 by omega)
  simp only [Int.sub_mul,Int.mul_sub,Int.mul_one,Int.one_mul] at h
  have h1 : 2*m-1<q := by omega
  have hq0 : 0<q := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left hq (show 0<=2*m-1 by omega)
  have h3 := Int.mul_lt_mul_of_pos_right h1 hq0
  omega

#print axioms short_gap
#print axioms negative_plane
#print axioms defect_threshold
#print axioms ratio_gap
#print axioms square_gap
end SmallCongruenceSets56
