import Std
open Lean.Grind

section
variable {R : Type} [CommRing R]

theorem pencil_det (t a b : R) :
    t^2 * ((a+b)*t-a*b-t^2) = -(t^2*(t-a)*(t-b)) := by grind

theorem physical_gram (a b : R) : (a+b)*a-a*b = a*a := by grind

theorem lift_identity (a dx dy h q : R) (hh : h*h=1-a*q) :
    a*dx*dx+a*dy*dy+h*h=1+a*(dx*dx+dy*dy-q) := by grind

theorem squared_coordinate_uniqueness (c d x y X Y : R)
    (h1 : x+y=X+Y) (h2 : c*x+d*y=c*X+d*Y) :
    (c-d)*(x-X)=0 := by grind
end

section
variable {R : Type} [Field R]

theorem squared_coordinate_injective (c d x y X Y : R) (h : c ≠ d)
    (h1 : x+y=X+Y) (h2 : c*x+d*y=c*X+d*Y) : x=X ∧ y=Y := by
  have hz := squared_coordinate_uniqueness c d x y X Y h1 h2
  grind

theorem antisymmetric_decomposition (a b z w : R) (h : a ≠ b) :
    z = (z-a*((z-w)/(a-b))) + a*((z-w)/(a-b)) := by grind
end

#print axioms pencil_det
#print axioms physical_gram
#print axioms lift_identity
#print axioms squared_coordinate_uniqueness
#print axioms squared_coordinate_injective
#print axioms antisymmetric_decomposition
