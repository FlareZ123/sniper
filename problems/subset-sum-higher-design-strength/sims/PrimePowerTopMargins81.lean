import Std
namespace PrimePowerTopMargins81

theorem quadratic_factor (p h k : Int) :
    2*k*(p*h-2*k)-(p-1)*h*h = (2*k-h)*((p-1)*h-2*k) := by grind

theorem lower_quadratic (p h k : Int)
    (hp : p >= 2) (hh : h >= 0) (hk : 2*k >= h)
    (hk' : 4*k <= p*h) : 2*k*(p*h-2*k) >= (p-1)*h*h := by
  have hph : 0 <= (p-2)*h := Int.mul_nonneg (by omega) hh
  have ha : 0 <= 2*k-h := by omega
  have hb : 0 <= (p-1)*h-2*k := by grind
  have hm := Int.mul_nonneg ha hb
  rw [← quadratic_factor p h k] at hm
  omega

theorem uniform_error_margin (p h : Int) (hp : p > 0) (hh : h >= 100*p) :
    5*h+264*p < 8*h := by omega

theorem uniform_square_margin (p h : Int) (hp : p > 0) (hh : h >= 100*p) :
    25*h > 14*h+864*p := by omega

theorem large_prime_error_margin (p h : Int) (hp : p >= 7) (hh : h >= p*p) :
    5*h+216*p < 8*(p-1)*h := by
  have hpos : 0 < p := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right (show 7 <= p by omega) (show 0 <= p by omega)
  have hp7 : 7*p <= h := by omega
  have h43 : 43*h >= 301*p := by omega
  have hnon := Int.mul_nonneg (show 0 <= 8*p-56 by omega) (show 0 <= h by omega)
  grind

theorem large_prime_square_margin (p h : Int) (hp : p >= 11) (hh : h >= p*p) :
    p*p*h > 14*h+704*p := by
  have hp11 := Int.mul_le_mul_of_nonneg_right hp (show 0 <= p by omega)
  have hp121 := Int.mul_le_mul_of_nonneg_left hp (show 0 <= (11 : Int) by omega)
  have h11 : 11*p <= h := by omega
  have h121 : 121 <= p*p := by omega
  have hnon := Int.mul_nonneg (show 0 <= p*p-121 by omega) (show 0 <= h by omega)
  grind

theorem seven_square_margin (h : Int) (hh : h >= 343) : 49*h > 14*h+704*7 := by omega

#print axioms quadratic_factor
#print axioms lower_quadratic
#print axioms uniform_error_margin
#print axioms uniform_square_margin
#print axioms large_prime_error_margin
#print axioms large_prime_square_margin
#print axioms seven_square_margin
end PrimePowerTopMargins81
