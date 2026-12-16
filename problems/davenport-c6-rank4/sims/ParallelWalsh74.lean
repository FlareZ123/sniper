import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace ParallelWalsh74

private theorem cancel_two {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (x : K) (h : 2*x=0) : x=0 := by
  have i2 := Field.mul_inv_cancel h2
  grind

-- Nonzero unequal-up-to-sign Walsh modes yield nonzero unequal-square coset scales.
theorem scales {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (l : K) (hl : l ≠ 0) (hp : l ≠ 1) (hm : l ≠ -1) :
    1+l ≠ 0 ∧ 1-l ≠ 0 ∧ (1+l)*(1+l) ≠ (1-l)*(1-l) := by
  have i2 := Field.mul_inv_cancel h2
  have il := Field.mul_inv_cancel hl
  refine ⟨?_, ?_, ?_⟩
  · grind
  · grind
  · intro h
    have hz : (2:K)*(2*l)=0 := by grind
    exact hl (cancel_two h2 l (cancel_two h2 (2*l) hz))

-- G4 sign equations in the two transverse directions.
theorem transverse_zero {K : Type} [Field K] (a b x y : K)
    (hab : a*a ≠ b*b) (h1 : a*x+b*y=0) (h2 : b*x+a*y=0) :
    x=0 ∧ y=0 := by
  have hi := Field.mul_inv_cancel (show a*a-b*b ≠ 0 by grind)
  have hx : (a*a-b*b)*x=0 := by grind
  have hy : (a*a-b*b)*y=0 := by grind
  grind

-- Coefficient extraction for G2/G3 in the physical cosets.
theorem four_signs {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (u v w z c : K)
    (h00 : u+v+w+z=c) (h01 : u+v-w-z=c)
    (h10 : u-v+w-z=c) (h11 : u-v-w+z=c) :
    u=c ∧ v=0 ∧ w=0 ∧ z=0 := by
  have i2 := Field.mul_inv_cancel h2
  have hu : (2:K)*(2*(u-c))=0 := by grind
  have hv : (2:K)*(2*v)=0 := by grind
  have hw : (2:K)*(2*w)=0 := by grind
  have hz : (2:K)*(2*z)=0 := by grind
  have hu' : 2*(u-c)=0 := by grind
  have hv' : 2*v=0 := by grind
  have hw' : 2*w=0 := by grind
  have hz' : 2*z=0 := by grind
  grind

theorem mismatch {K : Type} [Field K] (a m d u v x y : K)
    (h1 : u+a*d=1) (h2 : v+a*m=0) (h3 : x+u=1) (h4 : y+v=0) :
    x=a*d ∧ y=a*m := by grind

-- Solving the transverse difference identities for a rank-one off block.
theorem offblock_g4 {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (a u v p q : K)
    (h1 : u+v=a*(p+q)) (h2' : -u+v=a*(p-q)) :
    u=a*q ∧ v=a*p := by
  have i2 := Field.mul_inv_cancel h2
  grind

theorem offblock_g4_other {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (a u v p q : K)
    (h1 : u+v=a*(p+q)) (h2' : -u+v=a*(-p+q)) :
    u=a*p ∧ v=a*q := by
  have i2 := Field.mul_inv_cancel h2
  grind

-- Dependent same-coset factors are sign-related if the opposite block is nonzero.
theorem swap_proportional {K : Type} [Field K] (a p q k : K)
    (ha : a ≠ 0) (hp : p ≠ 0) (hq : q ≠ 0)
    (h : a*p*q=k*a*(k*p)*q) : k*k=1 := by
  have hi := Field.mul_inv_cancel (show a*p*q ≠ 0 by grind)
  have h' : (k*k-1)*(a*p*q)=0 := by grind
  grind

-- Rank-one factors must have disjoint center supports at each matched pair.
theorem rank_one_support {K : Type} [Field K] (a k p q : K)
    (h1 : k*p=1-a*p) (h2 : k*q= -a*q) : p ≠ 0 ∧ q=0 := by
  have hp : (k+a)*p=1 := by grind
  have hk : k+a ≠ 0 := by grind
  have hi := Field.mul_inv_cancel hk
  have hq : (k+a)*q=0 := by grind
  grind

-- Matched dependent groups with signs are incompatible with the good triple.
theorem matched_signs {K : Type} [Field K] (a b c k l : K)
    (hk : k*k=1) (hl : l*l=1)
    (h : k*l*(1-a*(l*c)*(k*b))= -a*b*c) : False := by
  have h' : k*l=0 := by grind
  grind

-- The zero-support cases of the same matched-dependence equation.
theorem matched_zero {K : Type} [Field K] (a b c k l : K)
    (hk : k ≠ 0) (hl : l ≠ 0) (hz : b*c=0)
    (h : k*l*(1-a*(l*c)*(k*b))= -a*b*c) : False := by
  have h' : k*l=0 := by grind
  grind

-- The complementary checkerboard forces all projections nonzero.
theorem checkerboard_support {K : Type} [Field K] (a b p k l m n : K)
    (hk : k ≠ 0) (hl : l ≠ 0)
    (h : k*l*(1-a*m*n*p)=b*p) : p ≠ 0 := by grind

-- The final matched-difference identity contradicts unequal-square coset scales.
theorem checkerboard_final {K : Type} [Field K] (a b p q k l m : K)
    (hp : p ≠ 0) (hq : q ≠ 0)
    (hk : k*k=1) (hl : l*l=1) (hm : m*m=1)
    (hab : a*a ≠ b*b)
    (h : k*l*(b*m*k*p*q)= -a*p*q) : False := by
  have hi := Field.mul_inv_cancel (show p*q ≠ 0 by grind)
  have h' : (b*l*m+a)*(p*q)=0 := by grind
  have h'' : b*l*m= -a := by grind
  have hh : (b*l*m)*(b*l*m)=a*a := by grind
  grind

#print axioms scales
#print axioms transverse_zero
#print axioms four_signs
#print axioms mismatch
#print axioms offblock_g4
#print axioms offblock_g4_other
#print axioms swap_proportional
#print axioms rank_one_support
#print axioms matched_signs
#print axioms matched_zero
#print axioms checkerboard_support
#print axioms checkerboard_final
end ParallelWalsh74
