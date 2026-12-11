import Std
set_option warningAsError true
open Lean.Grind
namespace CuspAncestry16
variable {F : Type} [Field F]

def g (t z : F) : F := 1+t/z

theorem branch_coefficient (p c : F) (hc : c ≠ 0) :
    g ((p-1)*c) c = p := by
  unfold g
  grind

theorem branch_difference (p c d : F) (hd : d ≠ 1) :
    (p-1)*c/(d-1)-c = c*(p-d)/(d-1) := by grind

theorem reciprocal_step (p c d : F) (hp : p ≠ 0) (hc : c ≠ 0)
    (hd : d ≠ 1) (hne : d ≠ p) :
    c/((p-1)*c/(d-1)-c) = ((1-p)/p)*(p/(d-p))-1 := by
  rw [branch_difference p c d hd]
  grind

theorem reciprocal_base (c : F) (hc : c ≠ 0) (h2 : (2:F) ≠ 0) :
    c/((-c)/(-1-1)-c) = -2 := by grind

theorem reciprocal_base_general (c z : F) (hc : c ≠ 0) (hz : z ≠ 0) (hz1 : z ≠ 1) :
    c/((-c)/(z-1)-c) = 1/z-1 := by grind

theorem moment_balance (m b L : F) (h : 2*m+b=L) :
    3*m+(b-m)=L := by grind

theorem three_letter_trace_margin (a b q : F) (ha : a ≠ 0)
    (hq : q = -2*(a*a+b*b)/a-1) :
    q*a*a-b*b = -(a*a+b*b)*(1+2*a) := by grind

#print axioms branch_coefficient
#print axioms branch_difference
#print axioms reciprocal_step
#print axioms reciprocal_base
#print axioms reciprocal_base_general
#print axioms moment_balance
#print axioms three_letter_trace_margin
end CuspAncestry16
