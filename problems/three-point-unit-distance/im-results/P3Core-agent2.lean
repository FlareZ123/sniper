import Std

set_option warningAsError true
set_option autoImplicit false
set_option maxHeartbeats 2000000

namespace P3CoreAgent2
open Lean.Grind

def det3 {R : Type} [CommRing R]
    (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def norm3 {R : Type} [CommRing R] (x y z : R) : R :=
    x^3+y^3+z^3-3*x*y*z

theorem transverse_determinant {R : Type} [CommRing R]
    (a b c d : R) :
    let p := a*b-c*d
    let e := b*c^2-a^2*d
    let f := a*d^2-b^2*c
    det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
      (f*p^2) (e^2*p) (e*f^2) =
      norm3 (a*b) (a*d) (b*c) * norm3 (c*d) (a*d) (b*c) := by
  simp only [det3, norm3]
  grind

theorem net_completion {R : Type} [CommRing R]
    (a b c d e f : R) (h1 : a*d+c*f+b*e=0) (h2 : b*c+d*e+a*f=0) :
    (a*b-c*d)*e=b*c^2-a^2*d ∧
    (a*b-c*d)*f=a*d^2-b^2*c := by
  constructor <;> grind

theorem transverse_nonzero {R : Type} [Field R]
    (a b c d e f : R)
    (h1 : a*d+c*f+b*e=0) (h2 : b*c+d*e+a*f=0)
    (hn1 : norm3 (a*b) (a*d) (b*c) ≠ 0)
    (hn2 : norm3 (c*d) (a*d) (b*c) ≠ 0) :
    a*b-c*d ≠ 0 ∧
    det3 b (a^2) (a*b^2) d (c^2) (c*d^2) f (e^2) (e*f^2) ≠ 0 := by
  obtain ⟨he,hf⟩ := net_completion a b c d e f h1 h2
  have ht := transverse_determinant a b c d
  dsimp only at ht
  rw [← he, ← hf] at ht
  have hscale :
    det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
      ((a*b-c*d)*f*(a*b-c*d)^2)
      (((a*b-c*d)*e)^2*(a*b-c*d))
      ((a*b-c*d)*e*((a*b-c*d)*f)^2) =
    (a*b-c*d)^3 * det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
      f (e^2) (e*f^2) := by
    unfold det3
    grind
  rw [hscale] at ht
  constructor
  · intro hp
    rw [hp] at ht
    grind
  · intro hd
    rw [hd] at ht
    grind

end P3CoreAgent2

#print axioms P3CoreAgent2.transverse_determinant
#print axioms P3CoreAgent2.transverse_nonzero
