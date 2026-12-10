import Std
set_option grind.warning false

-- Scalar cores of the bounded-excess alternating-prefix theorem.
theorem pair_main_margin (J s E n : Int) (hJ : 1 ≤ J) (hs : 1 ≤ s ∧ s ≤ J) (hE : n ≤ E) (hn : 0 ≤ n) :
    2*J*(J+1)*E-(J+1)*s*n ≥ J*(J+1)*E := by
  have h1 := Int.mul_nonneg (show 0 ≤ J-s by omega) hn
  have h2 := Int.mul_nonneg (show 0 ≤ J by omega) (show 0 ≤ E-n by omega)
  have h3 : 0 ≤ J*E-s*n := by grind
  have h4 := Int.mul_nonneg (show 0 ≤ J+1 by omega) h3
  grind

theorem near_hub_margin (s L : Int) (hs : 1 ≤ s) (hL : s+1 ≤ L) : 12*L-10*s-1 > 0 := by omega

theorem small_conflict_error (K : Int) (hK : 3 ≤ K) :
    (K+1)*43 < 256*K := by omega

theorem large_hub_square (n M B J : Int) (hn : 0 ≤ n) (hm : 15*n ≤ 16*M) (hb : 16*(B+2*J) ≤ n) :
    4*(M*M-n*(B+2*J)) ≥ 3*n*n := by
  have h1 := Int.mul_nonneg hn (show 0 ≤ 16*M-15*n by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ 16*M-15*n by omega) (show 0 ≤ 16*M+15*n by omega)
  have h3 := Int.mul_nonneg hn (show 0 ≤ n-16*(B+2*J) by omega)
  have h4 : 256*M*M ≥ 225*n*n := by grind
  have h5 : 16*n*(B+2*J) ≤ n*n := by grind
  have h6 := Int.mul_nonneg hn hn
  grind

#print axioms pair_main_margin
#print axioms near_hub_margin
#print axioms small_conflict_error
#print axioms large_hub_square
