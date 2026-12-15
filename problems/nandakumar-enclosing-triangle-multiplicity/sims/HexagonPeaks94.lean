import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace HexagonPeaks94

-- The two strict extouch-coordinate comparisons after clearing the
-- positive denominator y+z. They apply over the reals by the same
-- ordered-field reasoning; these are their exact Rat instances.
theorem left_numerator_lt (x y z : Rat) (hy : 0 < y)
    (hxz : x < z) : y*(x+y)<y*(y+z) := by
  have h : x+y<y+z := by grind
  exact Rat.mul_lt_mul_of_pos_left h hy

theorem right_numerator_lt (x y z : Rat) (hz : 0 < z)
    (hxy : x < y) : z*(x+z)<z*(y+z) := by
  have h : x+z<y+z := by grind
  exact Rat.mul_lt_mul_of_pos_left h hz

theorem left_reflection_interior (x y z lam L : Rat)
    (hy : 0<y) (hz : 0<z) (hxz : x<z)
    (hlam : (y+z)*lam = y*(x+y)) (hL : y<=L) : lam<L := by
  have h := left_numerator_lt x y z hy hxz
  have hc : (y+z)*lam < (y+z)*y := by grind
  have hlt : lam < y := Rat.lt_of_mul_lt_mul_left hc (by grind)
  grind

theorem right_reflection_interior (x y z mu M : Rat)
    (hy : 0<y) (hz : 0<z) (hxy : x<y)
    (hmu : (y+z)*mu = z*(x+z)) (hM : z<=M) : mu<M := by
  have h := right_numerator_lt x y z hz hxy
  have hc : (y+z)*mu < (y+z)*z := by grind
  have hlt : mu < z := Rat.lt_of_mul_lt_mul_left hc (by grind)
  grind

-- Angle lengths in units of pi: a free normal lies farther than
-- 1/4 from every matched normal in two overlapping short arcs,
-- whereas its incident edge labels have distance <1/12.
theorem angular_separation (a b d : Rat)
    (ha : a<3/8) (hb : b<3/8) (hd : 1-a-b<=d) : 1/12<d := by grind

theorem hexagon_equality (M E b : Nat)
    (hM : M=8) (hE : E<=6) (hb : b<=2) (h : M<=E+b) :
    E=6 ∧ b=2 := by omega

theorem symmetric_edge_count (N left right : Nat)
    (hl : 2<=left) (hr : 2<=right) (h : 4+left+right<=N) : 8<=N := by omega

#print axioms left_numerator_lt
#print axioms right_numerator_lt
#print axioms left_reflection_interior
#print axioms right_reflection_interior
#print axioms angular_separation
#print axioms hexagon_equality
#print axioms symmetric_edge_count
end HexagonPeaks94
