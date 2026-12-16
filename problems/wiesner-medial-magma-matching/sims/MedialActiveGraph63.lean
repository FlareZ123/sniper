import Std
open Lean.Grind
namespace MedialActiveGraph63
variable {K : Type} [Field K] [IsCharP K 2]

def Q (s t v : K) := s*v+t*v*v

theorem nonzero_intersection_unique (s t s' t' v w : K)
    (hne : s ≠ s' ∨ t ≠ t') (hv : v ≠ 0) (hw : w ≠ 0)
    (h1 : Q s t v = Q s' t' v) (h2 : Q s t w = Q s' t' w) : v=w := by
  simp [Q] at h1 h2
  have hi := Field.mul_inv_cancel hv
  have hj := Field.mul_inv_cancel hw
  have h3 : s+s'+(t+t')*v = 0 := by grind
  have h4 : s+s'+(t+t')*w = 0 := by grind
  by_cases h : t+t'=0
  · grind
  · have hk := Field.mul_inv_cancel h
    grind

theorem active_equal_lift (x y : K) (f : K → Bool)
    (hlin : ∀ a b, f (a+b) = (f a ^^ f b)) (hone : f 1 = true)
    (hx : f x = true) (hy : f y = true) (hq : x+y=0 ∨ x+y=1) : x=y := by
  rcases hq with h|h
  · grind
  · have hh := hlin x y
    rw [h,hone,hx,hy] at hh
    contradiction

def theta : Rat := 324693/3110500
def p : Rat := 161/1000
def A : Rat := 203/32
def aa : Rat := A*theta+p*p/2
def bb : Rat := 1/2+2*theta*(1-p)
def ab : Rat := 4*theta

theorem crossing : aa=bb ∧ aa=1050042427/1555250000 ∧ ab≤aa := by decide +kernel
theorem cube_exact : aa^3/theta^2=1157765332972734907085308483/40990769423314312500000000 := by decide +kernel
theorem target : aa^3/theta^2 < (304541/100000 : Rat)^3 := by decide +kernel
theorem params : 0<theta ∧ theta<1 ∧ 0<p ∧ p<1 := by decide +kernel
#print axioms nonzero_intersection_unique
#print axioms active_equal_lift
#print axioms crossing
#print axioms cube_exact
#print axioms target
#print axioms params
end MedialActiveGraph63
