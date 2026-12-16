import Lean

/-- The quadratic margin behind the 27/100 extraction cutoff. -/
theorem extraction_margin_polynomial (m : Int) (hm : 1600 <= m) :
    10000 * (m + 1)^2 + 40000 <
      14 * (27*m - 100) * (27*m - 200) + 840000 := by
  have hm0 : 0 <= m := by omega
  have hlin : 0 <= 206*m - 133400 := by omega
  have hprod : 0 <= m * (206*m - 133400) := Int.mul_nonneg hm0 hlin
  have hid : 14 * (27*m - 100) * (27*m - 200) + 840000 -
      (10000 * (m+1)^2 + 40000) =
      m * (206*m - 133400) + 1070000 := by grind
  omega

/-- Any integer l at least 27m/100 - 1 already gives enough distinct subset sums. -/
theorem extraction_large_cutoff (m l : Int) (hm : 1600 <= m)
    (hl : 27*m - 100 <= 100*l) :
    (m + 1)^2 / 4 + 1 < 7 * (l*(l-1)/2 + 3) := by
  have hm0 : 0 <= m := by omega
  have hl0 : 0 <= l := by omega
  have hsecond : 0 <= 27*m - 200 := by omega
  have hprev : 27*m - 200 <= 100*(l-1) := by omega
  have hstep1 := Int.mul_le_mul_of_nonneg_right hl hsecond
  have hstep2 := Int.mul_le_mul_of_nonneg_left hprev (show 0 <= 100*l by omega)
  have hprod : (27*m-100)*(27*m-200) <= 10000*l*(l-1) := by
    calc
      (27*m-100)*(27*m-200) <= (100*l)*(27*m-200) := hstep1
      _ <= (100*l)*(100*(l-1)) := hstep2
      _ = 10000*l*(l-1) := by grind
  have hmod : l % 2 = 0 ∨ l % 2 = 1 := by omega
  have hprodmod : l*(l-1) % 2 = 0 := by
    rcases hmod with h0 | h1
    · have hp : (l-1) % 2 = 1 := by omega
      rw [Int.mul_emod, h0, hp]
      omega
    · have hp : (l-1) % 2 = 0 := by omega
      rw [Int.mul_emod, h1, hp]
      omega
  have hdivis : 2 ∣ l*(l-1) := (Int.dvd_iff_emod_eq_zero).2 hprodmod
  have hdiv : 2 * (l*(l-1)/2) = l*(l-1) := by
    have h := Int.ediv_mul_cancel hdivis
    omega
  have hhalf : 280000*(l*(l-1)/2) = 140000*l*(l-1) := by
    calc
      280000*(l*(l-1)/2) = 140000*(2*(l*(l-1)/2)) := by grind
      _ = 140000*(l*(l-1)) := by rw [hdiv]
      _ = 140000*l*(l-1) := by grind
  have hbound : 14*(27*m-100)*(27*m-200)+840000 <=
      40000 * (7*(l*(l-1)/2+3)) := by
    calc
      14*(27*m-100)*(27*m-200)+840000 <= 140000*l*(l-1)+840000 := by grind
      _ = 40000 * (7*(l*(l-1)/2+3)) := by rw [← hhalf]; grind
  have hfloor : 40000 * ((m+1)^2/4+1) <= 10000*(m+1)^2+40000 := by
    have h := Int.ediv_mul_le ((m+1)^2) (by decide : (4 : Int) ≠ 0)
    omega
  have hscaled : 40000 * ((m+1)^2/4+1) <
      40000 * (7*(l*(l-1)/2+3)) := by
    calc
      40000 * ((m+1)^2/4+1) <= 10000*(m+1)^2+40000 := hfloor
      _ < 14*(27*m-100)*(27*m-200)+840000 := extraction_margin_polynomial m hm
      _ <= 40000 * (7*(l*(l-1)/2+3)) := hbound
  omega

/-- The floor choice l=floor(27m/100) is nonnegative, at most m/2,
    and satisfies the lower bound used above. -/
theorem extraction_floor_bounds (m : Int) (hm : 1600 <= m) :
    0 <= 27*m/100 ∧ 27*m/100 <= m/2 ∧
      27*m - 100 <= 100*(27*m/100) := by
  omega

/-- Exact cutoff inequality for the floor choice used in the rank-three proof. -/
theorem extraction_floor_cutoff (m : Int) (hm : 1600 <= m) :
    (m+1)^2/4+1 < 7*((27*m/100)*((27*m/100)-1)/2+3) := by
  exact extraction_large_cutoff m (27*m/100) hm (by omega)

#print axioms extraction_margin_polynomial
#print axioms extraction_large_cutoff
#print axioms extraction_floor_bounds
#print axioms extraction_floor_cutoff
