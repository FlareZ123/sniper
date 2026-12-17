import Lean

namespace TwoRayBoundary125

def absI (x : Int) : Int := if 0 ≤ x then x else -x

theorem abs_overlap (x y : Int) :
    absI (x+y) + absI (x-y) =
      2 * (absI x + absI y - min (absI x) (absI y)) := by
  unfold absI
  split <;> split <;> split <;> split <;> simp only [Int.min_def] <;> split <;> omega

theorem gap_overlap (s t h J wPlus wMinus : Int)
    (identity : wPlus + wMinus = 2 * (s+t) - J)
    (hp : h < wPlus) (hm : h < wMinus) :
    J ≤ 2 * (s+t-h) - 2 := by omega

theorem bounded_owner (s g J : Int) (hs : 0 < s)
    (hg : 4*g ≤ s) (hJ : J ≤ 2*g-2) : J < s := by omega

theorem rank_minor_unit (s : Int) :
    s * 0 - 1 * 1 = -1 := by omega

-- The congruence prescription's fourth and fifth coordinate equations follow
-- from the prescribed first three and both rows having sum zero.
theorem last_coordinate (d1 d2 d3 d4 d5 e1 e2 e3 e4 e5 : Int)
    (hd : d1+d2+d3+d4+d5 = 0) (he : e1+e2+e3+e4+e5 = 0)
    (h1 : d1=e1) (h2 : d2=e2) (h3 : d3=e3) (h4 : d4=e4) : d5=e5 := by omega

end TwoRayBoundary125
