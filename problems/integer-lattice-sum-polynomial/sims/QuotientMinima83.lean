import Std
namespace QuotientMinima83

/-- The two rank-three weight spectra differ by a signed cube. -/
theorem triple_spectrum_difference (x : Rat) :
    (1+6*x^2)-(3*x+3*x^2+x^3)=(1-x)^3 := by
  grind

/-- The even-residue adjacent-spectrum obstruction. -/
theorem adjacent_even_residue (N s : Int) (hs : 0 < s)
    (h : N*s=s*(s+2)) : s=N-2 := by
  have heq : N*s=(s+2)*s := by simpa [Int.mul_comm s (s+2)] using h
  have hN := Int.eq_of_mul_eq_mul_right (show s ≠ 0 by omega) heq
  omega

/-- Squared integer coefficients dominate their sum. -/
theorem square_ge_self (z : Int) : z*z ≥ z := by
  by_cases h : z ≤ 0
  · have hh := Int.mul_nonneg (show 0 ≤ -z by omega) (show 0 ≤ -z by omega)
    grind
  · have hh := Int.mul_nonneg (show 0 ≤ z by omega) (show 0 ≤ z-1 by omega)
    grind

/-- The impossible rank-three adjacent spectrum. -/
theorem adjacent_three_impossible (z : List Int) :
    z.sum=3 → (z.map (fun k => k*k)).sum ≠ 2 := by
  have h : z.sum ≤ (z.map (fun k => k*k)).sum := by
    induction z with
    | nil => simp
    | cons a t ih =>
      simp only [List.sum_cons, List.map_cons]
      have ha := square_ge_self a
      omega
  omega

/-- Recursion for the equalizer follows by subtracting adjacent equations. -/
theorem recurrence_step (b z prev newer : Rat) (hb : b ≠ 0)
    (hprev : prev=1) (hz : z=(prev-newer)/b) : newer+b*z=1 := by
  grind

#print axioms triple_spectrum_difference
#print axioms adjacent_even_residue
#print axioms square_ge_self
#print axioms adjacent_three_impossible
#print axioms recurrence_step
end QuotientMinima83
