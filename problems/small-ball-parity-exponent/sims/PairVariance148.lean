import Lean
set_option autoImplicit false

theorem pair_swap_scalar (a b c d : Int) :
    2 * ((a-c)^2+(b-d)^2) =
    (a+b-c-d)^2+((a-b)-(c-d))^2 := by grind

theorem pair_swap_scalar' (a b c d : Int) :
    2 * ((a-d)^2+(b-c)^2) =
    (a+b-c-d)^2+((a-b)+(c-d))^2 := by grind

theorem pair_sep (u v p q r : Int)
    (h1 : 2*q = p + u + v - 2*r)
    (h2 : 2*q ≥ 2*(u+v)) :
    p ≥ u+v+2*r := by omega

theorem pair_sep_other (u v p q r : Int)
    (h1 : 2*q = p + u + v + 2*r)
    (h2 : 2*q ≥ 2*(u+v)) :
    p ≥ u+v-2*r := by omega

theorem moment_step (a b : Int) :
    (a+b)^4+(a-b)^4 = 2*a^4+12*a^2*b^2+2*b^4 := by grind

theorem variance_step (a b : Int) :
    (a+b)^2+(a-b)^2 = 2*a^2+2*b^2 := by grind

theorem completion_min (u s x D : Int) (h1 : u+s-2*(if 0 ≤ x then x else -x) ≤ D) :
    u+s-2*x ≤ D ∨ u+s+2*x ≤ D := by
  by_cases h : 0 ≤ x
  · left
    simpa [h] using h1
  · right
    simp [h] at h1
    omega

#print axioms pair_swap_scalar
#print axioms pair_swap_scalar'
#print axioms pair_sep
#print axioms pair_sep_other
#print axioms moment_step
#print axioms variance_step
#print axioms completion_min
