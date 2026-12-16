import Std
set_option maxHeartbeats 1000000
namespace ReflectBlocker104
theorem slopes (a b c d u v : Int)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hu : 0 <= u) (hv : 0 <= v)
    (hl : 0 < u*a-v*b) (hr : u*c-v*d < 0) : b*c < d*a := by
  have hvp : 0 < v := by
    by_cases h : 0 < v
    · exact h
    · have he : v = 0 := by omega
      subst v
      have hn := Int.mul_nonneg hu (Int.le_of_lt hc)
      simp at hr
      omega
  have h1 := Int.mul_lt_mul_of_pos_right (show v*b < u*a by omega) hc
  have h2 := Int.mul_lt_mul_of_pos_right (show u*c < v*d by omega) ha
  have h3 : v*(b*c) < v*(d*a) := by grind
  exact (Int.mul_lt_mul_left hvp).mp h3
theorem later_drop (a b c d u v : Int)
    (ha : 0 < a) (hc : 0 < c) (hu : 0 <= u) (hv : 0 <= v)
    (hs : b*c < d*a) (hl : u*a < v*b) : u*c < v*d := by
  have h1 := Int.mul_lt_mul_of_pos_right hl hc
  have h2 := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hs) hv
  have h3 : (u*c)*a < (v*d)*a := by grind
  exact (Int.mul_lt_mul_right ha).mp h3
theorem earlier_gain (a b c d u v : Int)
    (ha : 0 < a) (hc : 0 < c) (hu : 0 <= u) (hv : 0 <= v)
    (hs : b*c < d*a) (hr : v*d < u*c) : v*b < u*a := by
  have h1 := Int.mul_lt_mul_of_pos_right hr ha
  have h2 := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hs) hv
  have h3 : (v*b)*c < (u*a)*c := by grind
  exact (Int.mul_lt_mul_right hc).mp h3
theorem adjusted_gap (d g b c q : Int)
    (hd : 0 < d) (hg : 0 < g) (hb : 0 <= b) (hc : 0 <= c)
    (hbd : b < d) (hcd : c < d) (he : g+b-c = d*q) : 0 <= q := by
  by_cases h : 0 <= q
  · exact h
  · have hq : q <= -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hd)
    grind
theorem reflected_cap (d a x beta q : Int)
    (hd : 0 < d) (hx : x <= a) (hb : 0 <= beta) (hbd : beta < d)
    (he : x+beta-a = d*q) : q <= 0 := by
  by_cases h : q <= 0
  · exact h
  · have hq : 1 <= q := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hd)
    grind
theorem cross_identity (x y X Y u v U V : Int) :
    (v*Y-u*X)*(U*x-V*y)-(v*y-u*x)*(U*X-V*Y) =
      (v*U-u*V)*(x*Y-y*X) := by grind
theorem alternating_impossible (x y X Y u v U V d1 d3 g1 g3 : Int)
    (hx : 0 < x) (hX : 0 < X) (hy : 0 < y) (hY : 0 < Y)
    (hu : 0 <= u) (hv : 0 <= v) (hU : 0 <= U) (hV : 0 <= V)
    (hs : y*X < Y*x)
    (h1 : d1 = v*y-u*x) (h3 : d3 = v*Y-u*X)
    (h2 : g1 = U*x-V*y) (h4 : g3 = U*X-V*Y)
    (hg : 0 < g1) (hd : 0 < d3) (ha : g1 < d1) (hb : d3 < g3) : False := by
  have hvp : 0 < v := by
    by_cases h : 0 < v
    · exact h
    · have he : v = 0 := by omega
      subst v
      have hnon := Int.mul_nonneg hu (Int.le_of_lt hx)
      simp at h1
      omega
  have hpos := Int.mul_pos hg hvp
  have hnon := Int.mul_nonneg (show 0 <= d1 by omega) hV
  have hid : (v*U-u*V)*x = d1*V+g1*v := by grind
  have hdetx : 0 < (v*U-u*V)*x := by omega
  have hdet : 0 < v*U-u*V := by
    by_cases h : 0 < v*U-u*V
    · exact h
    · have hle : v*U-u*V <= 0 := by omega
      have hm := Int.mul_nonpos_of_nonpos_of_nonneg hle (Int.le_of_lt hx)
      omega
  have hcross := Int.mul_pos hdet (show 0 < x*Y-y*X by grind)
  have he : d3*g1-d1*g3 = (v*U-u*V)*(x*Y-y*X) := by grind
  have hle1 := Int.mul_lt_mul_of_pos_right ha hd
  have hle2 := Int.mul_lt_mul_of_pos_left hb (show 0 < d1 by omega)
  grind
theorem middle_gain_impossible (x y u v U V d : Int)
    (hx : 0 < x) (hy : 0 < y) (hu : 0 <= u) (hv : 0 <= v)
    (hU : 0 <= U) (hV : 0 <= V) (hd : 0 < d)
    (hub : u <= d) (hvb : v <= d)
    (hord : u*V <= U*v)
    (h1 : d < u*x-v*y) (h2 : U*x-V*y = 1) : False := by
  by_cases hvp : 0 < V
  · have hi : V*(u*x-v*y) <= v*(U*x-V*y) := by
      have hm := Int.mul_le_mul_of_nonneg_right hord (Int.le_of_lt hx)
      grind
    have hm := Int.mul_lt_mul_of_pos_left h1 hvp
    have hV1 : 1 <= V := by omega
    have hlow := Int.mul_le_mul_of_nonneg_right hV1 (Int.le_of_lt hd)
    rw [h2, Int.mul_one] at hi
    rw [Int.one_mul] at hlow
    omega
  · have he : V = 0 := by omega
    subst V
    simp at h2
    have hU1 : 1 <= U := by
      by_cases h : 1 <= U
      · exact h
      · have hh : U = 0 := by omega
        simp [hh] at h2
    have hm := Int.mul_le_mul_of_nonneg_right hU1 (Int.le_of_lt hx)
    have hx1 : x = 1 := by grind
    subst x
    have hnon := Int.mul_nonneg hv (Int.le_of_lt hy)
    simp at h1
    omega
#print axioms slopes
#print axioms later_drop
#print axioms earlier_gain
#print axioms adjusted_gap
#print axioms reflected_cap
#print axioms cross_identity
#print axioms alternating_impossible
#print axioms middle_gain_impossible
end ReflectBlocker104
