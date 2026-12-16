import Std

namespace OddFolded56

theorem adjacent_product (k : Int) : 0 <= k * (k+1) := by
  by_cases hk : 0 <= k
  · exact Int.mul_nonneg hk (by omega)
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem folded_psd_plus (a k : Int) (h : a = 4*k+1) : 0 <= (a-1)*(a+3) := by
  rw [h]
  have he : (4*k+1-1)*(4*k+1+3) = 16*(k*(k+1)) := by grind
  rw [he]
  exact Int.mul_nonneg (by decide) (adjacent_product k)

theorem folded_psd_minus (a k : Int) (h : a = 4*k-1) : 0 <= (a-3)*(a+1) := by
  rw [h]
  have he : (4*k-1-3)*(4*k-1+1) = 16*((k-1)*k) := by grind
  rw [he]
  have hh : 0 <= (k-1)*k := by
    have hh := adjacent_product (k-1)
    simpa using hh
  exact Int.mul_nonneg (by decide) hh

theorem constant_minus (d : Int) : d*d-2*d-3 = (d-3)*(d+1) := by grind

theorem constant_plus (d : Int) : d*d+2*d-3 = (d-1)*(d+3) := by grind

theorem minus_cancel (d M c s u a : Int)
    (hvol : M = (d-1)*c+s+u)
    (ha : c-u <= a) :
    (d-3)*c+2*(c-s)-2*a <= 2*M-(d+1)*c-4*s := by grind

theorem plus_cancel (d c s a v : Int) (hv : v = 2*c-a) :
    (d-3)*c+2*(c-s)+2*a = (d+3)*c-2*(s+v) := by grind

theorem gap_polynomial (d : Int) :
    4*(d-3)*(d+1)+2*(d+1)*(2*d-1)-2*(2*d-1)*(2*d-1) = 2*(d-8) := by grind

theorem odd_class3_bound (d M c : Int) (hd : 11 <= d) (hM : 0 < M) 
    (h : (d-3)*(d+1)*c*c+(d+1)*c*M <= 2*M*M) :
    (2*d-1)*c < 2*M := by
  by_cases hn : (2*d-1)*c < 2*M
  · exact hn
  · exfalso
    have hz : 2*M <= (2*d-1)*c := by omega
    let w := 2*d-1
    let z := w*c
    have hw : 0 <= w := by dsimp [w]; omega
    have hz' : 2*M <= z := hz
    have hz0 : 0 <= z := by omega
    have hsq : (2*M)*(2*M) <= z*z := Int.mul_le_mul hz' hz' (by omega) hz0
    have h1 := Int.mul_le_mul_of_nonneg_left hsq (show 0 <= (d-3)*(d+1) from Int.mul_nonneg (by omega) (by omega))
    have h2 := Int.mul_le_mul_of_nonneg_right hz' (show 0 <= (d+1)*M*w from Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hw)
    have h3 := Int.mul_le_mul_of_nonneg_right h (Int.mul_nonneg hw hw)
    have hpos : 0 < 2*(d-8)*M*M := Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) (by omega)) hM) hM
    have he1 : ((d-3)*(d+1)*c*c+(d+1)*c*M)*(w*w) = (d-3)*(d+1)*z*z + z*((d+1)*M*w) := by dsimp [z]; grind
    have he2 : (d-3)*(d+1)*((2*M)*(2*M)) + (2*M)*((d+1)*M*w) - (2*M*M)*(w*w) = 2*(d-8)*M*M := by dsimp [w]; grind
    grind

theorem local_defect_worst (d : Int) (hd : 17 <= d) :
    d*d+13*d-48 < 2*d*(d-2) := by
  have h : 0 <= d*(d-17) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem local_defect_bound (d r : Int) (hd : 17 <= d) (hr : r <= d-5) :
    6*(d-2)+d*r+6*(2*r+4) < 2*d*(d-2) := by
  have h := local_defect_worst d hd
  have hm := Int.mul_le_mul_of_nonneg_left hr (show 0 <= d+12 from by omega)
  grind

theorem local_defect_13 : (6*(13-2)+13*4+6*(2*4+4) : Int) < 2*13*(13-2) := by decide

theorem seven_code_gap : ((7-3)*(7+1)*10*10+(7+1)*10*64 : Int) > 2*64*64 := by decide

-- All values from the Harper central-shadow and spectral minority snapping table.
def snap (d M r m : Nat) : Nat := ((d-2)*r*M)/((d-2)*M-2*(d-1)*m)

theorem snap11 : snap 11 1024 4 385 = 24 ∧ snap 11 1024 4 24 = 4 := by decide

theorem snap13 : snap 13 4096 4 1585 = 25 ∧ snap 13 4096 4 25 = 4 := by decide

theorem snap15 : snap 15 16384 4 6475 = 26 ∧ snap 15 16384 4 26 = 4 := by decide

theorem table_harper : (252*11 : Nat) > (102+4)*12 ∧ 924*13 > (341+4)*14 ∧ 3432*15 > (1170+4)*16 := by decide

#print axioms adjacent_product
#print axioms folded_psd_plus
#print axioms folded_psd_minus
#print axioms constant_minus
#print axioms constant_plus
#print axioms minus_cancel
#print axioms plus_cancel
#print axioms gap_polynomial
#print axioms odd_class3_bound
#print axioms local_defect_worst
#print axioms local_defect_bound
#print axioms local_defect_13
#print axioms seven_code_gap
#print axioms snap11
#print axioms snap13
#print axioms snap15
#print axioms table_harper
end OddFolded56
