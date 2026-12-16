import Std
set_option maxHeartbeats 0
namespace OuyangDyson3

theorem integer_energy_gap (r x : Int) : r * (r-x) >= (x+1)*(r-x) := by
  have h : 0 <= (r-x)*(r-x-1) := by
    by_cases h : r <= x
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem product_from_energy (m c x : Int)
    (h : m*c-x*(m+c-4) <= 2*x) :
    (m-x)*(c-x) <= x*(x-2) := by grind

theorem product_lower (a b : Int) (ha : 1 <= a) (hb : 1 <= b) :
    a+b-1 <= a*b := by
  have h := Int.mul_nonneg (show 0 <= a-1 by omega) (show 0 <= b-1 by omega)
  grind

theorem prime_cutoff (m c n p : Int) (hm : n <= m) (hc : n <= c)
    (hp : m+c=p-n+4) (h : (m-(n-1))*(c-(n-1)) <= (n-1)*(n-3)) :
    p <= n*n-n-2 := by
  have h0 := product_lower (m-(n-1)) (c-(n-1)) (by omega) (by omega)
  grind

theorem empty_inclusion_cap (m c n : Int) (hn : 5 <= n) (hm : m <= c)
    (h : (m-(n-1))*(c-(n-1)) <= (n-1)*(n-3)) : m <= 2*n-4 := by
  by_cases hpos : m <= 2*n-4
  · exact hpos
  have ha : n-2 <= m-(n-1) := by omega
  have hb : n-2 <= c-(n-1) := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right ha (show 0 <= c-(n-1) by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hb (show 0 <= n-2 by omega)
  grind

theorem saturated_columns_impossible (n : Int) (hn : 5 <= n) :
    3*n-7 < n*(n-3) := by
  have h := Int.mul_nonneg (show 0 <= n-5 by omega) (show 0 <= n-1 by omega)
  grind

theorem energy_cap_quadratic (a b : Int) (h : (b+1)*a*a <= (a+b-2)*(b*b+a)) :
    b*a*a <= a*(b*b+b-2)+b*b*(b-2) := by grind

theorem four_pairs_twelve : 3*18 < (12:Nat)*11/2 := by decide

theorem eleven_classes_core : 4*20 > (13:Nat)*12/2 := by decide

#print axioms integer_energy_gap
#print axioms product_from_energy
#print axioms product_lower
#print axioms prime_cutoff
#print axioms empty_inclusion_cap
#print axioms saturated_columns_impossible
#print axioms energy_cap_quadratic
#print axioms four_pairs_twelve
#print axioms eleven_classes_core
end OuyangDyson3
