import Std

namespace Agent97

-- The square inequality underpinning the 3/2 coefficient.
theorem quadratic (r m : Int) : 4*m*(r-m) <= r*r := by
  have h : 0 <= (2*m-r)*(2*m-r) := by
    by_cases h : 0 <= 2*m-r
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

-- Clearing denominators, if max slope N/D >= 2m/r-1 then
-- the remaining overlap m(1-N/D) is at most r/2.
theorem weighted_saving (r m N D : Int)
    (hr : 0 < r) (hm : 0 <= m) (_hN : 0 <= N) (hD : 0 < D)
    (hs : 2*m*D <= r*(D+N)) : 2*m*(D-N) <= r*D := by
  have h1 : r*(D-N) <= 2*D*(r-m) := by grind
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= 2*m by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (quadratic r m) (show 0 <= D by omega)
  have h4 : r*(2*m*(D-N)) <= r*(r*D) := by grind
  exact Int.le_of_mul_le_mul_left h4 hr

-- Quotient-free form of the cutoff rounding estimate.
-- k=ceil((alpha-a)/i), A=a+1, and rho+k*j >= y.
theorem cutoff_round (i j A alpha rho k y : Int)
    (hi : 0 < i) (hj : 0 < j) (hk : k*i <= alpha-A+i)
    (hrel : y <= rho+k*j) : i*y+j*(A-i) <= i*rho+j*alpha := by
  have h1 := Int.mul_le_mul_of_nonneg_left hrel (show 0 <= i by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hk (show 0 <= j by omega)
  grind

-- The two cutoff inequalities imply the large max-slope bound.
-- N/D majorizes both slopes. We have already cleared denominators
-- in the two inequalities and used alphaP,betaQ <= r.
theorem slope_bound (i j x y r N D m : Int)
    (hi : 0 < i) (hj : 0 < j) (hD : 0 < D)
    (hx : m <= x) (hy : m <= y)
    (h1 : D*(i*y+j*x) <= r*(i*N+j*D))
    (h2 : D*(i*y+j*x) <= r*(j*N+i*D)) :
    2*m*D <= r*(D+N) := by
  have h3 := Int.mul_le_mul_of_nonneg_left hx (show 0 <= j by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hy (show 0 <= i by omega)
  have h5 : (i+j)*m <= i*y+j*x := by grind
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (show 0 <= D by omega)
  have h7 : (i+j)*(2*m*D) <= (i+j)*(r*(D+N)) := by grind
  exact Int.le_of_mul_le_mul_left h7 (by omega)

-- If the rectangle envelope costs at most R+m(1-N/D),
-- then the integer stabilization power is at most (3R+1)/2.
theorem final_bound (R k m N D : Int)
    (hR : 0 <= R) (hm : 0 <= m) (hN : 0 <= N) (hD : 0 < D)
    (hs : 2*m*D <= (R+1)*(D+N))
    (hk : D*(k-R) <= m*(D-N)) : 2*k <= 3*R+1 := by
  have h := weighted_saving (R+1) m N D (by omega) hm hN hD hs
  have h2 : D*(2*k) <= D*(3*R+1) := by grind
  exact Int.le_of_mul_le_mul_left h2 hD

#print axioms quadratic
#print axioms weighted_saving
#print axioms cutoff_round
#print axioms slope_bound
#print axioms final_bound
end Agent97
