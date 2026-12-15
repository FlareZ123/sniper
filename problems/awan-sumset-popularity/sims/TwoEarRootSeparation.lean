import Std.Tactic.Omega

namespace AwanTwoEar

def posPart (x : Int) : Int := if 0 < x then x else 0

def weight5 (a b c d e : Int) : Int :=
  posPart a + posPart b + posPart c + posPart d + posPart e

theorem posPart_add_bound (x d : Int) :
    posPart (x + d) - posPart x <= posPart d := by
  by_cases hx : 0 < x <;>
  by_cases hd : 0 < d <;>
  by_cases hxd : 0 < x + d <;>
  simp [posPart, hx, hd, hxd] <;> omega

/-- If both close pairs have their roots to the right of 1, then v+u
    is strictly shorter than v. This is incompatible with v being a
    shortest relation independent of u. -/
theorem same_side_right_shorter
    (ui uj uk um ul vi vj vk vm vl : Int)
    (hsum : ui + uj + uk + um + ul = 0)
    (hui : 0 < ui) (huj : uj < 0)
    (huk : 0 < uk) (hum : um < 0)
    (hvi : vi + ui < 0) (hvj : 0 < vj + uj)
    (hvk : vk + uk < 0) (hvm : 0 < vm + um) :
    weight5 (vi + ui) (vj + uj) (vk + uk) (vm + um) (vl + ul)
      < weight5 vi vj vk vm vl := by
  have hvi0 : vi < 0 := by omega
  have hvj0 : 0 < vj := by omega
  have hvk0 : vk < 0 := by omega
  have hvm0 : 0 < vm := by omega
  have hrow := posPart_add_bound vl ul
  have hbound : uj + um + posPart ul < 0 := by
    by_cases hul : 0 < ul
    · simp [posPart, hul]
      omega
    · have hul' : ul <= 0 := by omega
      simp [posPart, hul']
      omega
  unfold weight5
  simp [posPart, hvi0, hvi, hvj0, hvj, hvk0, hvk, hvm0, hvm]
  omega

/-- If both close pairs have their roots to the left of -1, then v-u
    is strictly shorter than v. This is incompatible with v being a
    shortest relation independent of u. -/
theorem same_side_left_shorter
    (ui uj uk um ul vi vj vk vm vl : Int)
    (hsum : ui + uj + uk + um + ul = 0)
    (hui : 0 < ui) (huj : uj < 0)
    (huk : 0 < uk) (hum : um < 0)
    (hvi : 0 < vi - ui) (hvj : vj - uj < 0)
    (hvk : 0 < vk - uk) (hvm : vm - um < 0) :
    weight5 (vi - ui) (vj - uj) (vk - uk) (vm - um) (vl - ul)
      < weight5 vi vj vk vm vl := by
  have hvi0 : 0 < vi := by omega
  have hvj0 : vj < 0 := by omega
  have hvk0 : 0 < vk := by omega
  have hvm0 : vm < 0 := by omega
  have hrow := posPart_add_bound vl (-ul)
  have hbound : -ui - uk + posPart (-ul) < 0 := by
    by_cases hul : ul < 0
    · have hul' : 0 < -ul := by omega
      simp [posPart, hul']
      omega
    · have hul' : 0 <= ul := by omega
      have hneg : -ul <= 0 := by omega
      simp [posPart, hneg]
      omega
  unfold weight5
  simp [posPart, hvi0, hvi, hvj0, hvj, hvk0, hvk, hvm0, hvm]
  omega

end AwanTwoEar
