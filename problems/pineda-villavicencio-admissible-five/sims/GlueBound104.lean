import Std

set_option maxHeartbeats 3000000

namespace GlueBound104

/-- The first exact threshold, obtained by clearing the positive denominator
    -c*z at a vertex below the seam. -/
theorem lower_cross (a b z c t : Rat) (hz : z < 0) (hc : 0 < c)
    (ht : (a + b*z-c)/((-c)*z) < t) : a+(b+t*c)*z < c := by
  have hn : 0 < -z := by grind
  have hp : 0 < c*(-z) := Rat.mul_pos hc hn
  have hp' : 0 < (-c)*z := by grind
  have h := (Rat.div_lt_iff hp').mp ht
  grind

/-- The second exact threshold at a vertex above the seam. -/
theorem upper_cross (a b z c t : Rat) (hz : 0 < z) (hc : 0 < c) (ht0 : 0 < t)
    (ht : (a+b*z-c)/(c*z) < t) : (a+b*z)/(1+t*z) < c := by
  have hp := Rat.mul_pos hc hz
  have h := (Rat.div_lt_iff hp).mp ht
  have hp' := Rat.mul_pos ht0 hz
  have hd : 0 < 1+t*z := by grind
  apply (Rat.div_lt_iff hd).mpr
  grind

/-- Explicit ceiling-plus-one integer is strictly above every rational threshold. -/
theorem integer_bound (r : Rat) : r < ((r.ceil+1 : Int) : Rat) := by
  have h := Rat.le_ceil (x:=r)
  grind

/-- An affine cube chart of the R_3 coordinate facet of R_4. -/
def chart (u v w : Rat) : Rat × Rat × Rat × Rat :=
  let x := (u+v+w-3)/2
  (x,u-x,v-x,w-x)

def feasible (x : Rat × Rat × Rat × Rat) : Prop :=
  let (a,b,c,d) := x
  a+b+c+d=3 ∧ 0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤d ∧
  a+b≤2 ∧ a+c≤2 ∧ a+d≤2 ∧ b+c≤2 ∧ b+d≤2 ∧ c+d≤2

theorem chart_cube (u v w : Rat) (hu : 1≤u ∧ u≤2)
    (hv : 1≤v ∧ v≤2) (hw : 1≤w ∧ w≤2) : feasible (chart u v w) := by
  unfold feasible chart
  dsimp
  grind

theorem chart_inverse (a b c d : Rat) (h : feasible (a,b,c,d)) :
    chart (a+b) (a+c) (a+d) = (a,b,c,d) := by
  unfold feasible at h
  dsimp at h
  unfold chart
  dsimp
  grind

theorem cube_coordinates (a b c d : Rat) (h : feasible (a,b,c,d)) :
    (1≤a+b ∧ a+b≤2) ∧ (1≤a+c ∧ a+c≤2) ∧ (1≤a+d ∧ a+d≤2) := by
  unfold feasible at h
  dsimp at h
  grind

theorem chart_forward (u v w : Rat) :
    let (a,b,c,d) := chart u v w
    (a+b,a+c,a+d) = (u,v,w) := by
  unfold chart
  dsimp
  grind

#print axioms lower_cross
#print axioms upper_cross
#print axioms integer_bound
#print axioms chart_cube
#print axioms chart_inverse
#print axioms cube_coordinates
#print axioms chart_forward
end GlueBound104
