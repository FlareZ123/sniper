import Lean
import Std
namespace VirtualRun17

theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · have q := Int.mul_nonneg (a := -x) (b := -x) (by omega) (by omega)
    grind

theorem run_width (l j : Int) (hl : 0 <= l) (hj : j = l/7) :
    12*l*l <= 49*(2*j*(l-j)+2*l) := by
  let r := l-7*j
  have hr : 0 <= r := by omega
  have hr' : r <= 6 := by omega
  have h : 0 <= j := by omega
  have p := Int.mul_nonneg (a := j) (b := 686-70*r) h (by omega)
  have q := Int.mul_nonneg (a := r) (b := 98-12*r) hr (by omega)
  grind

-- Base quadratic for h > 105(l1+l2), at s >= 980.
theorem base_pair (s p : Int) (hs : 980 <= s) (hp : 0 <= p) (hp' : p <= s) :
    0 <= 24*(s-p)*(s-p)+12*p*p-196*s-10290*p := by
  have sq := sq_nonneg (70560*p-57330*s)
  have ss := Int.mul_nonneg (a := s) (b := s) (by omega) (by omega)
  have pos : 0 <= 35280*p*p-57330*s*p+23324*s*s := by grind
  have rr := Int.mul_nonneg (a := s-p) (b := s-p) (by omega) (by omega)
  have pp := Int.mul_nonneg (a := p) (b := p) hp hp
  have inc := Int.mul_nonneg (a := s-980) (b := 24*(s-p)*(s-p)+12*p*p) (by omega) (by grind)
  have prod : 0 <= s*(24*(s-p)*(s-p)+12*p*p-196*s-10290*p) := by grind
  apply Classical.byContradiction
  intro hn
  have neg := Int.mul_neg_of_pos_of_neg (a := s) (b := 24*(s-p)*(s-p)+12*p*p-196*s-10290*p) (by omega) (by omega)
  omega

-- Origin arc radius needs h>140r when multiplier at most 35.
theorem base_origin (s r : Int) (hs : 980 <= s) (hr : 0 <= r) (hr' : r <= s) :
    0 <= 24*r*r+12*(s-r)*(s-r)-196*s-13720*r := by
  have sq := sq_nonneg (70560*r-37240*s)
  have ss := Int.mul_nonneg (a := s) (b := s) (by omega) (by omega)
  have pos : 0 <= 35280*r*r-37240*s*r+11564*s*s := by grind
  have rr := Int.mul_nonneg (a := r) (b := r) hr hr
  have pp := Int.mul_nonneg (a := s-r) (b := s-r) (by omega) (by omega)
  have inc := Int.mul_nonneg (a := s-980) (b := 24*r*r+12*(s-r)*(s-r)) (by omega) (by grind)
  have prod : 0 <= s*(24*r*r+12*(s-r)*(s-r)-196*s-13720*r) := by grind
  apply Classical.byContradiction
  intro hn
  have neg := Int.mul_neg_of_pos_of_neg (a := s) (b := 24*r*r+12*(s-r)*(s-r)-196*s-13720*r) (by omega) (by omega)
  omega

theorem packing_pair (h p d : Int) (hp : 490 <= p) (hh : 10290*p+12*d*d < 98*h) :
    420*p*p+105*d*d < 4*p*h := by
  have dd := sq_nonneg d
  have a := Int.mul_pos (a := 4*p) (b := 98*h-10290*p-12*d*d) (by omega) (by omega)
  have b := Int.mul_nonneg (a := 48*p-10290) (b := d*d) (by omega) dd
  grind

theorem packing_small_pair (h p d : Int) (hp : 0 < p) (hd : -p <= d) (hd' : d <= p)
    (hh : 140*p < h) : 420*p*p+105*d*d < 4*p*h := by
  have pd := Int.mul_nonneg (a := p-d) (b := p+d) (by omega) (by omega)
  have z := Int.mul_pos (a := p) (b := h-140*p) hp (by omega)
  have pp := sq_nonneg p
  grind

-- 36 translated rectangles of sides (h-70l_i)/(4h) cannot be disjoint.
theorem packing_polynomial (h p d l1 l2 : Int) (hp : 0 < p)
    (hp' : p = l1+l2) (hd : d = l1-l2)
    (hh : 420*p*p+105*d*d < 4*p*h) (hh' : 105*p <= h) :
    16*h*h < 36*(h-70*l1)*(h-70*l2) := by
  have sq := sq_nonneg (h-105*p)
  have ident : 36*(h-70*l1)*(h-70*l2)-16*h*h =
      20*((h-105*p)*(h-105*p))+420*(4*p*h-420*p*p-105*d*d) := by
    subst p
    subst d
    grind
  omega

-- At most four pairs when at most one noninvariant run pair.
theorem one_pair_room (s q h : Int) (hs : 980 <= s) (hq : s*s <= 4*q)
    (hh : 12*q-98*s < 49*h) : 56*s < h := by
  have p := Int.mul_nonneg (a := s-980) (b := s) (by omega) (by omega)
  grind

-- At most five pairs overall; this also ensures sufficiently many distinct projected points.
theorem projection_room (s q h : Int) (hs : 980 <= s) (hq : s*s <= 5*q)
    (hh : 12*q-98*s < 49*h) : 46*s < h := by
  have p := Int.mul_nonneg (a := s-980) (b := s) (by omega) (by omega)
  grind

theorem small_lift_origin (N a : Int) (hN : 196 <= N) (_ha : 0 <= a) (ha' : a*a <= 4*N) : 7*a <= N := by
  apply Classical.byContradiction
  intro h
  have p := Int.mul_pos (a := 7*a-N) (b := 7*a+N) (by omega) (by omega)
  have q := Int.mul_nonneg (a := N-196) (b := N) (by omega) (by omega)
  grind

theorem small_lift_budget (N a d : Int) (hN : 0 <= N) (ha : 7*a <= N) (hd : 49*d <= 2*N) :
    4*(a+d) <= N := by omega

theorem small_lift_payment (N m D : Int) (hN : 196 <= N) (hm : N <= m)
    (_hD : 0 <= D) (hD' : 4*D <= N) :
    0 < 2*m*(N-D-1)+D*D-2*N*D+4*N-4 := by
  have p := Int.mul_nonneg (a := m-N) (b := N-D-1) (by omega) (by omega)
  have q := Int.mul_nonneg (a := N) (b := N-4*D) (by omega) (by omega)
  have r := sq_nonneg D
  have ss := sq_nonneg N
  grind

end VirtualRun17
#print axioms VirtualRun17.run_width
#print axioms VirtualRun17.base_pair
#print axioms VirtualRun17.base_origin
#print axioms VirtualRun17.packing_pair
#print axioms VirtualRun17.packing_small_pair
#print axioms VirtualRun17.packing_polynomial
#print axioms VirtualRun17.one_pair_room
#print axioms VirtualRun17.projection_room
#print axioms VirtualRun17.small_lift_origin
#print axioms VirtualRun17.small_lift_budget
#print axioms VirtualRun17.small_lift_payment
