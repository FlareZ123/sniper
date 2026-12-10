import Std
open Lean.Grind
namespace MedialTernary63
variable {K : Type} [Field K] [IsCharP K 3]

def Q (b c x : K) := b*x+c*x*x*x

theorem additive (b c x y : K) : Q b c (x+y)=Q b c x+Q b c y := by
  simp [Q]; grind

theorem nonsquare_injective (b c x y : K)
    (hc : c ≠ 0) (hn : ∀ z : K, z*z ≠ -b/c)
    (h : Q b c x=Q b c y) : x=y := by
  by_cases he : x=y
  · exact he
  · have hz : x-y ≠ 0 := by grind
    have hInv := Field.mul_inv_cancel hz
    have hC := Field.mul_inv_cancel hc
    have hsq : (x-y)*(x-y) = -b/c := by simp [Q] at h; grind
    exact False.elim (hn (x-y) hsq)

theorem kernel_nonzero_square (b c x : K) (hc : c ≠ 0) (hx : x ≠ 0)
    (h : Q b c x=0) : x*x = -b/c := by
  have hInv := Field.mul_inv_cancel hx
  have hC := Field.mul_inv_cancel hc
  simp [Q] at h
  grind

def aa (theta p : Rat) : Rat := 2*theta+2*p*p
def bb (theta p : Rat) : Rat := 2+theta*(1-p)
def ab (theta : Rat) : Rat := 3*theta/2

theorem upper_coefficient : aa 1 (1/2)=5/2 ∧ bb 1 (1/2)=5/2 ∧ ab 1≤5/2 := by decide +kernel

theorem upper_improvement : (5/2 : Rat) < 304541/100000 := by decide +kernel
#print axioms additive
#print axioms nonsquare_injective
#print axioms kernel_nonzero_square
#print axioms upper_coefficient
#print axioms upper_improvement
end MedialTernary63
