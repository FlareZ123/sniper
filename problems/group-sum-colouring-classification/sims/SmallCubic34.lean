import Std

theorem cube_shift (x : Int) :
  3908 - 4224 * (x+4) - 912 * (x+4)^3 + 264 * (x+4)^4 - 48 * (x+4)^5 + 4 * (x+4)^6 + 4*(16+2304*(x+4)^2) =
  4*x^6+48*x^5+264*x^4+752*x^3+8256*x^2+56448*x+110980 := by
  grind

theorem cube_positive (x : Nat) : 0 < 4*x^6+48*x^5+264*x^4+752*x^3+8256*x^2+56448*x+110980 := by omega

theorem diamond_negative (h : Int) (hh : h >= 16) : -4*h^3+52*h^2-280*h+568 < 0 := by
  have hp : h - 13 >= 0 := by omega
  have hh0 : 0 <= h := by omega
  have hs : 0 <= h^2 := by simpa [Int.pow_succ] using Int.mul_nonneg hh0 hh0
  have q : 0 <= h^2*(h-13) := Int.mul_nonneg hs hp
  have e : -4*h^3+52*h^2-280*h+568 = -4*(h^2*(h-13))-280*h+568 := by grind
  omega

theorem prism_positive (h : Int) (hh : h >= 9) : 0 < 6*(h-3) := by omega

theorem p5_negative (h : Int) (hh : h >= 25) : -12*h^2+138*h-480 < 0 := by
  have hp : 12*h-138 >= 0 := by omega
  have q : 0 <= h*(12*h-138) := Int.mul_nonneg (by omega) hp
  have e : -12*h^2+138*h-480 = -(h*(12*h-138))-480 := by grind
  omega

theorem p8_positive (h : Int) (hh : h >= 7) : 0 < 4*h-24 := by omega

theorem bipartite_p3_negative (h : Int) (hh : h >= 9) : -12*h^2+96*h-420 < 0 := by
  have hp : 12*h-96 >= 0 := by omega
  have q : 0 <= h*(12*h-96) := Int.mul_nonneg (by omega) hp
  have e : -12*h^2+96*h-420 = -(h*(12*h-96))-420 := by grind
  omega

theorem bipartite_p4_positive (h : Int) (hh : h >= 16) : 0 < 60*h-300 := by omega

#print axioms cube_shift
#print axioms cube_positive
#print axioms diamond_negative
#print axioms prism_positive
#print axioms p5_negative
#print axioms p8_positive
#print axioms bipartite_p3_negative
#print axioms bipartite_p4_positive
