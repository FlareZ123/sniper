import Std

namespace MixedExponent84

-- Clearing denominators from E/16 > 20/3 + E/45.
theorem mean_small_d5 (E : Int) (hE : 225 <= E) :
    4800 < 29*E := by omega

-- Clearing denominators from E/16 > 12 + E/210.
theorem mean_small_d3 (E : Int) (hE : 1225 <= E) :
    40320 < 194*E := by omega

-- A binomial coefficient C >= n*(d-2)/3 defeats the pointwise
-- interval errors once the exponent has two repeated prime factors.
theorem large_quotient_margin (E d C n : Int) (hE : 225 <= E)
    (hd : 3 <= d) (hn : 1 <= n) (hC : 0 <= C)
    (hbin : n*(d-2) <= 3*C) : 16*n*(d-1) < E*C := by
  have h1 := Int.mul_le_mul_of_nonneg_right hE hC
  have h2 := Int.mul_lt_mul_of_pos_left (by omega : 16*(d-1) < 75*(d-2)) (by omega : 0 < n)
  grind

-- Squarefree exponents: reduced cyclic case, same-size same-multiple
-- pair of unit residues with gap at least 3 and prime d>=7.
theorem squarefree_cyclic_margin (d g C n : Int) (hd : 7 <= d)
    (hg : 3 <= g) (hC : d-2 <= C) (hn : 2*n <= d+1) :
    2*d*n <= (d-2)*g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= C)
  have h3 := Int.mul_le_mul_of_nonneg_left hC (by omega : 0 <= 3*(d-2))
  have h4 := Int.mul_le_mul_of_nonneg_left hn (by omega : 0 <= d)
  have h5 := Int.mul_nonneg (by omega : 0 <= d-7) (by omega : 0 <= 2*d+1)
  grind

theorem squarefree_d5_margin (g C n : Int) (hg : 4 <= g)
    (hC : 3 <= C) (hn : n <= 3) : 10*n <= 3*g*C := by
  have h := Int.mul_le_mul_of_nonneg_right hg (by omega : 0 <= C)
  grind

theorem squarefree_noncyclic_margin (d g C n N : Int)
    (hd : 5 <= d) (hg : 3 <= g) (hN : 3*d <= N)
    (hC : N-2 <= C) (hn : n <= d) : 2*d*n <= (d-2)*g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= C)
  have h3 := Int.mul_le_mul_of_nonneg_left hC (by omega : 0 <= 3*(d-2))
  have h4 := Int.mul_le_mul_of_nonneg_left hn (by omega : 0 <= 2*d)
  have h5 := Int.mul_nonneg (by omega : 0 <= d-5) (by omega : 0 <= 7*d+11)
  grind

-- The numerical rational margins used with sin x >= x-x^3/6,
-- cos x >= 1-x^2/2, 3<pi, pi^2<10, pi^3<32.
theorem hinge_trig_margin : (5*15*1350 : Int) < 2*13*(3*1350-32) := by decide

theorem cosine_margin : (19*450 : Int) < 20*(450-10) := by decide

theorem sqrt_five_margin : (11*11 : Int) < 5*25 := by decide

#print axioms mean_small_d5
#print axioms mean_small_d3
#print axioms large_quotient_margin
#print axioms squarefree_cyclic_margin
#print axioms squarefree_d5_margin
#print axioms squarefree_noncyclic_margin
#print axioms hinge_trig_margin
#print axioms cosine_margin
#print axioms sqrt_five_margin

end MixedExponent84
