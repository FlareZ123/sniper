import Std
namespace Serraj79

theorem square_order (u v : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u*u ≤ v*v) : u ≤ v := by
  by_cases hn : u ≤ v
  · exact hn
  · have hlt : v < u := by grind
    have h1 := Rat.mul_lt_mul_of_pos_right hlt (show 0 < u by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left (show v ≤ u by grind) hv
    grind

theorem root_ratio (D a x r R : Rat)
    (hD : 0 ≤ D) (ha : 0 ≤ a) (hax : a ≤ x) (_hxD : x ≤ D)
    (hr : 0 ≤ r) (hR : 0 ≤ R)
    (hr2 : r*r ≤ x*(D-x)) (hR2 : a*(D-a) ≤ R*R) : a*r ≤ x*R := by
  have hx : 0 ≤ x := Rat.le_trans ha hax
  have ha2 : 0 ≤ a*a := Rat.mul_nonneg ha ha
  have hx2 : 0 ≤ x*x := Rat.mul_nonneg hx hx
  have h1 := Rat.mul_le_mul_of_nonneg_left hr2 ha2
  have h2 := Rat.mul_le_mul_of_nonneg_left hR2 hx2
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg ha hx) (Rat.mul_nonneg hD (show 0 ≤ x-a by grind))
  apply square_order _ _ (Rat.mul_nonneg ha hr) (Rat.mul_nonneg hx hR)
  grind

theorem var_left (D x y : Rat) (hxy : x ≤ y) (hy : 2*y ≤ D) : x*(D-x) ≤ y*(D-y) := by
  have h := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ D-x-y by grind)
  grind

theorem var_right (D x y : Rat) (hxy : x ≤ y) (hx : D ≤ 2*x) : y*(D-y) ≤ x*(D-x) := by
  have h := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ x+y-D by grind)
  grind

theorem row_scaled (D a b x y r s R S : Rat)
    (hD : 0 ≤ D) (ha : 0 ≤ a) (hax : a ≤ x) (hxD : x ≤ D)
    (hb : b ≤ y) (hr : 0 ≤ r) (hs : 0 ≤ s) (hR : 0 ≤ R)
    (hS : 0 ≤ S) (hr2 : r*r ≤ x*(D-x)) (hR2 : a*(D-a) ≤ R*R)
    (hs2 : s*s ≤ S*S) :
    x*(4*a*b-R*S) ≤ a*(4*x*y-r*s) := by
  have hx : 0 ≤ x := Rat.le_trans ha hax
  have hratio := root_ratio D a x r R hD ha hax hxD hr hR hr2 hR2
  have hss := square_order s S hs hS hs2
  have h1 := Rat.mul_le_mul_of_nonneg_right hratio hs
  have h2 := Rat.mul_le_mul_of_nonneg_left hss (Rat.mul_nonneg hx hR)
  have h3 := Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg (Rat.mul_nonneg (show (0:Rat) ≤ 4 by decide) ha) hx)
  grind

theorem simple_cut_factor (n s : Int) (_hn : 0 ≤ n) (h1 : n ≤ 3*s) (h2 : 2*s ≤ n) :
    7*s*n ≤ 30*s*(n-s)-4*n*n := by
  have ha : 0 ≤ n-2*s := by omega
  have hb : 0 ≤ 15*s-4*n := by omega
  have hc := Int.mul_nonneg ha hb
  grind

#print axioms square_order
#print axioms root_ratio
#print axioms var_left
#print axioms var_right
#print axioms row_scaled
#print axioms simple_cut_factor
end Serraj79
