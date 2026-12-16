import Std

/-! Scalar/algebraic bridges for the one anisotropic row lemma and two-zero
slope theorem. The paper supplies the finite-field interpolation, trace,
geometry, and Fourier arguments. No finite geometry library is assumed. -/
namespace ModelIITwoZero30
open Lean.Grind

section Field
variable {F : Type} [Field F]
variable (char2 : ∀ x : F, x+x=0)
include char2

/-- The cross numerator in the conjugate-pair Lagrange calculation. -/
theorem conjugate_cross (r x y : F) :
    (r+y)*(r+1+x)+(r+x)*(r+1+y)=x+y := by
  have h0 := char2 (r*r)
  have h1 := char2 r
  have h2 := char2 (r*x)
  have h3 := char2 (r*y)
  have h4 := char2 (x*y)
  grind

/-- The two prefactors at y and y+1 differ by x(x+1). -/
theorem prefactor_delta (x y : F) :
    x*y*(x+y)+x*(y+1)*(x+y+1)=x*(x+1) := by
  have h0 := char2 (x*x*y)
  have h1 := char2 (x*y*y)
  have h2 := char2 (x*y)
  grind

/-- For conjugates alpha,alpha+1, the product of shifted denominators
is c+x²+x, where c=alpha(alpha+1). -/
theorem conjugate_denominator (r x c : F) (hc : r*(r+1)=c) :
    (r+x)*(r+1+x)=c+x*x+x := by
  have h := char2 (r*x)
  grind

omit char2

private theorem cancel_right (k a b : F) (hk : k≠0)
    (h : a*k=b*k) : a=b := by
  have h' : k*a=k*b := by grind
  have e := congrArg (fun t : F => k⁻¹*t) h'
  simpa only [← Semiring.mul_assoc, Field.inv_mul_cancel hk, Semiring.one_mul] using e

/-- Distinct nonzero prefactors cannot both multiply a nonzero common
factor into the two-element prime field. -/
theorem binary_prefactors (a b k : F) (ha : a≠0) (hb : b≠0)
    (hne : a≠b) (h1 : a*k=0 ∨ a*k=1)
    (h2 : b*k=0 ∨ b*k=1) : k=0 := by
  by_cases hk : k=0
  · exact hk
  · exfalso
    rcases h1 with h1|h1
    · have e : a*k=0*k := by simpa only [Semiring.zero_mul] using h1
      exact ha (cancel_right k a 0 hk e)
    rcases h2 with h2|h2
    · have e : b*k=0*k := by simpa only [Semiring.zero_mul] using h2
      exact hb (cancel_right k b 0 hk e)
    exact hne (cancel_right k a b hk (h1.trans h2.symm))

/-- If an affine F-linear function takes binary values on three distinct
points, its slope is zero. This is the interpolation end step. -/
theorem affine_binary_three (a b x y z : F)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z)
    (hx : a*x+b=0 ∨ a*x+b=1)
    (hy : a*y+b=0 ∨ a*y+b=1)
    (hz : a*z+b=0 ∨ a*z+b=1) : a=0 := by
  by_cases ha : a=0
  · exact ha
  · exfalso
    have cancel (u v : F) (h : a*u+b=a*v+b) : u=v := by
      have e : u*a=v*a := by grind
      exact cancel_right a u v ha e
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> rcases hz with hz|hz <;>
      first | exact hxy (cancel x y (hx.trans hy.symm)) |
        exact hxz (cancel x z (hx.trans hz.symm)) |
        exact hyz (cancel y z (hy.trans hz.symm))
end Field

/-- An equal-color special edge of weight three exceeds the capacity
of a full-split normal already containing m parity-one directions. -/
theorem capacity_special (m ordinary : Nat) (h : ordinary+1=m)
    (cap : ordinary+3≤m) : False := by omega

/-- A color class of size m among m disjoint pairs, with no pair doubly
occupied, meets every pair once. -/
theorem pair_balance (m empty single double : Nat)
    (hp : empty+single+double=m) (hc : single+2*double=m)
    (hd : double=0) : empty=0 ∧ single=m := by omega

/-- Global mass kills the anisotropic-zero alternative. -/
theorem zero_anisotropic_mass (m totalA totalC Ad ordinaryA ordinaryC : Nat)
    (hm : m>0) (hEq : totalA=totalC)
    (hA : totalA=ordinaryA+2*m+Ad)
    (hC : totalC=ordinaryC+m) (hOrd : ordinaryC≤ordinaryA) : False := by omega

/-- In the anisotropic-one alternative the four special row corrections
cancel, forcing all nonnegative ordinary deficits to vanish in aggregate. -/
theorem one_anisotropic_mass (m totalA totalC ordinaryA ordinaryC : Nat)
    (hEq : totalA=totalC) (hA : totalA=ordinaryA+2*m)
    (hC : totalC=ordinaryC+2*m) : ordinaryA=ordinaryC := by omega

/-- Normalized integer squares in the even-extension-degree case. The
analytic argument removes a common power-of-two square. -/
theorem even_square_cases (n w : Nat) (hn : n≤4)
    (hw : w≤2) (h : w*w=2*(4-n)) : n=2 ∨ n=4 := by
  have cases : w=0 ∨ w=1 ∨ w=2 := by omega
  rcases cases with hw0|hw1|hw2
  · rw [hw0] at h; omega
  · rw [hw1] at h; omega
  · rw [hw2] at h; omega

#print axioms conjugate_cross
#print axioms prefactor_delta
#print axioms conjugate_denominator
#print axioms binary_prefactors
#print axioms affine_binary_three
#print axioms capacity_special
#print axioms pair_balance
#print axioms zero_anisotropic_mass
#print axioms one_anisotropic_mass
#print axioms even_square_cases
end ModelIITwoZero30
