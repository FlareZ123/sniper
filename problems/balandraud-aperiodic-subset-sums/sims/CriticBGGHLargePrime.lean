import Std

namespace CriticBGGH

-- All quantities integral; the analytic argument uses this after clearing denominators.
theorem cheap_full_coset (h m c k : Int)
    (hh : 1000 <= h) (hm : 1 <= m) (hc : 0 <= c)
    (hcH : 5*c <= h) (hcM : 5*c <= m) (hk : m-c <= k) :
    m*m + 2*m + 4 < 4*h + k*k + 2*h*k := by
  have hz : 0 <= m-c := by omega
  have hk0 : 0 <= k := by omega
  have hsq := Int.mul_nonneg (show 0 <= k-(m-c) by omega) (show 0 <= k+(m-c) by omega)
  have hcross := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= k-(m-c) by omega)
  have hcm := Int.mul_nonneg (show 0 <= h-5*c by omega) (show 0 <= m by omega)
  have hkm := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= m-5*c by omega)
  have hc2 := Int.mul_nonneg hc hc
  have hhm := Int.mul_nonneg (show 0 <= 6*h-10 by omega) (show 0 <= m by omega)
  grind

theorem greedy_pair_count (N j n q : Int) (hj : 0 <= j) (hn : j < n)
    (hq : 0 <= q) (hN : n*(q+2) < N) : 2*j+q*(j+1) < N := by
  have h1 := Int.mul_nonneg hq (show 0 <= n-j-1 by omega)
  grind

theorem period_large_intersection (n a h : Int) (hn0 : 0 <= n)
    (ha : a <= n) (hn : 16*h <= n*n) (hsq : (n-a)*(n-a) < 4*h) : n < 2*a := by
  by_cases hh : n < 2*a
  · exact hh
  · have hx : 0 <= n-2*a := by omega
    have hy : 0 <= 3*n-2*a := by omega
    have h1 := Int.mul_nonneg hx hy
    grind

-- The low-multiplicity bound is > 243*m^2/800.
theorem low_multiplicity_margin (m : Int) (hm : 1000 <= m) :
    200*(m*m+2*m+4) < 243*m*m := by
  have h1 := Int.mul_nonneg (show 0 <= m-1000 by omega) (show 0 <= m by omega)
  grind

#print axioms cheap_full_coset
#print axioms greedy_pair_count
#print axioms period_large_intersection
#print axioms low_multiplicity_margin
end CriticBGGH
