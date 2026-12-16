import Lean

namespace AwanCubicDiscriminant96

def disc (b c d : Int) : Int := b^2*c^2 - 4*c^3 - 4*b^3*d - 27*d^2 + 18*b*c*d

def binaryDisc (a b c d : Int) : Int := b^2*c^2 - 4*a*c^3 - 4*b^3*d - 27*a^2*d^2 + 18*a*b*c*d

theorem monic_scaling (a b c d : Int) :
    disc b (a*c) (a^2*d) = a^2 * binaryDisc a b c d := by
  unfold disc binaryDisc
  grind

theorem double_root_expansion (b B C D x : Int) :
    disc (b+x*B) (x*C) (x*D) + 4*b^3*D*x =
      x^2*((b+x*B)^2*C^2 - 4*x*C^3 - 4*D*(3*b^2*B + 3*b*x*B^2 + x^2*B^3) - 27*D^2 + 18*(b+x*B)*C*D) := by
  unfold disc
  grind

theorem triple_root_expansion (B C D x : Int) :
    disc (x*B) (x*C) (x*D) + 27*x^2*D^2 =
      x^3*(x*B^2*C^2 - 4*C^3 - 4*x*B^3*D + 18*B*C*D) := by
  unfold disc
  grind

theorem euler_singular (F L : Int) (h1 : F+L=0) (h2 : 3*F+L=0) : F=0 ∧ L=0 := by
  omega

theorem cube_weight_mean (e j : Nat) :
    min (2*j) (e-(e+2)/3) ≤ j+e/3 := by
  omega

theorem cube_spacing_loss (e j : Nat) :
    min (2*j) (e-(e+2)/3) = e-max ((e+2)/3) (e-2*j) := by
  omega

theorem cube_spacing_tail (e j : Nat) (h : e ≤ 3*j) : e-2*j ≤ (e+2)/3 := by
  omega

#print axioms monic_scaling
#print axioms double_root_expansion
#print axioms triple_root_expansion
#print axioms euler_singular
#print axioms cube_weight_mean
#print axioms cube_spacing_loss
#print axioms cube_spacing_tail
end AwanCubicDiscriminant96
