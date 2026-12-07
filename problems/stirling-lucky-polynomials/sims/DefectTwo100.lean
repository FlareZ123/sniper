import Std
namespace DefectTwo100
def aa (n : Int) : Int := 840*(n+3)^2*(n+1)*(2*n-1)
def bb (n : Int) : Int := 105*(2*n-1)*(29*n^3+269*n^2+788*n+1116)
def cc (n : Int) : Int := 32*(88*n^5-96*n^4-3129*n^3-9741*n^2-2662*n+4620)
def ee (n : Int) : Int := (3*n+1)*aa n-cc n

set_option maxHeartbeats 1000000 in
theorem shifted_cc (x : Int) : cc (x+8) =
    2816*x^5+109568*x^4+1603808*x^3+10523488*x^2+27083072*x+7943040 := by
  unfold cc
  grind

set_option maxHeartbeats 1000000 in
theorem shifted_ee (x : Int) : ee (x+8) =
    2224*x^5+126472*x^4+2792752*x^3+30186272*x^2+160304128*x+335091960 := by
  unfold ee aa cc
  grind

set_option maxHeartbeats 4000000 in
theorem shifted_square (x : Int) : ee (x+8)^2-(3*(x+8)+1)*bb (x+8)^2 =
    4946176*x^10+451283156*x^9+18416329680*x^8+442732843869*x^7+
    6945439919641*x^6+74320255581375*x^5+549589777029111*x^4+
    2774583332005672*x^3+9156337076989624*x^2+
    17845049175251760*x+15605114624391600 := by
  unfold ee aa bb cc
  grind

theorem cc_pos (n : Int) (hn : 8 ≤ n) : 0 < cc n := by
  have h : 0 ≤ n-8 := by omega
  have h2 := Int.pow_nonneg (m := 2) h
  have h3 := Int.pow_nonneg (m := 3) h
  have h4 := Int.pow_nonneg (m := 4) h
  have h5 := Int.pow_nonneg (m := 5) h
  have he := shifted_cc (n-8)
  have heq : n-8+8=n := by omega
  rw [heq] at he
  omega

theorem ee_pos (n : Int) (hn : 8 ≤ n) : 0 < ee n := by
  have h : 0 ≤ n-8 := by omega
  have h2 := Int.pow_nonneg (m := 2) h
  have h3 := Int.pow_nonneg (m := 3) h
  have h4 := Int.pow_nonneg (m := 4) h
  have h5 := Int.pow_nonneg (m := 5) h
  have he := shifted_ee (n-8)
  have heq : n-8+8=n := by omega
  rw [heq] at he
  omega

theorem ee_square_pos (n : Int) (hn : 8 ≤ n) : (3*n+1)*bb n^2 < ee n^2 := by
  have h : 0 ≤ n-8 := by omega
  have h2 := Int.pow_nonneg (m := 2) h
  have h3 := Int.pow_nonneg (m := 3) h
  have h4 := Int.pow_nonneg (m := 4) h
  have h5 := Int.pow_nonneg (m := 5) h
  have h6 := Int.pow_nonneg (m := 6) h
  have h7 := Int.pow_nonneg (m := 7) h
  have h8 := Int.pow_nonneg (m := 8) h
  have h9 := Int.pow_nonneg (m := 9) h
  have h10 := Int.pow_nonneg (m := 10) h
  have he := shifted_square (n-8)
  have heq : n-8+8=n := by omega
  rw [heq] at he
  omega

theorem bb_pos (n : Int) (hn : 8 ≤ n) : 0 < bb n := by
  have hn0 : 0 ≤ n := by omega
  have h2 := Int.pow_nonneg (m := 2) hn0
  have h3 := Int.pow_nonneg (m := 3) hn0
  have h1 : 0 < 105*(2*n-1) := by omega
  have h : 0 < 29*n^3+269*n^2+788*n+1116 := by omega
  exact Int.mul_pos h1 h

theorem ratio_step_identity (n : Int) :
    4*(n+1)^2*(3*n+1)-(3*n+4)*(2*n+1)^2=n := by grind

theorem lt_of_sq_lt {a b : Int} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a^2 < b^2) : a < b := by
  by_cases hle : b ≤ a
  · have h1 := Int.mul_le_mul_of_nonneg_left hle hb
    have h2 := Int.mul_le_mul_of_nonneg_right hle ha
    have h3 : b*b ≤ a*a := Int.le_trans h1 h2
    simp [Int.pow_succ] at h
    omega
  · omega

set_option maxHeartbeats 2000000 in
theorem positive_quadratic (n A B : Int) (hn : 8 ≤ n) (hA : 0 < A) (hB : 0 ≤ B)
    (hr : (3*n+1)*B^2 ≤ A^2) : 0 < aa n*A^2-bb n*A*B-cc n*B^2 := by
  let k := 3*n+1
  have hk : 0 < k := by dsimp [k]; omega
  have ha2 : 0 < A^2 := Int.pow_pos hA
  have hb2 : 0 ≤ bb n^2 := Int.pow_nonneg (Int.le_of_lt (bb_pos n hn))
  have he := ee_square_pos n hn
  have hmul := Int.mul_lt_mul_of_pos_right he ha2
  have hrr : k*B^2 ≤ A^2 := hr
  have hmul2 := Int.mul_le_mul_of_nonneg_left hrr (Int.mul_nonneg (Int.le_of_lt hk) hb2)
  have hs : (k*bb n*B)^2 < (ee n*A)^2 := by
    have e1 : (k*bb n*B)^2 = (k*bb n^2)*(k*B^2) := by grind
    have e2 : (ee n*A)^2 = ee n^2*A^2 := by grind
    rw [e1,e2]
    exact Int.lt_of_le_of_lt hmul2 hmul
  have hx : 0 ≤ k*bb n*B := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hk) (Int.le_of_lt (bb_pos n hn))) hB
  have hy : 0 ≤ ee n*A := Int.mul_nonneg (Int.le_of_lt (ee_pos n hn)) (Int.le_of_lt hA)
  have hxy := lt_of_sq_lt hx hy hs
  have hxy2 := Int.mul_lt_mul_of_pos_right hxy hA
  have hcc := Int.mul_le_mul_of_nonneg_left hrr (Int.le_of_lt (cc_pos n hn))
  have heq : ee n*A*A-k*bb n*B*A = k*(aa n*A^2-bb n*A*B)-cc n*A^2 := by
    unfold ee k
    grind
  have hh : 0 < ee n*A*A-k*bb n*B*A := by omega
  rw [heq] at hh
  have hkf : 0 < k*(aa n*A^2-bb n*A*B-cc n*B^2) := by
    have e3 : k*(aa n*A^2-bb n*A*B-cc n*B^2) = k*(aa n*A^2-bb n*A*B)-cc n*(k*B^2) := by grind
    rw [e3]
    omega
  by_cases hf : aa n*A^2-bb n*A*B-cc n*B^2 ≤ 0
  · have hz := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hk) hf
    omega
  · omega

#print axioms shifted_cc
#print axioms shifted_ee
#print axioms shifted_square
#print axioms cc_pos
#print axioms ee_pos
#print axioms ee_square_pos
#print axioms bb_pos
#print axioms ratio_step_identity
#print axioms lt_of_sq_lt
#print axioms positive_quadratic
end DefectTwo100
