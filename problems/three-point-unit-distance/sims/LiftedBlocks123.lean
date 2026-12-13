import Std

set_option warningAsError true
set_option autoImplicit false

namespace LiftedBlocks123

/-- Two distinct index-two subgroups through the same point stabilizer would
force divisibility by four; an odd block of double size excludes this. -/
theorem no_double_index_two (k : Nat) (hk : k % 2 = 1) : ¬ 4 ∣ 2*k := by
  intro h
  obtain ⟨j,hj⟩ := h
  omega

/-- Once a normal subgroup consumes the sole p-factor, its quotient cannot
also contain a p-factor. This is the arithmetic step in the same-prime
normal closure noncontainment argument. -/
theorem single_prime_factor (p a b : Nat) (ha : p ∣ a)
    (hab : ¬ p^2 ∣ a*b) : ¬ p ∣ b := by
  intro hb
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hb
  apply hab
  refine ⟨u*v,?_⟩
  rw [hu,hv]
  grind

/-- A transverse perpendicular vector with zero bilinear norm must vanish
when the other transverse vector is real unit. The displayed calculation
is a rational scalar model of the same polynomial identities over C. -/
theorem transverse_null_zero (a b x y : Rat)
    (hu : a*a+b*b=1) (ho : a*x+b*y=0) (hn : x*x+y*y=0) : x=0 ∧ y=0 := by
  have h : (a*y-b*x)^2=0 := by grind
  have h' : a*y-b*x=0 := by grind
  constructor <;> grind

/-- In coordinates (r,s) along orthonormal e,f, inversion of the tangent
line p=e+t f satisfies the circle relation after clearing denominators. -/
theorem tangent_circle_identity (t : Rat) :
    (2-(1+t*t))^2+(2*t)^2=(1+t*t)^2 := by
  grind

/-- The polar-null condition obtained from two distinct nonzero parameters
on a line in a quadratic level set. -/
theorem line_quadratic_zero (s t u v : Rat) (hs : s≠0) (ht : t≠0)
    (hst : s≠t) (h1 : 2*s*u+s*s*v=0) (h2 : 2*t*u+t*t*v=0) : u=0 ∧ v=0 := by
  have h3 : 2*u+s*v=0 := by grind
  have h4 : 2*u+t*v=0 := by grind
  have h5 : (s-t)*v=0 := by grind
  have h6 : v=0 := by grind
  constructor <;> grind

#print axioms no_double_index_two
#print axioms single_prime_factor
#print axioms transverse_null_zero
#print axioms tangent_circle_identity
#print axioms line_quadratic_zero
end LiftedBlocks123
