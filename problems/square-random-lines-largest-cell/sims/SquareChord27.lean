import Std

namespace SquareChord27

structure Half where
  m : Rat
  j : Rat
  I : Rat
  delta : Rat

def Good (h : Half) : Prop := 1 ≤ h.m ∧ 0 ≤ h.j ∧ h.j ≤ 1 ∧ 0 ≤ h.I ∧ 0 ≤ h.delta

def numerator (A B C D : Half) : Rat :=
  A.I+B.I+C.I+D.I + A.m*B.j+B.m*A.j+C.m*D.j+D.m*C.j +
  (A.m+B.m)*(C.m+D.m) - (A.j-B.j)*(C.j-D.j)

def reduced (A C : Half) : Rat :=
  A.I+C.I+A.j+C.j+(A.m+1)*(C.m+1)-A.j*C.j

/-- Removing the negative half-chart densities in favor of unit atoms
    reduces the full numerator by at least the first moment of B. -/
theorem remove_negative_halves (A B C D : Half)
    (hA : Good A) (hB : Good B) (hC : Good C) (hD : Good D) :
    reduced A C + B.j ≤ numerator A B C D := by
  rcases hA with ⟨hAm,hAj,hAj1,hAI,hAd⟩
  rcases hB with ⟨hBm,hBj,hBj1,hBI,hBd⟩
  rcases hC with ⟨hCm,hCj,hCj1,hCI,hCd⟩
  rcases hD with ⟨hDm,hDj,hDj1,hDI,hDd⟩
  have h1 := Rat.mul_le_mul_of_nonneg_right hAm hBj
  have h2 := Rat.mul_le_mul_of_nonneg_right hBm hAj
  have h3 := Rat.mul_le_mul_of_nonneg_right hCm hDj
  have h4 := Rat.mul_le_mul_of_nonneg_right hDm hCj
  have h5 := Rat.mul_le_mul_of_nonneg_right hBj1 hDj
  have h6 := Rat.mul_nonneg hAj hDj
  have h7 := Rat.mul_nonneg hBj hCj
  have hm1 : A.m+1 ≤ A.m+B.m := by grind
  have hm2 : C.m+1 ≤ C.m+D.m := by grind
  have hm3 : 0 ≤ C.m+1 := by grind
  have hm4 : 0 ≤ A.m+B.m := by grind
  have h8 := Rat.mul_le_mul_of_nonneg_right hm1 hm3
  have h9 := Rat.mul_le_mul_of_nonneg_left hm2 hm4
  have hp : (A.m+1)*(C.m+1) ≤ (A.m+B.m)*(C.m+D.m) := Rat.le_trans h8 h9
  unfold numerator reduced
  grind

/-- The extra moment j_C and the mass surplus of C give a strictly
    stronger bound than the original constant alone. -/
theorem reduced_gap (A C : Half) (hA : Good A) (hC : Good C)
    (hAI : 1/6-A.delta/2 ≤ A.I)
    (hCI : 1/6-C.delta/2 ≤ C.I)
    (hAj : 1/2-A.delta ≤ A.j) (hCj : 1/2 ≤ C.j)
    (hCmass : C.delta ≤ 2*(C.m-1)) :
    61/12-A.delta+(C.m-1) ≤ reduced A C := by
  rcases hA with ⟨hAm,hAj0,hAj1,hAI0,hAd⟩
  rcases hC with ⟨hCm,hCj0,hCj1,hCI0,hCd⟩
  have hnon : 0 ≤ 1-A.j := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hCj hnon
  have hmoment : 3/4-A.delta/2 ≤ A.j+C.j-A.j*C.j := by grind
  have hm1 : 2 ≤ A.m+1 := by grind
  have hm2 : 0 ≤ C.m+1 := by grind
  have hprod := Rat.mul_le_mul_of_nonneg_right hm1 hm2
  unfold reduced
  grind

/-- Exact rational algebra of the quantitative stability bound.
    Together with analytic half-chart integrals this is N-N* >=
    j_B-delta_A + (m_C-1), the localization mechanism. -/
theorem stability_bound (A B C D : Half)
    (hA : Good A) (hB : Good B) (hC : Good C) (hD : Good D)
    (hAI : 1/6-A.delta/2 ≤ A.I)
    (hCI : 1/6-C.delta/2 ≤ C.I)
    (hAj : 1/2-A.delta ≤ A.j) (hCj : 1/2 ≤ C.j)
    (hCmass : C.delta ≤ 2*(C.m-1)) :
    61/12+(B.j-A.delta)+(C.m-1) ≤ numerator A B C D := by
  have h1 := remove_negative_halves A B C D hA hB hC hD
  have h2 := reduced_gap A C hA hC hAI hCI hAj hCj hCmass
  grind

/-- In particular, if the original lower estimate j_B>=delta_A holds,
    the zonoid area is at least 61/432. -/
theorem minimum_area (A B C D : Half)
    (hA : Good A) (hB : Good B) (hC : Good C) (hD : Good D)
    (hAI : 1/6-A.delta/2 ≤ A.I)
    (hCI : 1/6-C.delta/2 ≤ C.I)
    (hAj : 1/2-A.delta ≤ A.j) (hCj : 1/2 ≤ C.j)
    (hCmass : C.delta ≤ 2*(C.m-1))
    (hBdelta : A.delta ≤ B.j) :
    61/432 ≤ numerator A B C D / 36 := by
  have h := stability_bound A B C D hA hB hC hD hAI hCI hAj hCj hCmass
  have hc := hC.1
  grind

/-- At the limiting corner-diagonal half-chart measures (two uniforms
    and two unit atoms at slope zero), the numerator is exactly 61/12. -/
def uniformHalf : Half := ⟨1,1/2,1/6,0⟩
def zeroAtom : Half := ⟨1,0,0,0⟩

theorem corner_constant :
    numerator uniformHalf zeroAtom uniformHalf zeroAtom / 36 = 61/432 := by
  simp [numerator, uniformHalf, zeroAtom] <;> grind

theorem center_constant :
    numerator uniformHalf uniformHalf uniformHalf uniformHalf / 36 = 5/27 := by
  simp [numerator, uniformHalf] <;> grind

/-- The explicit robust-separation constants: good slope interval,
    offset interval and probability density multiply to L/4096. -/
theorem separator_constant (L : Rat) : (3/16)*(L/128)*(1/6) = L/4096 := by grind

/-- Weighted adjacent/opposite pair expectations at n=1. -/
theorem one_line_expectation : (2/3:Rat)*(7/8)+(1/3)*(2/3) = 29/36 := by grind

/-- Affine displacement error from two endpoints of expected absolute
    displacement 1/(4m) is 1/(4m) per chord. -/
theorem grid_error_constant (v : Rat) : (v+v)/2 = v := by grind

end SquareChord27

#print axioms SquareChord27.remove_negative_halves
#print axioms SquareChord27.reduced_gap
#print axioms SquareChord27.stability_bound
#print axioms SquareChord27.minimum_area
#print axioms SquareChord27.corner_constant
#print axioms SquareChord27.center_constant
#print axioms SquareChord27.separator_constant
#print axioms SquareChord27.one_line_expectation
#print axioms SquareChord27.grid_error_constant
