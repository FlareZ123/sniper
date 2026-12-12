import Std

set_option warningAsError true

namespace PaleyPrime65

-- Number of even-total-degree monomials used in the full-rank Gram matrix.
theorem momentRank (p m : Nat) (hp : 1000000 <= p)
    (hm : m = (p-3)/8) : p < (m+1)*(m+1) := by
  have hn : 10 <= m+1 := by omega
  have hlin : p < 9*(m+1) := by omega
  have hmul := Nat.mul_le_mul_right (m+1) (show 9 <= m+1 by omega)
  exact Nat.lt_of_lt_of_le hlin hmul

-- The degree cutoff from the weighted Cayley-Bacharach curve argument.
theorem lowDegree (p t D N : Int)
    (hp : 1000000 <= p) (ht : p-5 <= 2*t)
    (hD : 16*D <= p) (hN : N <= 2*p)
    (hCB : D*(t-D+3) <= N) : D <= 4 := by
  by_cases hn : D <= 4
  · exact hn
  · exfalso
    have h5 : 5 <= D := by omega
    have hpos : 0 <= t-D+3 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right h5 hpos
    omega

-- Degree <=4 curve and four independent square roots, with a conservative
-- branch count of 64, yield genus <=545.
theorem coverGenus (g G R : Int)
    (hg : g <= 3) (hR : R <= 64)
    (hRH : 2*G-2 <= 16*(2*g-2+R)) : G <= 545 := by omega

-- Hasse-Weil upper bound plus eight discarded endpoints and at most sixteen
-- singular points is smaller than one quarter of the clique.
theorem sieveNumerical (p q : Int) (hp : 1000000 <= p)
    (hs : 1000*q <= p+1000) :
    p+1+1090*q+16*24 < 4*(p-1) := by omega

-- The irreducible component with >=(p-1)/4 points cannot be distinct from
-- its antipode if fewer than one hundred clique points miss the antipode.
theorem antipodalBezout (p N : Int) (hp : 1000000 <= p)
    (hN : p-1 <= 4*N) : 16 < N-99 := by omega

-- After C=-C, all but <=99 clique points are in C; neither a circle nor a
-- square line with an outside point has sufficient clique capacity.
theorem finalCapacity (p N : Int) (hp : 1000000 <= p)
    (hN : p-100 <= N) : p+1 < 2*N := by omega

#print axioms momentRank
#print axioms lowDegree
#print axioms coverGenus
#print axioms sieveNumerical
#print axioms antipodalBezout
#print axioms finalCapacity

end PaleyPrime65
