import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace AlignedRepeat74

theorem cancel_two {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 2*x=0) : x=0 := by
  have hI := Field.mul_inv_cancel hchar
  grind

theorem cancel_four {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 4*x=0) : x=0 := by
  have h' : 2*(2*x)=0 := by grind
  exact cancel_two hchar x (cancel_two hchar (2*x) h')

theorem cancel_eight {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 8*x=0) : x=0 := by
  have h' : 2*(4*x)=0 := by grind
  exact cancel_four hchar x (cancel_two hchar (4*x) h')

theorem even_cross_table {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 : K)
    (h0 : f0 = 1)
    (h1 : f4 + f5 + f7 + f8 = 1)
    (h2 : f4 - f5 - f7 + f8 = 1)
    (h3 : f4 - f5 + f7 - f8 = 1)
    (h4 : f4 + f5 - f7 - f8 = 1)
    (h5 : f10 + f11 + f19 + f20 = 1)
    (h6 : f10 - f11 + f19 - f20 = 1)
    (h7 : f12 + f15 + f21 + f24 = 1)
    (h8 : f12 - f15 + f21 - f24 = 1)
    (h9 : f10 - f11 - f19 + f20 = 1)
    (h10 : f10 + f11 - f19 - f20 = 1)
    (h11 : f12 + f15 - f21 - f24 = 1)
    (h12 : f12 - f15 - f21 + f24 = 1)
    (h13 : 2 * f0 + 2 * f13 + 2 * f17 + 2 * f23 + 2 * f25 = 2)
    (h14 : 2 * f0 + 2 * f13 - 2 * f17 - 2 * f23 + 2 * f25 = 2)
    (h15 : 2 * f1 + 2 * f12 + 2 * f24 = 2)
    (h16 : 2 * f0 + 2 * f13 - 2 * f17 + 2 * f23 - 2 * f25 = 2)
    (h17 : 2 * f0 + 2 * f13 + 2 * f17 - 2 * f23 - 2 * f25 = 2)
    (h18 : 2 * f1 + 2 * f12 - 2 * f24 = 2)
    (h19 : 2 * f10 + 2 * f20 + 2 * f3 = 2)
    (h20 : 2 * f10 - 2 * f20 + 2 * f3 = 2)
    (h21 : 2 * f4 + 2 * f8 + 2 * f9 = 2)
    (h22 : 2 * f4 - 2 * f8 + 2 * f9 = 2)
    : f0 = 1 ∧
      f1 = 0 ∧
      f3 = 0 ∧
      f4 = 1 ∧
      f5 = 0 ∧
      f7 = 0 ∧
      f8 = 0 ∧
      f9 = 0 ∧
      f10 = 1 ∧
      f11 = 0 ∧
      f12 = 1 ∧
      f13 = 0 ∧
      f15 = 0 ∧
      f17 = 0 ∧
      f19 = 0 ∧
      f20 = 0 ∧
      f21 = 0 ∧
      f23 = 0 ∧
      f24 = 0 ∧
      f25 = 0 := by
  have hn4 : (4:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(2:K)=0 := by grind
    exact hchar (cancel_two hchar 2 hh)
  have hn8 : (8:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(4:K)=0 := by grind
    exact hn4 (cancel_two hchar 4 hh)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem odd_cross_table {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 : K)
    (h0 : f1 + f2 = 1)
    (h1 : f1 - f2 = 1)
    (h2 : f3 + f6 = 1)
    (h3 : f3 - f6 = 1)
    (h4 : f18 + f9 = 1)
    (h5 : f13 + f14 + f16 + f17 + f22 + f23 + f25 + f26 = 1)
    (h6 : f13 - f14 - f16 + f17 + f22 - f23 - f25 + f26 = 1)
    (h7 : -f18 + f9 = 1)
    (h8 : f13 - f14 + f16 - f17 - f22 + f23 - f25 + f26 = 1)
    (h9 : f13 + f14 - f16 - f17 - f22 - f23 + f25 + f26 = 1)
    (h10 : 2 * f1 + 2 * f12 + 2 * f24 = 2)
    (h11 : 2 * f0 + 2 * f13 + 2 * f17 + 2 * f23 + 2 * f25 = 2)
    (h12 : 2 * f0 + 2 * f13 - 2 * f17 - 2 * f23 + 2 * f25 = 2)
    (h13 : 2 * f1 + 2 * f12 - 2 * f24 = 2)
    (h14 : 2 * f0 + 2 * f13 - 2 * f17 + 2 * f23 - 2 * f25 = 2)
    (h15 : 2 * f0 + 2 * f13 + 2 * f17 - 2 * f23 - 2 * f25 = 2)
    (h16 : 2 * f4 + 2 * f8 + 2 * f9 = 2)
    (h17 : 2 * f4 - 2 * f8 + 2 * f9 = 2)
    (h18 : 2 * f10 + 2 * f20 + 2 * f3 = 2)
    (h19 : 2 * f10 - 2 * f20 + 2 * f3 = 2)
    : f0 = f26 ∧
      f1 = 1 ∧
      f2 = 0 ∧
      f3 = 1 ∧
      f4 = 0 ∧
      f6 = 0 ∧
      f8 = 0 ∧
      f9 = 1 ∧
      f10 = 0 ∧
      f12 = 0 ∧
      f13 = 1 - f26 ∧
      f14 = 0 ∧
      f16 = 0 ∧
      f17 = 0 ∧
      f18 = 0 ∧
      f20 = 0 ∧
      f22 = 0 ∧
      f23 = 0 ∧
      f24 = 0 ∧
      f25 = 0 := by
  have hn4 : (4:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(2:K)=0 := by grind
    exact hchar (cancel_two hchar 2 hh)
  have hn8 : (8:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(4:K)=0 := by grind
    exact hn4 (cancel_two hchar 4 hh)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind


theorem binary_determinant {K : Type} [Field K]
    (t x y z w d : K) (hd : d ≠ 0)
    (hdet : d = x*w-y*z) (hy : y=(1-t)*z) (hw : x=t*y+w)
    (h1 : -y+d*y=d) (h2 : w+d*y=d) (h3 : -y+d*x=d) : False := by
  have hy0 : y ≠ 0 := by grind
  have hxy : x=y := by
    have hz : d*(x-y)=0 := by grind
    have hi := Field.mul_inv_cancel hd
    grind
  have hwn : w= -y := by grind
  have ht : t=2 := by
    have hh : (t-2)*y=0 := by grind
    have hi := Field.mul_inv_cancel hy0
    grind
  grind

theorem cyclic_q {K : Type} [Field K]
    (u v t x y : K)
    (h : u*x+v*y=1) (h1 : u*(v*x+t*y)=v) (h2 : v*(t*x+u*y)=u) :
    (u*t-v*v)*y=0 ∧ (v*t-u*u)*x=0 := by
  constructor <;> grind

-- The cyclic triple expansion has the following factorization.
theorem cyclic_cube {K : Type} [Field K] (u v t : K) :
    t*v*v*v - 3*u*v*v*u + 3*u*u*v*v - t*u*u*u = t*(v*v*v-u*u*u) := by grind

-- The two sign equations for a repeated coset and its mate.
theorem repeat_pair_covectors {K : Type} [Field K]
    (hchar : (2:K) ≠ 0) (qa qm qw ra rm rw pa pm pw sa sm sw : K)
    (h0 : qa+pm+pw=1) (h1 : qa+pm-pw=1)
    (h2 : qm+qw+pa=1) (h3 : qm-qw+pa=1)
    (h4 : ra=sm+sw) (h5 : ra= -sm+sw)
    (h6 : rm+rw=sa) (h7 : rm-rw= -sa) :
    qw=0 ∧ pw=0 ∧ qa+pm=1 ∧ qm+pa=1 ∧ rm=0 ∧ sm=0 ∧ ra=sw ∧ rw=sa := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem even_pair_zero {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (ra rw sa sw : K) (h1 : ra=sw) (h2 : rw=sa)
    (h3 : ra= -sw) (h4 : rw= -sa) : ra=0 ∧ rw=0 ∧ sa=0 ∧ sw=0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

#print axioms cancel_two
#print axioms cancel_four
#print axioms cancel_eight
#print axioms even_cross_table
#print axioms odd_cross_table
#print axioms binary_determinant
#print axioms cyclic_q
#print axioms cyclic_cube
#print axioms repeat_pair_covectors
#print axioms even_pair_zero
end AlignedRepeat74
