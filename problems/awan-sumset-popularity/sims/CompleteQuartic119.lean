import Std
set_option warningAsError true
set_option maxHeartbeats 1000000
namespace CompleteQuartic119

theorem binary_factor (X Y : Int) :
    -X^4+Y^4+(X-Y)^4 = 2*Y*(Y-X)*(Y^2-X*Y+2*X^2) := by grind

theorem quadratic_discriminant (X Y : Int) :
    4*(Y^2-X*Y+2*X^2) = (2*Y-X)^2+7*X^2 := by grind

theorem equal_cofactor :
    (0:Int)^2-1*0+2*1^2 = (1:Int)^2-1*1+2*1^2 := by decide

theorem mediant_square_gap (a b : Int) :
    (a+b)^2-a^2=b*(2*a+b) := by grind

theorem positive_gap (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    0 < (a+b)^2-a^2 := by
  rw [mediant_square_gap]
  apply Int.mul_pos hb
  omega

theorem cutoff_band (Y h s B j r : Int)
    (hs : 0 < s) (hB : s <= B) (hj : 0 <= j) (hr : j <= r)
    (hleft : Y+j*s <= h) (hright : h < Y+(j+1)*s) :
    0 <= h-Y ∧ h-Y <= (r+1)*B := by
  have hz : 0 <= j*s := Int.mul_nonneg hj (by omega)
  have hjr : j+1 <= r+1 := by omega
  have hrp : 0 <= r+1 := by omega
  have hp := Int.mul_le_mul_of_nonneg_right hjr (by omega : 0 <= s)
  have hq := Int.mul_le_mul_of_nonneg_left hB hrp
  omega

#print axioms binary_factor
#print axioms quadratic_discriminant
#print axioms equal_cofactor
#print axioms mediant_square_gap
#print axioms positive_gap
#print axioms cutoff_band
end CompleteQuartic119
