import Std

/-! Exact continuant and residue identities used by the reciprocal-density
    exceptional-pole theorem. Analytic resultant degree and complex root
    bounds are proved in prose, not formalized here. -/
namespace FringePoleArithmetic43
open Lean.Grind

section Ring
variable {R : Type u} [CommRing R]

def V (x : R) : Nat → R
  | 0 => 1
  | 1 => x
  | n+2 => x * V x (n+1) - V x n

theorem continuant (x : R) (i d : Nat) :
    V x (i+1) * V x (i+d+1) - V x i * V x (i+d+2) = V x d := by
  induction i with
  | zero =>
    simp [V, Nat.zero_add]
    grind
  | succ i ih =>
    have h₁ : V x (i+2) = x * V x (i+1) - V x i := rfl
    have h₂ : V x (i+d+3) = x * V x (i+d+2) - V x (i+d+1) := rfl
    have h₃ : i.succ+d+1=i+d+2 := by omega
    have h₄ : i.succ+d+2=i+d+3 := by omega
    rw [h₃, h₄]
    change V x (i+2) * V x (i+d+2) - V x (i+1) * V x (i+d+3) = V x d
    rw [h₁, h₂]
    grind

theorem cleared_adjacent (z a b c v u q w t : R)
    (hc : a*a-b*c=t*t)
    (h₁ : v*a-u*c=t*v)
    (h₂ : u*a-v*b= -(t*u))
    (hw : w*w*a=1) :
    w*(z*(a*a-b*c)+q*w*a*((v*a-u*c)*z*z+(u*a-v*b))) =
      t*(t*w*z+q*(v*z*z-u)) := by
  rw [hc, h₁, h₂]
  grind (splits := 0)

theorem unit_equation_clear (x g b a s t : R)
    (hs : s*t=1) :
    ((x-2)*g*(b-a*t)^2-t)*s^2 =
      (x-2)*g*(b*s-a)^2-s := by
  grind (splits := 0)

theorem resultant_reduction (x a b s g T : R)
    (hg : T*s=g) :
    (x-2)*T*(b*s-a)^2-1 =
    (x-2)*(b*b*g*s-2*a*b*g+a*a*T)-1 := by
  grind (splits := 0)

end Ring

-- Exact scalar inequalities used in the complex estimates.
theorem log_tail_clear : (32:Nat)*((64^4-1)+126) < 126*(64^4-1) := by decide
theorem exp_lower_clear : (99:Nat)*31*10 > 9*100*32 := by decide
theorem exp_upper_clear : (101:Nat)*33 < 2*100*32 := by decide
theorem ratio_gap_clear : (9:Nat)*12*5-10*5 > 4*10*12 := by decide
theorem offbranch_gap_clear : (4:Nat)*64*12-24-1 > 3*64*12 := by decide
theorem root_bound_base : (8:Nat)^4 > 16*4^2 := by decide

#print axioms continuant
#print axioms cleared_adjacent
#print axioms unit_equation_clear
#print axioms resultant_reduction
#print axioms log_tail_clear
#print axioms exp_lower_clear
#print axioms exp_upper_clear
#print axioms ratio_gap_clear
#print axioms offbranch_gap_clear
#print axioms root_bound_base
end FringePoleArithmetic43
