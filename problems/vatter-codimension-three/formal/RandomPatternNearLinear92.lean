import Std

namespace RandomPatternNearLinear92

theorem m_square_le_four_product (m : Nat) (hm : 4 <= m) :
    m*m <= 4*(m-1)*(m-2) := by
  have h1 : m <= 2*(m-1) := by omega
  have h2 : m <= 2*(m-2) := by omega
  have h := Nat.mul_le_mul h1 h2
  grind

theorem wedge_probability_numerator (m k s : Nat)
    (hm : 4 <= m) (hs : s <= 2*m*k^2) :
    2*s^2 <= 32*k^4*(m-1)*(m-2) := by
  have hprod := m_square_le_four_product m hm
  have hs2 := Nat.mul_le_mul hs hs
  have hmul := Nat.mul_le_mul_left (4*k^4) hprod
  grind

theorem local_degree_square (k d : Nat) (hd : d <= 2*k) :
    d^2 <= 4*k^2 := by
  have h := Nat.mul_le_mul hd hd
  grind

#print axioms RandomPatternNearLinear92.m_square_le_four_product
#print axioms RandomPatternNearLinear92.wedge_probability_numerator
#print axioms RandomPatternNearLinear92.local_degree_square

end RandomPatternNearLinear92
