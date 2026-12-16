import Lean
import Std

/-! Scalar identities supporting the direct upper/lower witness theorem. -/

theorem affineChord (a b x h m : Rat) (hab : b-a ≠ 0) :
    ((b-x)*(h+m*a)+(x-a)*(h+m*b))/(b-a)=h+m*x := by grind

theorem mirroredUpperGram (x v : Rat) :
    x*(1-x)+v*(1-v)+2*x*v=x+v-(x-v)^2 := by grind

theorem cutSumGap (h m z : Rat) :
    (2*h+m*z)^2-z=(2*h-m*z)^2+(8*h*m-1)*z := by grind

theorem cutSumNonnegative (h m z : Rat) (hz : 0 ≤ z) (hh : 1 ≤ 8*h*m) :
    z ≤ (2*h+m*z)^2 := by
  have h1 : 0 ≤ (2*h-m*z)^2 := by
    rcases (Rat.le_total : 0 ≤ (2*h-m*z) ∨ (2*h-m*z) ≤ 0) with hp | hn
    · exact Rat.pow_nonneg hp
    · have hp : 0 ≤ -(2*h-m*z) := by grind
      have hq : 0 ≤ (-(2*h-m*z))^2 := Rat.pow_nonneg hp
      grind
  have h2 : 0 ≤ (8*h*m-1)*z := Rat.mul_nonneg (by grind) hz
  have h3 := cutSumGap h m z
  grind

theorem directParameters :
    let h : Rat := 467/2000
    let H : Rat := 159/500
    let m : Rat := 277/500
    let k : Rat := 6/25
    0<h ∧ h<k ∧ h<H ∧ H<1/2 ∧ 0<m ∧ h+m>H ∧
    1/2 ≤ h+m/2 ∧ 1≤8*h*m ∧ 1/2≤h+H := by
  dsimp
  repeat' first | apply And.intro | grind

#print axioms affineChord
#print axioms mirroredUpperGram
#print axioms cutSumGap
#print axioms cutSumNonnegative
#print axioms directParameters
