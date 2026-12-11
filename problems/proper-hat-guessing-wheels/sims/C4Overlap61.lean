import Std
namespace C4Overlap61

/-- The extra low-line mass forced by cells outside all high lines. -/
theorem matrix_plane (n m h e d : Int)
    (hn : 0 ≤ n) (hh : 0 ≤ h ∧ h ≤ 2*n) (he : 0 ≤ e) (hd : 0 ≤ d)
    (hm : 19*n*n ≤ 70*m)
    (hs : 4*m ≤ h*h + 4*e)
    (hu : 2*m ≤ n*h+e)
    (hx : 14*m-7*e-4*n*h ≤ d) :
    6090*m-3325*n*h+1806*n*n ≤ 7750*e+625*d := by
  by_cases H0 : 1000*h ≤ 293*n
  · have H := Int.mul_nonneg hn (show 0 ≤ 293*n-1000*h by omega)
    grind
  · by_cases H1 : 1000*h ≤ 674*n
    · have H := Int.mul_nonneg (show 0 ≤ 1000*h-293*n by omega) (show 0 ≤ 674*n-1000*h by omega)
      have H' := Int.mul_nonneg hn (show 0 ≤ 1000*h-293*n by omega)
      grind
    · by_cases H2 : 1000*h ≤ 1042*n
      · have H := Int.mul_nonneg (show 0 ≤ 1000*h-674*n by omega) (show 0 ≤ 1042*n-1000*h by omega)
        have H' := Int.mul_nonneg hn (show 0 ≤ 1000*h-674*n by omega)
        grind
      · by_cases H3 : 7*h ≤ 8*n
        · have H := Int.mul_nonneg (show 0 ≤ 1000*h-1042*n by omega) (show 0 ≤ 8*n-7*h by omega)
          have H' := Int.mul_nonneg hn (show 0 ≤ 8*n-7*h by omega)
          by_cases H4 : 4*m ≤ h*h <;> grind
        · have H := Int.mul_nonneg hn (show 0 ≤ 7*h-8*n by omega)
          by_cases H4 : 7*m ≤ 2*n*h <;> grind

/-- Surplus above the fixed high-line threshold 4n/7 pays for low mass. -/
theorem pair_surplus (n l h : Int)
    (hn : 0 < n) (hl : 0 ≤ l ∧ l ≤ h) (hh : h ≤ n)
    (hc : 10*(n-l)*(n-h) ≤ 3*n*(2*n-l-h)) :
    max 0 (7*h-4*n)+4*l ≤ 7*(l+h)-4*n := by
  by_cases H : 0 ≤ 7*h-4*n
  · rw [Int.max_eq_right H]
    omega
  · rw [Int.max_eq_left (show 7*h-4*n ≤ 0 by omega)]
    by_cases H1 : 2*n ≤ 5*l
    · omega
    · by_cases H2 : 4*l ≤ 7*(l+h)-4*n
      · omega
      · have H3 : 0 < 7*n-10*l := by omega
        have H4 : 0 < 7*(7*n-10*h)-(9*n+30*l) := by omega
        have H5 := Int.mul_pos H3 H4
        have H6 := Int.mul_nonneg hl.1 (show 0 ≤ 2*n-5*l by omega)
        grind

/-- Adjacent-pair non-diagonal relaxation, after scaling the guess budget by two. -/
theorem high_min (n l h u : Int)
    (hn : 0 < n) (hl : 0 ≤ l ∧ l ≤ h) (hh : h ≤ n)
    (hu : 0 ≤ u) (hc : 2*(n-l)*(n-h) ≤ u*(2*n-l-h)) :
    n-u ≤ h := by
  by_cases H : n-u ≤ h
  · exact H
  · have H1 : 0 < n-h-u := by omega
    have H2 : 0 < n-l := by omega
    have H3 : 0 ≤ n-l-u := by omega
    have P := Int.mul_pos H1 H2
    have Q := Int.mul_nonneg H3 (show 0 ≤ n-h by omega)
    grind

/-- The local two-penalty cost for an edge is at least (3n-4u)l,
where u is twice the relaxed guess budget. Everything is doubled here. -/
theorem pair_cost (n l h u : Int)
    (hn : 0 < n) (hl : 0 ≤ l ∧ l ≤ h) (hh : h ≤ n)
    (hu : 0 ≤ u ∧ n ≤ 2*u ∧ 3*u ≤ 2*n)
    (hc : 2*(n-l)*(n-h) ≤ u*(2*n-l-h)) :
    (6*n-8*u)*l ≤ 2*l*h+l*max 0 (2*h-u)+h*max 0 (2*l-u) := by
  have Hh := high_min n l h u hn hl hh hu.1 hc
  rw [Int.max_eq_right (show 0 ≤ 2*h-u by omega)]
  by_cases H : 2*l ≤ u
  · rw [Int.max_eq_left (show 2*l-u ≤ 0 by omega)]
    have Hb : 6*n-7*u ≤ 4*h := by
      by_cases Hb : 6*n-7*u ≤ 4*h
      · exact Hb
      · have Hp : 0 < 2*(n-u) := by omega
        have Hq : 0 < 2*(2*n-u-2*h)-(5*u-2*n) := by omega
        have P := Int.mul_pos Hp Hq
        have Q := Int.mul_nonneg (show 0 ≤ u-2*l by omega) (show 0 ≤ 2*n-u-2*h by omega)
        have R := Int.mul_nonneg (show 0 ≤ 2*n-3*u by omega) (show 0 ≤ 2*u-n by omega)
        grind
    have P := Int.mul_nonneg hl.1 (show 0 ≤ 4*h-6*n+7*u by omega)
    grind
  · rw [Int.max_eq_right (show 0 ≤ 2*l-u by omega)]
    by_cases H1 : n-u ≤ l
    · have P := Int.mul_nonneg (show 0 ≤ 6*l-u by omega) (show 0 ≤ h-l by omega)
      have Q := Int.mul_nonneg hl.1 (show 0 ≤ l-n+u by omega)
      grind
    · have H2 : 0 < 2*n-u-2*l := by omega
      have H3 : 0 ≤ 6*l-u := by omega
      have H4 : 0 ≤ u*u-(2*n-u-2*l)*(2*n-u-2*h) := by grind
      have P := Int.mul_nonneg H3 H4
      have Q := Int.mul_nonneg (show 0 ≤ 4*l-n by omega) (show 0 ≤ n-u-l by omega)
      have R := Int.mul_nonneg hu.1 Q
      have H5 : 0 ≤ (2*n-u-2*l)*((6*l-u)*h-(6*n-7*u)*l) := by grind
      by_cases H6 : 0 ≤ (6*l-u)*h-(6*n-7*u)*l
      · grind
      · have H7 : (6*l-u)*h-(6*n-7*u)*l < 0 := by omega
        have H8 := Int.mul_neg_of_pos_of_neg H2 H7
        omega

#print axioms matrix_plane
#print axioms pair_surplus
#print axioms high_min
#print axioms pair_cost
end C4Overlap61
