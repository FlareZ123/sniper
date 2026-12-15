import Lean

theorem sector_identity (w : Rat) : (w*w-w+1)^2 - 3*(w*w-1) = (w-2)*(w^3-2) := by
  grind

theorem sector_barrier (w : Rat) (hw : 2 < w) : 3*(w*w-1) < (w*w-w+1)^2 := by
  have hw0 : 0 < w := by grind
  have h2 : 2*w < w*w := Rat.mul_lt_mul_of_pos_right hw hw0
  have h3 : 2*(w*w) < w^3 := by
    have hpos : 0 < w*w := Rat.mul_pos hw0 hw0
    have h := Rat.mul_lt_mul_of_pos_right hw hpos
    grind
  have hp : 0 < w^3-2 := by grind
  have hq : 0 < w-2 := by grind
  have hr := Rat.mul_pos hq hp
  have he := sector_identity w
  grind

#print axioms sector_identity
#print axioms sector_barrier
