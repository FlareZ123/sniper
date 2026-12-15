import Std
namespace ScherbakRankThree62
theorem quadratic_discriminant (d : Int) (hd : d >= 5) :
  16*d - 24*(d-1) < 0 := by omega
theorem gap2 (d : Int) : 2*(d-3) < 2*d := by omega
theorem gap3 (d : Int) (hd : d >= 5) :
  24*(d-4)^2 < 25*d*(d-1) := by
  have h0 : 0 <= d*d := Int.mul_nonneg (by omega) (by omega)
  have he : 25*d*(d-1) - 24*(d-4)^2 = d*d+167*d-384 := by grind
  omega
theorem ratio_bound (d b j : Int) (hj : 0 <= j) (h : b+3+j <= d) (hb : b >= 1) :
  (j+2)*(d-b-j-1)*(b+2) <= 2*(j+1)*(b+j+2)*(d-b-1) := by
  have h1 : (j+2) <= 2*(j+1) := by omega
  have h2 : d-b-j-1 <= d-b-1 := by omega
  have h3 : b+2 <= b+j+2 := by omega
  have h4 : 0 <= d-b-j-1 := by omega
  have h5 : 0 <= b+2 := by omega
  have h6 : 0 <= 2*(j+1) := by omega
  have h7 : 0 <= d-b-1 := by omega
  calc
    (j+2)*(d-b-j-1)*(b+2) <= 2*(j+1)*(d-b-j-1)*(b+2) := Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_right h1 h4) h5
    _ <= 2*(j+1)*(d-b-1)*(b+2) := Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_left h2 h6) h5
    _ <= 2*(j+1)*(b+j+2)*(d-b-1) := by
      have hm := Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_left h3 h6) h7
      grind
#print axioms quadratic_discriminant
#print axioms gap2
#print axioms gap3
#print axioms ratio_bound
end ScherbakRankThree62
