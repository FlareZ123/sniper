import Std

/-! Complete arithmetic exclusion for the odd-negative Pell Y branch of
Roldan's four-piece defect-two uniqueness question. No Pell orbit assumptions,
finite search bound, or external axioms. The polynomial P is an integer Runge
certificate forced between 13 and 14 by three quadratic equations. -/
namespace PellRunge90

def P (n x t k : Int) : Int :=
  52*k*k+4*k*n-16*k*x-39*n*n+(9*n+3*x)*t

-- The exact identity is valid without positivity assumptions.
theorem invariant (n x t k : Int)
    (hp : 2*x*x-5*n*n = -3)
    (htk : 4*t*k = 3*n*n+1)
    (hy : 2*(3*n-x)*(k+n-t)+t*t = 4*n*n+1) :
    t*P n x t k = 9*t+n-x+4*k := by
  have hnorm : 2*(3*n-x)*(3*n+x)=13*n*n+3 := by grind
  have hprod : 4*t*k*(13*k+n-4*x)=(3*n*n+1)*(13*k+n-4*x) := by rw [htk]
  have hyprod : 3*(3*n+x)*(2*(3*n-x)*(k+n-t)+t*t)=3*(3*n+x)*(4*n*n+1) := by rw [hy]
  have hnormprod : (2*(3*n-x)*(3*n+x))*(3*(k+n-t))=(13*n*n+3)*(3*(k+n-t)) := by rw [hnorm]
  unfold P
  grind

-- Lower bound: if 4(k-t) <= x-n, then the Y equation's LHS is
-- strictly smaller than 2(3n-x)(3n+x)/4 + tk = 4n^2+1.
theorem lower (n x t k : Int) (ht : 0<t) (htklt : t<k)
    (hg : 0<3*n-x)
    (hp : 2*x*x-5*n*n = -3)
    (htk : 4*t*k = 3*n*n+1)
    (hy : 2*(3*n-x)*(k+n-t)+t*t = 4*n*n+1) :
    4*t < n-x+4*k := by
  by_cases hn : 4*t < n-x+4*k
  · exact hn
  · have h1 : 4*(k+n-t) ≤ 3*n+x := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0≤2*(3*n-x) by omega)
    have h3 := Int.mul_lt_mul_of_pos_left htklt ht
    have hnorm : 2*(3*n-x)*(3*n+x)=13*n*n+3 := by grind
    grind

-- Positive Pell branch implies the elementary slope bounds x>5n/4 and
-- x<3n for n>=2. No irrational constants or Pell parametrization needed.
theorem xbounds (n x : Int) (hn : 2≤n) (hx : 0<x)
    (hp : 2*x*x-5*n*n = -3) : 5*n≤4*x ∧ x<3*n := by
  have hn2 : 4≤n*n := by
    have h := Int.mul_le_mul_of_nonneg_left hn (show 0≤n by omega)
    omega
  constructor
  · by_cases h : 5*n≤4*x
    · exact h
    · have h1 : 4*x<5*n := by omega
      have h2 := Int.mul_lt_mul_of_pos_left h1 (show 0<4*x+5*n by omega)
      grind
  · by_cases h : x<3*n
    · exact h
    · have h1 : 3*n≤x := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0≤x+3*n by omega)
      grind

-- The product equation and k<n force 4t>3n. With x>=5n/4,
-- this yields the upper bound without localizing the cubic root.
theorem upper (n x t k : Int) (hn : 0<n) (ht : 0<t) (hk : k<n)
    (hx : 5*n≤4*x) (htk : 4*t*k = 3*n*n+1) :
    n-x+4*k < 5*t := by
  have h := Int.mul_lt_mul_of_pos_left hk (show 0<4*t by omega)
  have htbound : 3*n<4*t := by
    by_cases hnt : 3*n<4*t
    · exact hnt
    · have h' := Int.mul_le_mul_of_nonneg_right (show 4*t≤3*n by omega) (show 0≤n by omega)
      grind
  omega

theorem no_solution (n x t k : Int) (hn : 2≤n) (hx : 0<x)
    (ht : 0<t) (htklt : t<k) (hk : k<n)
    (hp : 2*x*x-5*n*n = -3)
    (htk : 4*t*k = 3*n*n+1)
    (hy : 2*(3*n-x)*(k+n-t)+t*t = 4*n*n+1) : False := by
  have hxb := xbounds n x hn hx hp
  have hlo := lower n x t k ht htklt (by omega) hp htk hy
  have hhi := upper n x t k (by omega) ht hk hxb.1 htk
  have hi := invariant n x t k hp htk hy
  have hplo : 13<P n x t k := by
    by_cases h : 13<P n x t k
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show P n x t k≤13 by omega) (show 0≤t by omega)
      omega
  have hphi : P n x t k<14 := by
    by_cases h : P n x t k<14
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 14≤P n x t k by omega) (show 0≤t by omega)
      omega
  omega

#print axioms invariant
#print axioms lower
#print axioms xbounds
#print axioms upper
#print axioms no_solution
end PellRunge90
