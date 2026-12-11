import Lean
open Lean.Grind

/- The algebraic core of the Fourier swapping and lifting argument.
   No axioms beyond those of the stated ring structures. -/
theorem swap_triangle {R : Type} [CommRing R]
    (a b c u v : R)
    (h1 : a + u*b + u*v*c = 0)
    (h2 : b + v*a + v*u*c = 0)
    (hchar : (2 : R) = 0) :
    (1+v)*a = (1+u)*b := by
  grind

theorem candidate_coboundary {R : Type} [CommRing R]
    (u v w C : R) (h : u*v*w=1) (hchar : (2 : R)=0) :
    C*(1+u)+u*(C*(1+v))+u*v*(C*(1+w))=0 := by
  grind

theorem additive_cube_zero {R : Type} [CommRing R]
    (x : R) (h : x+x+x=0) (hchar : (2 : R)=0) : x=0 := by
  have hxx : x+x=0 := calc
    x+x = (2 : R)*x := by grind
    _ = 0 := by rw [hchar]; grind
  calc
    x = (x+x)+x := by rw [hxx]; grind
    _ = 0 := h

theorem parallelogram (a b c d : Int) :
    (a+b)^2+(c+d)^2+(a-b)^2+(c-d)^2 = 2*(a^2+b^2+c^2+d^2) := by
  grind

theorem three_norm_sum (a b c d : Int) :
    (a+c)^2+(b+d)^2+(a-c)^2+(b-d)^2+a^2+b^2 =
       3*(a^2+b^2)+2*(c^2+d^2) := by
  grind

#print axioms swap_triangle
#print axioms candidate_coboundary
#print axioms additive_cube_zero
#print axioms parallelogram
#print axioms three_norm_sum
