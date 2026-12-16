import Std

namespace CuspidalCubic15

-- The degree-zero divisor coordinates of p(1)-infinity and
-- p(2)-2*p(1)+infinity are (1,1) and (0,6).
def point (u : Int) : Int × Int := (u, u^3)
def twist (m n : Int) : Int × Int :=
  (m * (point 1).1 + n * ((point 2).1 - 2 * (point 1).1),
   m * (point 1).2 + n * ((point 2).2 - 2 * (point 1).2))

theorem twist_coords (m n : Int) : twist m n = (m, m + 6*n) := by
  simp [twist, point]
  omega

theorem cubic_locus (m n : Int) :
    (∃ u : Int, twist m n = point u) ↔ 6*n = m^3-m := by
  rw [twist_coords]
  constructor
  · rintro ⟨u,h⟩
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    simp [point] at h1 h2
    subst u
    omega
  · intro h
    refine ⟨m, ?_⟩
    simp [point]
    omega

theorem cubic_difference (a d : Int) :
    (a+d)^3-(a+d)-(a^3-a) = d*(3*a*a+3*a*d+d*d-1) := by
  grind

theorem cubic_gap (a d : Int) (ha : 1 ≤ a) (hd : 1 ≤ d) :
    3*a*a ≤ (a+d)^3-(a+d)-(a^3-a) := by
  rw [cubic_difference]
  have ha0 : 0 ≤ a := by omega
  have hd0 : 0 ≤ d := by omega
  have ha2 : 0 ≤ 3*a*a := Int.mul_nonneg (by omega) ha0
  have h1 : 0 ≤ 3*a*d := Int.mul_nonneg (by omega) hd0
  have h2 : 1 ≤ d*d := by
    have := Int.mul_le_mul_of_nonneg_left hd hd0
    simp at this
    omega
  have hb : 3*a*a ≤ 3*a*a+3*a*d+d*d-1 := by omega
  have hc : 0 ≤ 3*a*a+3*a*d+d*d-1 := by omega
  have h := Int.mul_le_mul_of_nonneg_right hd hc
  simp at h
  omega

#print axioms twist_coords
#print axioms cubic_locus
#print axioms cubic_difference
#print axioms cubic_gap
end CuspidalCubic15
