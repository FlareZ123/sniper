import Lean
import Std
namespace AubrunLift6
open Lean.Grind Std
variable {V R : Type} [IntModule V] [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000

-- The unnormalized polarization; dividing by four later is harmless.
def pol (q : V → R) (x y : V) : R := q (x+y)-q (x-y)

theorem pol_even_sym (q : V → R) (he : ∀ x, q (-x)=q x) (x y : V) : pol q x y = pol q y x := by
  have h1 : x+y=y+x := AddCommMonoid.add_comm x y
  have h2 : y-x= -(x-y) := by grind
  unfold pol
  rw [h1,h2,he]

theorem pol_odd (q : V → R) (he : ∀ x, q (-x)=q x) (x y : V) : pol q (-x) y = -pol q x y := by
  have h1 : -x+y= -(x-y) := by grind
  have h2 : -x-y= -(x+y) := by grind
  unfold pol
  rw [h1,h2,he,he]
  grind

theorem pol_jensen (q : V → R) (hp : ∀ x y, q (x+y)+q (x-y)=2*q x+2*q y) (x y z : V) : pol q (x+z) y + pol q (x-z) y = 2*pol q x y := by
  have h1 : (x+z)+y=(x+y)+z := by grind
  have h2 : (x-z)+y=(x+y)-z := by grind
  have h3 : (x+z)-y=(x-y)+z := by grind
  have h4 : (x-z)-y=(x-y)-z := by grind
  have hp1 := hp (x+y) z
  have hp2 := hp (x-y) z
  unfold pol
  rw [h1,h2,h3,h4]
  grind

theorem pol_add (q : V → R) (he : ∀ x, q (-x)=q x) (hp : ∀ x y, q (x+y)+q (x-y)=2*q x+2*q y) (x y z : V) : pol q (x+z) y = pol q x y + pol q z y := by
  have h1 := pol_jensen q hp x y z
  have h2 := pol_jensen q hp z y x
  have h3 : z+x=x+z := AddCommMonoid.add_comm z x
  have h4 : z-x= -(x-z) := by grind
  rw [h3,h4,pol_odd q he] at h2
  grind

theorem pol_diag (q : V → R) (h0 : q 0=0) (hp : ∀ x y, q (x+y)+q (x-y)=2*q x+2*q y) (x : V) : pol q x x = 4*q x := by
  have h := hp x x
  have hx : x-x=0 := AddCommGroup.sub_self x
  unfold pol
  rw [hx,h0] at h ⊢
  grind

-- Squaring the support inequality for a possibly off-center ellipse.
theorem polarSquare (c r : R) (_hr : 0 ≤ r) (hc : c ≤ r) :
    c+r ≤ 1 ↔ r^2 ≤ (1-c)^2 := by
  constructor
  · intro h
    have h1 : 0 ≤ 1-c-r := by grind
    have h2 : 0 ≤ 1-c+r := by grind
    have h3 := OrderedRing.mul_nonneg h1 h2
    grind
  · intro h
    apply Classical.byContradiction
    intro hn
    have h1 : 0 < r+c-1 := by grind
    have h2 : 0 < r+1-c := by grind
    have h3 := OrderedRing.mul_pos h1 h2
    grind

-- A positive definite quadratic restricts to a positive definite plane quadratic.
def binaryQuad (a b c u v : R) : R := a*u^2+2*b*u*v+c*v^2

theorem binarySquare (a b c u v : R) :
    a*binaryQuad a b c u v = (a*u+b*v)^2+(a*c-b^2)*v^2 := by
  unfold binaryQuad
  grind

theorem binaryPos (a b c u v : R) (ha : 0<a) (hd : 0<a*c-b^2)
    (hn : u ≠ 0 ∨ v ≠ 0) : 0 < binaryQuad a b c u v := by
  have hh := binarySquare a b c u v
  have hsq := OrderedRing.sq_nonneg (a := a*u+b*v)
  by_cases hv : v=0
  · have hu : u ≠ 0 := by grind
    have hupos : 0 < u^2 := by
      have hz := OrderedRing.sq_nonneg (a := u)
      have hnz : u^2 ≠ 0 := by intro h; exact hu (Field.of_pow_eq_zero _ _ h)
      grind
    have hp := OrderedRing.mul_pos ha hupos
    unfold binaryQuad
    grind
  · have hvpos : 0 < v^2 := by
      have hz := OrderedRing.sq_nonneg (a := v)
      have hnz : v^2 ≠ 0 := by intro h; exact hv (Field.of_pow_eq_zero _ _ h)
      grind
    have hpos := OrderedRing.mul_pos hd hvpos
    have hprod : 0 < a*binaryQuad a b c u v := by grind
    apply Classical.byContradiction
    intro hn
    have hn' : binaryQuad a b c u v ≤ 0 := by grind
    have hm := OrderedRing.mul_nonpos_of_nonneg_of_nonpos (Preorder.le_of_lt ha) hn'
    grind

theorem centeredQuad (a b c d e f s t u v : R)
    (hs : a*s+b*t+d=0) (ht : b*s+c*t+e=0) :
    binaryQuad a b c (s+u) (t+v)+2*d*(s+u)+2*e*(t+v)+f =
    binaryQuad a b c s t+2*d*s+2*e*t+f+binaryQuad a b c u v := by
  unfold binaryQuad
  grind

#print axioms pol_even_sym
#print axioms pol_add
#print axioms pol_diag
#print axioms polarSquare
#print axioms binaryPos
#print axioms centeredQuad
end AubrunLift6
