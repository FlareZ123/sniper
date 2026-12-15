import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace HexagonSixShapes94

-- The two slant angular derivatives under central-odd shifts.
theorem angular_sum (d ax ay zx zy T1 T2 : Rat)
    (h1 : T1=-(zx-ax)+d*(zy-ay))
    (h2 : T2=ax+zx+d*(ay+zy)) : T1+T2=2*ax+2*d*zy := by grind

-- Cleared determinant of the odd cost block in the two midpoint shifts.
theorem determinant_identity (B d : Rat) :
    (-B)*(-B*d)-(B*d)*(-B)=2*B^2*d := by grind

theorem determinant_positive (B d : Rat) (hB : B<0) (hd : 0<d) :
    0<(-B)*(-B*d)-(B*d)*(-B) := by
  have hn : 0 < -B := by grind
  have hs := Rat.mul_pos hn hn
  have hp := Rat.mul_pos hs hd
  have h2 := Rat.mul_pos (by decide : (0:Rat)<2) hp
  have hid : (-B)*(-B*d)-(B*d)*(-B)=2*((-B)*(-B)*d) := by grind
  rw [hid]
  exact h2

theorem opposite_rotations (B J t1 t2 : Rat)
    (hB : B<0) (hJ : 0<J)
    (h1 : J+B*t1=0) (h2 : J-B*t2=0) :
    t1+t2=0 ∧ 0<t1 := by
  have hn : 0 < -B := by grind
  have heq : (-B)*(t1+t2)=0 := by grind
  have hprod : (-B)*t1=J := by grind
  have hlt : (-B)*0 < (-B)*t1 := by grind
  have hpos : 0<t1 := Rat.lt_of_mul_lt_mul_left hlt (by grind)
  have he : t1+t2=0 := by
    have hne : -B≠0 := by grind
    grind
  exact ⟨he,hpos⟩

theorem chord_projection_increases (d theta : Rat)
    (hd : 0<d) (htheta : 0<theta) : 0<2+2*d*theta := by
  have hm := Rat.mul_pos hd htheta
  have heq : 2+2*d*theta=2+2*(d*theta) := by grind
  rw [heq]
  grind

theorem chord_derivatives_equal (d t1 t2 : Rat) (h : t1+t2=0) :
    2+2*d*t1=2-2*d*t2 := by grind

#print axioms angular_sum
#print axioms determinant_identity
#print axioms determinant_positive
#print axioms opposite_rotations
#print axioms chord_projection_increases
#print axioms chord_derivatives_equal
end HexagonSixShapes94
