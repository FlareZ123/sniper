import Std

namespace ActiveLeastLow83

-- The exact arithmetic margins in the low-band proof.
theorem quadratic_margin (g p : Int) (hp : 3 <= p) (hg : 81 <= g)
    (hp2 : p*p <= g) : 3*p < g := by
  by_cases h : p <= 26
  · omega
  · have hpos : 0 < p*(p-3) := Int.mul_pos (by omega) (by omega)
    grind

theorem cubic_margin (g p : Int) (hp : 3 <= p) (hg : 81 <= g)
    (hp2 : p*p <= g) : 3*(2*g*p+5*p+7) < (2*g-1)*(g-1) := by
  have h5 : 5*p <= g := by
    by_cases h : p <= 4
    · omega
    · have hnon : 0 <= p*(p-5) := Int.mul_nonneg (by omega) (by omega)
      grind
  have h1 : 5*(g*p) <= g*g := by
    have H := Int.mul_le_mul_of_nonneg_left h5 (show 0 <= g by omega)
    simpa [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc] using H
  have h2 : 3*g <= g*p := by
    have H := Int.mul_le_mul_of_nonneg_left hp (show 0 <= g by omega)
    simpa [Int.mul_comm] using H
  have h3 : 15*p <= 3*g := by omega
  grind

theorem at_most_two (p L i j h : Int) (hp : 0 < p) (hL : L < 2*p)
    (hi : 0 <= i) (hj : i+p <= j) (hh : j+p <= h) (hhL : h < L) : False := by omega

theorem at_most_one (p L i j : Int) (hp : 0 < p) (hL : L <= p)
    (hi : 0 <= i) (hj : i+p <= j) (hjL : j < L) : False := by omega

theorem weak_endpoints (p q : Int) (hp : 3 <= p) (hq : p+2 <= q) :
    3*p-1 < 3*q ∧ (3*p-1)-q+1 < 2*p := by omega

theorem first_band (p q k : Int) (hp : 3 <= p) (hq : p+2 <= q)
    (hk : k <= 2*p) : k < 2*q ∧ k-q+1 < p := by omega

end ActiveLeastLow83

#print axioms ActiveLeastLow83.quadratic_margin
#print axioms ActiveLeastLow83.cubic_margin
#print axioms ActiveLeastLow83.at_most_two
#print axioms ActiveLeastLow83.at_most_one
#print axioms ActiveLeastLow83.weak_endpoints
#print axioms ActiveLeastLow83.first_band
