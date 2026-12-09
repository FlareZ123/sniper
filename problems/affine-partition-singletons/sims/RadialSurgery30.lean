import Std

/- Scalar core of the radial two-choice spread obstruction.  The finite-field
   geometry and cyclic-group arguments are in the accompanying manuscript. -/
namespace RadialSurgery30

theorem union_grid_exceeds (q h : Int) (hq : q >= 9)
    (hh : h >= 3) (hu : h <= q-1) :
    2*q*(h-1) - (h-1)*(h-1) > q*h := by
  have ha : 0 <= h-3 := by omega
  have hb : 0 <= q-h-1 := by omega
  have hm := Int.mul_nonneg ha hb
  grind

theorem ambiguous_sign (q h m : Int) (hq : q >= 1)
    (hh : 0 < h) (hu : h < q) (hodd : q % 2 = 1)
    (hm : q*m = 2*h) : False := by
  have h1 : m >= 1 := by
    by_cases hn : m >= 1
    · exact hn
    · exfalso
      have hm0 : m <= 0 := by omega
      have hp := Int.mul_nonpos_of_nonneg_of_nonpos (show q >= 0 by omega) hm0
      omega
  have h2 : m <= 1 := by
    by_cases hn : m <= 1
    · exact hn
    · exfalso
      have hm2 : 2 <= m := by omega
      have hp := Int.mul_le_mul_of_nonneg_left hm2 (show q >= 0 by omega)
      grind
  have : m = 1 := by omega
  rw [this, Int.mul_one] at hm
  omega

theorem two_bad_lines_enough (q L n d : Int) (hq : q=2*L-1)
    (hn : n >= L-1) (hd : d >= 2*n) : d >= q-2 := by omega

theorem perpendicular_range (q L h : Int) (hq : q = 2*L-1)
    (hl : L>=5) (hh : h>=L) (hu : h-1<=L) :
    q-h>=2 ∧ L-1<=h-1 := by omega

theorem at_least_three_damaged (L d : Int) (hL : L >= 5)
    (hd : 2*d >= L) : d>=3 := by omega

theorem odd_intersection (L k : Int) (hL : L % 2 = 1)
    (hk : k % 2 = 1) (hl : k >= L-1) (hu : k <= L) : k=L := by omega

end RadialSurgery30

#print axioms RadialSurgery30.union_grid_exceeds
#print axioms RadialSurgery30.ambiguous_sign
#print axioms RadialSurgery30.two_bad_lines_enough
#print axioms RadialSurgery30.perpendicular_range
#print axioms RadialSurgery30.at_least_three_damaged
#print axioms RadialSurgery30.odd_intersection
