import Lean

namespace FractionalOrbitReview101

private theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

/-- Cross-multiplied q=1,m=2 reduced ratio: the sharp 2-sqrt(2) bound. -/
theorem q1m2_reduced_bound (p s r z : Rat)
    (hps : p <= s) (hs0 : 0 <= s) (hs1 : s < 1)
    (hr : 2*(1+s)*r = 1+s+p*(1-s))
    (hz : 2*(1+s)*z = 1+s+s*(1-s)) :
    0 < 2-r ∧ 2 <= (2-r)^2 := by
  have hD : 0 < 2*(1+s) := by grind
  have hprod := Rat.mul_nonneg (show 0 <= s-p by grind) (show 0 <= 1-s by grind)
  have hnum : 2*(1+s)*r <= 2*(1+s)*z := by rw [hr,hz]; grind
  have hrz : r <= z := by
    by_cases hn : r <= z
    · exact hn
    · have hlt : z < r := by grind
      have hm := Rat.mul_lt_mul_of_pos_left hlt hD
      grind
  have hprodlt : s*(1-s) < 1+s := by
    have hs2 := sqNonneg s
    grind
  have hzlt : z < 1 := by
    by_cases hn : z < 1
    · exact hn
    · have hle : 1 <= z := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hle (by grind : 0 <= 2*(1+s))
      rw [hz] at hm
      grind
  have hform : 2*(1+s)*(2-z) = s^2+2*s+3 := by
    calc
      2*(1+s)*(2-z) = 4*(1+s)-2*(1+s)*z := by grind
      _ = s^2+2*s+3 := by rw [hz]; grind
  have hiden : (2*(1+s))^2*((2-z)^2-2) = ((1+s)^2-2)^2 := by
    calc
      (2*(1+s))^2*((2-z)^2-2) = (2*(1+s)*(2-z))^2-2*(2*(1+s))^2 := by grind
      _ = (s^2+2*s+3)^2-8*(1+s)^2 := by rw [hform]; grind
      _ = ((1+s)^2-2)^2 := by grind
  have hsq := sqNonneg ((1+s)^2-2)
  have hD2 : 0 < (2*(1+s))^2 := by have hp := Rat.mul_pos hD hD; grind
  have hzpos : 0 < 2-z := by grind
  have hmax : 2 <= (2-z)^2 := by
    by_cases hn : 2 <= (2-z)^2
    · exact hn
    · have hlt : (2-z)^2-2 < 0 := by grind
      have hm := Rat.mul_lt_mul_of_pos_left hlt hD2
      rw [hiden] at hm
      grind
  have hmono : (2-z)^2 <= (2-r)^2 := by
    have h1 := Rat.mul_nonneg (show 0 <= z-r by grind) (show 0 <= 4-r-z by grind)
    grind
  exact ⟨by grind, by grind⟩

/-- Cross-multiplied aligned q=2,m=2 scalar: the sharp (3-sqrt(3))/2 bound. -/
theorem q2m2_aligned_reduced_bound (x r : Rat)
    (hx0 : 0 <= x) (_hx1 : x <= 1)
    (hr : 2*(1+x)*r = 1+2*x-x^2/2) :
    0 < 3-2*r ∧ 3 <= (3-2*r)^2 := by
  have hD : 0 < 2*(1+x) := by grind
  have hform : 2*(1+x)*(3-2*r) = x^2+2*x+4 := by
    calc
      2*(1+x)*(3-2*r) = 6*(1+x)-2*(2*(1+x)*r) := by grind
      _ = x^2+2*x+4 := by rw [hr]; grind
  have hiden : (2*(1+x))^2*((3-2*r)^2-3) = (x^2+2*x-2)^2 := by
    calc
      (2*(1+x))^2*((3-2*r)^2-3) = (2*(1+x)*(3-2*r))^2-3*(2*(1+x))^2 := by grind
      _ = (x^2+2*x+4)^2-12*(1+x)^2 := by rw [hform]; grind
      _ = (x^2+2*x-2)^2 := by grind
  have hD2 : 0 < (2*(1+x))^2 := by have hp := Rat.mul_pos hD hD; grind
  have hsq := sqNonneg (x^2+2*x-2)
  have hpos : 0 < 3-2*r := by
    by_cases hn : 0 < 3-2*r
    · exact hn
    · have hle : 3-2*r <= 0 := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hle (by grind : 0 <= 2*(1+x))
      rw [hform] at hm
      grind
  have hbound : 3 <= (3-2*r)^2 := by
    by_cases hn : 3 <= (3-2*r)^2
    · exact hn
    · have hlt : (3-2*r)^2-3 < 0 := by grind
      have hm := Rat.mul_lt_mul_of_pos_left hlt hD2
      rw [hiden] at hm
      grind
  exact ⟨hpos,hbound⟩

end FractionalOrbitReview101
