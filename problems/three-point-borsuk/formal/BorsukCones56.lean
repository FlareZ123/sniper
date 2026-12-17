import Std
open Lean.Grind

namespace BorsukCones56
variable {F : Type} [Field F]

theorem prism_triangle_identity (x y z : F) :
    8*(7*(x*x+y*y+z*z+x*y/2-x*z-y*z)-(x+y+z)*(x+y+z)) =
    3*(4*z-3*(x+y))*(4*z-3*(x+y))+21*(x-y)*(x-y) := by grind

theorem prism_triangle_equality :
    let x : Rat := 2/7; let y : Rat := 2/7; let z : Rat := 3/7;
    x*x+y*y+z*z+x*y/2-x*z-y*z = 1/7 := by decide +kernel

theorem simplex_threshold_comparison : (373 : Int)^2 > 6*152^2 := by decide

theorem local_projection_bounds :
    let d : Rat := 1/100; let b : Rat := 2/7;
    1+d*d/(4*(b-d)) ≤ (1/b+1/4)*(b-d) ∧
    1+d*d/(4*(b-d)) ≤ (7/3+1/4)*(3/7-d) := by decide +kernel

#print axioms prism_triangle_identity
#print axioms prism_triangle_equality
#print axioms simplex_threshold_comparison
#print axioms local_projection_bounds
end BorsukCones56
