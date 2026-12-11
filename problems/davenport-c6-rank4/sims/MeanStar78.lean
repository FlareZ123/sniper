import Lean
open Lean.Grind

/-! Supporting scalar identities for the uniform mean-star exclusion. -/
namespace MeanStar78

def H {K : Type} [Field K] (X Y Z : K) : K :=
  X*X+Y*Y+Z*Z-2*X*Y-2*X*Z-2*Y*Z

theorem reduce_one {K : Type} [Field K] (X Y Z r t d : K) :
  let L1 := -X+Y+Z
  let L2 := X-Y+Z
  let L3 := X+Y-Z
  let S := r*X*L1+t*Z*L3
  4*X*Y*Z*r+(H X Y Z*d-S)*L1-2*Y*Z*t*L2 =
    H X Y Z*(d*L1-r*X+t*Z) := by
  simp [H]
  grind

theorem reduce_two {K : Type} [Field K] (X Y Z r t d : K) :
  let L1 := -X+Y+Z
  let L2 := X-Y+Z
  let L3 := X+Y-Z
  let S := r*X*L1+t*Z*L3
  (H X Y Z*d-S)*L2-2*X*Z*(t*L1+r*L3) =
    H X Y Z*(d*L2+r*X+t*Z) := by
  simp [H]
  grind

theorem reduce_three {K : Type} [Field K] (X Y Z r t d : K) :
  let L1 := -X+Y+Z
  let L2 := X-Y+Z
  let L3 := X+Y-Z
  let S := r*X*L1+t*Z*L3
  4*X*Y*Z*t+(H X Y Z*d-S)*L3-2*X*Y*r*L2 =
    H X Y Z*(d*L3+r*X-t*Z) := by
  simp [H]
  grind

theorem minor01 {K : Type} [Field K] (u v : K) :
  (u*v+2*u+v*v+v)*(-u-v+1)-(-u*v-v*v+v)*(u+v+1) =
  -2*u*(u+v-1) := by grind

theorem minor12 {K : Type} [Field K] (u v : K) :
  (u+v+1)*(-u*v+u-v*v-1)-(-u-v+1)*(u*v+u+v*v+2*v+1) =
  2*(u-1)*(u+v+1) := by grind

theorem prod_nonzero {K : Type} [Field K] (a b : K)
    (ha : a≠0) (hb : b≠0) : a*b≠0 := by
  intro h
  have ha' := Field.mul_inv_cancel ha
  have hb' := Field.mul_inv_cancel hb
  have hp : (a*b)*(a⁻¹*b⁻¹)=1 := by grind
  grind

theorem rank_two {K : Type} [Field K] (u v : K)
    (hu : u≠0) (hu' : u≠1) (h2 : (2:K)≠0) :
    -2*u*(u+v-1) ≠ 0 ∨ 2*(u-1)*(u+v+1) ≠ 0 := by
  by_cases h : u+v-1 = 0
  · right
    have hv : u+v+1 ≠ 0 := by grind
    have hd : u-1 ≠ 0 := by grind
    exact prod_nonzero _ _ (prod_nonzero _ _ h2 hd) hv
  · left
    have hn : (-2:K) ≠ 0 := by grind
    exact prod_nonzero _ _ (prod_nonzero _ _ hn hu) h

theorem kernel_line1 {K : Type} [Field K] (u v : K) :
  (u*v+2*u+v*v+v)*v*v+(u*v-v*v-v)+(-u*v-v*v+v)*(v+1)*(v+1)=0 := by grind

theorem kernel_line2 {K : Type} [Field K] (u v : K) :
  (u+v+1)*v*v+(2*u*v+u-v-1)+(-u-v+1)*(v+1)*(v+1)=0 := by grind

theorem kernel_line3 {K : Type} [Field K] (u v : K) :
  (u*v+u+v*v+2*v+1)*v*v+(-u*v-u+v*v+2*v+1)+(-u*v+u-v*v-1)*(v+1)*(v+1)=0 := by grind

theorem impossible_heron {K : Type} [Field K] (X Y Z v : K)
    (hX : X=v*v*Y) (hZ : Z=(v+1)*(v+1)*Y) : H X Y Z=0 := by
  rw [hX,hZ]
  unfold H
  grind

theorem repeated_split {K : Type} [Field K] (z c : K)
    (h : (1-z*z+c*c)*(c*c-z*z)=0) :
    z*z-c*c=0 ∨ z*z-c*c=1 := by
  by_cases h' : c*c-z*z=0
  · left; grind
  · right; grind

theorem zero_amplitude {K : Type} [Field K] (z : K)
    (h : z*z=0 ∨ z*z=1) : z=0 ∨ z=1 ∨ z= -1 := by
  rcases h with h | h
  · left; grind
  · right
    have h' : (z-1)*(z+1)=0 := by grind
    grind

#print axioms reduce_one
#print axioms reduce_two
#print axioms reduce_three
#print axioms minor01
#print axioms minor12
#print axioms prod_nonzero
#print axioms rank_two
#print axioms kernel_line1
#print axioms kernel_line2
#print axioms kernel_line3
#print axioms impossible_heron
#print axioms repeated_split
#print axioms zero_amplitude
end MeanStar78
