import Std
set_option linter.unusedVariables false

def quartic (p a K s mu z : Rat) : Rat :=
  p*(z*z+a)*(z*z+a)+2*K*(s-mu*z)*(z*z+a)-K*K*(z+mu)*(z+mu)

def bipoly (p a K s mu z y : Rat) : Rat :=
  (z*z+a)*(y*y+p)+2*K*(s-mu*z+(z+mu)*y)

theorem completion (p a K s mu z y : Rat) :
    (z*z+a)*bipoly p a K s mu z y = quartic p a K s mu z +
      ((z*z+a)*y+K*(z+mu))*((z*z+a)*y+K*(z+mu)) := by
  unfold bipoly quartic
  grind

theorem reflection_swap (p a K s mu z y : Rat) :
    bipoly a p K s mu (-y) (-z) = bipoly p a K s mu z y := by
  unfold bipoly
  grind

theorem rat_square (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hh : 0 <= -x := by grind
    have := Rat.mul_nonneg hh hh
    grind

theorem quartic_to_bipoly (p a K s mu : Rat) (ha : 0 < a)
    (h : forall z : Rat, 0 <= quartic p a K s mu z) :
    forall z y : Rat, 0 <= bipoly p a K s mu z y := by
  intro z y
  have hz : 0 < z*z+a := by have := rat_square z; grind
  have hq := h z
  have hs := rat_square ((z*z+a)*y+K*(z+mu))
  have he := completion p a K s mu z y
  apply Rat.le_of_mul_le_mul_left (c := z*z+a) _ hz
  grind

theorem bipoly_to_quartic (p a K s mu : Rat) (ha : 0 < a)
    (h : forall z y : Rat, 0 <= bipoly p a K s mu z y) :
    forall z : Rat, 0 <= quartic p a K s mu z := by
  intro z
  have hz : 0 < z*z+a := by have := rat_square z; grind
  let y := -(K*(z+mu))/(z*z+a)
  have hy : (z*z+a)*y+K*(z+mu) = 0 := by
    dsimp [y]
    grind
  have hb := h z y
  have hp := Rat.mul_nonneg (Rat.le_of_lt hz) hb
  have he := completion p a K s mu z y
  grind

theorem quartic_swap (p a K s mu : Rat) (hp : 0 < p) (ha : 0 < a)
    (h : forall z : Rat, 0 <= quartic a p K s mu z) :
    forall z : Rat, 0 <= quartic p a K s mu z := by
  apply bipoly_to_quartic p a K s mu ha
  intro z y
  have hh := quartic_to_bipoly a p K s mu hp h (-y) (-z)
  rw [reflection_swap] at hh
  exact hh

#print axioms completion
#print axioms reflection_swap
#print axioms quartic_swap
