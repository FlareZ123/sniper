import Std
open Lean.Grind
namespace StarAlgebra19

theorem mobius_trace_parameter {K : Type} [Field K] (h s : K)
    (h2 : (2 : K) = 0) (hs : s = h*h+h) (hs0 : s ≠ 0) :
    let u := h/(h+1)
    u ≠ 0 ∧ u+u⁻¹=s⁻¹ := by
  dsimp
  have hh : h ≠ 0 ∧ h+1 ≠ 0 := by grind
  constructor <;> grind

theorem branch_rational {K : Type} [Field K] (h a : K)
    (h2 : (2 : K) = 0) (hh : h+1 ≠ 0)
    (hd : 1+(1+a)*h ≠ 0) :
    (1+a*(h/(h+1)))⁻¹=(h+1)/(1+(1+a)*h) := by grind

theorem branch_flip {K : Type} [Field K] (h a : K)
    (h2 : (2 : K) = 0) (ha : a ≠ 0)
    (hd : 1+(1+a⁻¹)*h ≠ 0) :
    (h+1+1)/(1+(1+a)*(h+1)) = 1+(h+1)/(1+(1+a⁻¹)*h) := by grind

theorem fano_scalars {K : Type} [CommRing K] (a b c x y : K)
    (h : a*x+b*y+c*(x+y)=0) :
    (a+c)*x+(b+c)*y=0 := by grind

theorem four_not_distinct_three_colors :
    ∀ a b c d : Fin 3, a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d := by decide

theorem twenty_one_possibilities (h t : Nat) (ht : t ≤ 7)
    (he : 3*h=7+2*t) : (h=3 ∧ t=1) ∨ (h=5 ∧ t=4) ∨ (h=7 ∧ t=7) := by omega

theorem five_cycles_excluded (t : Nat) (ht : t=4) : ¬ 3*t≤10 := by omega

#print axioms mobius_trace_parameter
#print axioms branch_rational
#print axioms branch_flip
#print axioms fano_scalars
#print axioms four_not_distinct_three_colors
#print axioms twenty_one_possibilities
#print axioms five_cycles_excluded
end StarAlgebra19
