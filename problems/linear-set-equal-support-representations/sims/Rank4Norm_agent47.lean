import Std

/-! Polynomial core of the consecutive-binomial norm criterion over F_(r^4).
The manuscript supplies finite-field cyclicity, trace-zero space and the
Chevalley-Warning existence of a nonzero zero of a ternary quadratic. -/
namespace Sniper47Rank4
open Lean.Grind
variable {F : Type} [Field F]

-- Let v_i be the four conjugates of v, with trace zero. The two consecutive
-- sums are a,b. The last two sums are -a,-b.
theorem opposite_sums (v0 v1 v2 v3 : F) (h : v0+v1+v2+v3=0) :
    v2+v3= -(v0+v1) ∧ v3+v0= -(v1+v2) := by grind

-- The quadratic expression v0*v2+w*a*b is Frobenius fixed when
-- w+w^r=-1. This is the exact identity making the form F-valued.
theorem quadratic_ground_field (v0 v1 v2 v3 w w1 : F)
    (ht : v0+v1+v2+v3=0) (hw : w+w1= -1) :
    v1*v3+w1*(v1+v2)*(v2+v3) = v0*v2+w*(v0+v1)*(v1+v2) := by grind

theorem zero_sum_nonzero (v0 v1 v2 w : F)
    (h : v0+v1=0) (h2 : v2=v0)
    (hv : v0*v2+w*(v0+v1)*(v1+v2)=0) : v0=0 := by
  have hz : v0*v0=0 := by grind
  exact (Field.of_mul_eq_zero hz).elim id id

-- w=-v0*v2/(a*b), with conjugate w1=-w-1. The quotient's
-- norm is w(w+1), without any characteristic exception.
theorem ratio_norm (v0 v1 v2 v3 w : F)
    (ht : v0+v1+v2+v3=0)
    (ha : v0+v1≠0) (hb : v1+v2≠0)
    (hw : v0*v2+w*(v0+v1)*(v1+v2)=0) :
    (v0/(v0+v1))*(v1/(v1+v2))*(v2/(v2+v3))*(v3/(v3+v0)) = w*(w+1) := by
  have h2 : v2+v3= -(v0+v1) := by grind
  have h3 : v3+v0= -(v1+v2) := by grind
  have h4 : v1*v3= -(w+1)*(v0+v1)*(v1+v2) := by grind
  rw [h2,h3]
  grind

-- The trace condition is equivalent to w not lying in the base field,
-- except the unique fixed root -1/2 in odd characteristic. The
-- discriminant identity is valid also in characteristic two.
theorem discriminant (w n : F) (hn : w*(w+1)=n) :
    (2*w+1)^2=1+4*n := by grind

theorem equal_norm_values (w z : F) :
    w*(w+1)=z*(z+1) ↔ w=z ∨ w+z= -1 := by
  constructor
  · intro h
    have hz : (w-z)*(w+z+1)=0 := by grind
    rcases Field.of_mul_eq_zero hz with h1|h2 <;> grind
  · intro h;rcases h with h|h <;> grind

#print axioms opposite_sums
#print axioms quadratic_ground_field
#print axioms zero_sum_nonzero
#print axioms ratio_norm
#print axioms discriminant
#print axioms equal_norm_values
end Sniper47Rank4
