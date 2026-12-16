import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace TwoRepeat74

theorem cancel_two {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 2*x=0) : x=0 := by
  have hI := Field.mul_inv_cancel hchar
  grind

theorem aligned_cross {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f30 f31 f32 f33 f34 f35 : K)
    (h0 : f0 + f2 = 1)
    (h1 : f0 - f2 = 1)
    (h2 : f11 + f5 + f7 + f9 = 1)
    (h3 : f11 + f5 - f7 - f9 = 1)
    (h4 : -f11 + f5 - f7 + f9 = 1)
    (h5 : -f11 + f5 + f7 - f9 = 1)
    (h6 : f13 + f15 + f25 + f27 = 1)
    (h7 : f13 - f15 + f25 - f27 = 1)
    (h8 : f16 + f18 + f20 + f22 + f28 + f30 + f32 + f34 = 1)
    (h9 : f16 - f18 - f20 + f22 + f28 - f30 - f32 + f34 = 1)
    (h10 : f13 - f15 - f25 + f27 = 1)
    (h11 : f13 + f15 - f25 - f27 = 1)
    (h12 : f16 - f18 + f20 - f22 - f28 + f30 - f32 + f34 = 1)
    (h13 : f16 + f18 - f20 - f22 - f28 - f30 + f32 + f34 = 1)
    (h14 : 2 * f0 + 2 * f17 + 2 * f23 + 2 * f31 + 2 * f33 = 2)
    (h15 : 2 * f0 + 2 * f17 - 2 * f23 - 2 * f31 + 2 * f33 = 2)
    (h16 : 2 * f1 + 2 * f16 + 2 * f22 + 2 * f30 + 2 * f32 = 2)
    (h17 : 2 * f1 + 2 * f16 - 2 * f22 - 2 * f30 + 2 * f32 = 2)
    (h18 : 2 * f0 + 2 * f17 - 2 * f23 + 2 * f31 - 2 * f33 = 2)
    (h19 : 2 * f0 + 2 * f17 + 2 * f23 - 2 * f31 - 2 * f33 = 2)
    (h20 : 2 * f1 + 2 * f16 - 2 * f22 + 2 * f30 - 2 * f32 = 2)
    (h21 : 2 * f1 + 2 * f16 + 2 * f22 - 2 * f30 - 2 * f32 = 2)
    (h22 : 2 * f10 + 2 * f13 + 2 * f27 + 2 * f4 = 2)
    (h23 : -2 * f10 + 2 * f13 - 2 * f27 + 2 * f4 = 2)
    (h24 : 2 * f11 + 2 * f12 + 2 * f26 + 2 * f5 = 2)
    (h25 : -2 * f11 + 2 * f12 - 2 * f26 + 2 * f5 = 2)
    (h26 : -2 * f10 + 2 * f13 + 2 * f27 + 2 * f4 = 2)
    (h27 : 2 * f10 + 2 * f13 - 2 * f27 + 2 * f4 = 2)
    (h28 : -2 * f11 + 2 * f12 + 2 * f26 + 2 * f5 = 2)
    (h29 : 2 * f11 + 2 * f12 - 2 * f26 + 2 * f5 = 2)
    : f0 = 1 ∧
      f1 = f34 ∧
      f2 = 0 ∧
      f4 = 0 ∧
      f5 = 1 ∧
      f7 = 0 ∧
      f9 = 0 ∧
      f10 = 0 ∧
      f11 = 0 ∧
      f12 = 0 ∧
      f13 = 1 ∧
      f15 = 0 ∧
      f16 = 1 - f34 ∧
      f17 = 0 ∧
      f18 = 0 ∧
      f20 = 0 ∧
      f22 = 0 ∧
      f23 = 0 ∧
      f25 = 0 ∧
      f26 = 0 ∧
      f27 = 0 ∧
      f28 = 0 ∧
      f30 = 0 ∧
      f31 = 0 ∧
      f32 = 0 ∧
      f33 = 0 := by
  have hn4 : (4:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(2:K)=0 := by grind
    exact hchar (cancel_two hchar 2 hh)
  have hn8 : (8:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(4:K)=0 := by grind
    exact hn4 (cancel_two hchar 4 hh)
  have hn16 : (16:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(8:K)=0 := by grind
    exact hn8 (cancel_two hchar 8 hh)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
theorem misaligned_cross {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f30 f31 f32 f33 f34 f35 : K)
    (h0 : f0 + f1 + f2 + f3 = 1)
    (h1 : f10 - f11 + f4 - f5 + f6 - f7 + f8 - f9 = 1)
    (h2 : f0 + f1 - f2 - f3 = 1)
    (h3 : f10 - f11 + f4 - f5 - f6 + f7 - f8 + f9 = 1)
    (h4 : f0 - f1 + f2 - f3 = 1)
    (h5 : f10 + f11 + f4 + f5 + f6 + f7 + f8 + f9 = 1)
    (h6 : f0 - f1 - f2 + f3 = 1)
    (h7 : f10 + f11 + f4 + f5 - f6 - f7 - f8 - f9 = 1)
    (h8 : f12 + f13 - f14 - f15 + f24 + f25 - f26 - f27 = 1)
    (h9 : f16 - f17 - f18 + f19 + f20 - f21 - f22 + f23 + f28 - f29 - f30 + f31 + f32 - f33 - f34 + f35 = 1)
    (h10 : f12 + f13 + f14 + f15 + f24 + f25 + f26 + f27 = 1)
    (h11 : f16 - f17 + f18 - f19 - f20 + f21 - f22 + f23 + f28 - f29 + f30 - f31 - f32 + f33 - f34 + f35 = 1)
    (h12 : f12 - f13 - f14 + f15 - f24 + f25 + f26 - f27 = 1)
    (h13 : f16 + f17 - f18 - f19 + f20 + f21 - f22 - f23 - f28 - f29 + f30 + f31 - f32 - f33 + f34 + f35 = 1)
    (h14 : f12 - f13 + f14 - f15 - f24 + f25 - f26 + f27 = 1)
    (h15 : f16 + f17 + f18 + f19 - f20 - f21 - f22 - f23 - f28 - f29 - f30 - f31 + f32 + f33 + f34 + f35 = 1)
    (h16 : f0 + f1 + f10 - f11 + f12 + f13 - f14 - f15 + f16 - f17 - f18 + f19 + f2 - f20 + f21 + f22 - f23 + f24 + f25 - f26 - f27 - f28 + f29 + f3 + f30 - f31 + f32 - f33 - f34 + f35 + f4 - f5 + f6 - f7 + f8 - f9 = 2)
    (h17 : f0 - f1 + f10 + f11 + f12 - f13 - f14 + f15 + f16 + f17 - f18 - f19 + f2 - f20 - f21 + f22 + f23 + f24 - f25 - f26 + f27 - f28 - f29 - f3 + f30 + f31 + f32 + f33 - f34 - f35 + f4 + f5 + f6 + f7 + f8 + f9 = 2)
    (h18 : f0 + f1 - f10 + f11 + f12 + f13 + f14 + f15 + f16 - f17 + f18 - f19 - f2 - f20 + f21 - f22 + f23 + f24 + f25 + f26 + f27 - f28 + f29 - f3 - f30 + f31 + f32 - f33 + f34 - f35 + f4 - f5 - f6 + f7 + f8 - f9 = 2)
    (h19 : f0 - f1 - f10 - f11 + f12 - f13 + f14 - f15 + f16 + f17 + f18 + f19 - f2 - f20 - f21 - f22 - f23 + f24 - f25 + f26 - f27 - f28 - f29 + f3 - f30 - f31 + f32 + f33 + f34 + f35 + f4 + f5 - f6 - f7 + f8 + f9 = 2)
    (h20 : f0 - f1 + f10 + f11 + f12 - f13 - f14 + f15 + f16 + f17 - f18 - f19 + f2 - f20 - f21 + f22 + f23 - f24 + f25 + f26 - f27 + f28 + f29 - f3 - f30 - f31 - f32 - f33 + f34 + f35 + f4 + f5 + f6 + f7 + f8 + f9 = 2)
    (h21 : f0 + f1 + f10 - f11 + f12 + f13 - f14 - f15 + f16 - f17 - f18 + f19 + f2 - f20 + f21 + f22 - f23 - f24 - f25 + f26 + f27 + f28 - f29 + f3 - f30 + f31 - f32 + f33 + f34 - f35 + f4 - f5 + f6 - f7 + f8 - f9 = 2)
    (h22 : f0 - f1 - f10 - f11 + f12 - f13 + f14 - f15 + f16 + f17 + f18 + f19 - f2 - f20 - f21 - f22 - f23 - f24 + f25 - f26 + f27 + f28 + f29 + f3 + f30 + f31 - f32 - f33 - f34 - f35 + f4 + f5 - f6 - f7 + f8 + f9 = 2)
    (h23 : f0 + f1 - f10 + f11 + f12 + f13 + f14 + f15 + f16 - f17 + f18 - f19 - f2 - f20 + f21 - f22 + f23 - f24 - f25 - f26 - f27 + f28 - f29 - f3 + f30 - f31 - f32 + f33 - f34 + f35 + f4 - f5 - f6 + f7 + f8 - f9 = 2)
    (h24 : f0 + f1 - f10 + f11 + f12 + f13 - f14 - f15 + f16 - f17 - f18 + f19 + f2 + f20 - f21 - f22 + f23 + f24 + f25 - f26 - f27 - f28 + f29 + f3 + f30 - f31 - f32 + f33 + f34 - f35 + f4 - f5 + f6 - f7 - f8 + f9 = 2)
    (h25 : f0 - f1 - f10 - f11 + f12 - f13 - f14 + f15 + f16 + f17 - f18 - f19 + f2 + f20 + f21 - f22 - f23 + f24 - f25 - f26 + f27 - f28 - f29 - f3 + f30 + f31 - f32 - f33 + f34 + f35 + f4 + f5 + f6 + f7 - f8 - f9 = 2)
    (h26 : f0 + f1 + f10 - f11 + f12 + f13 + f14 + f15 + f16 - f17 + f18 - f19 - f2 + f20 - f21 + f22 - f23 + f24 + f25 + f26 + f27 - f28 + f29 - f3 - f30 + f31 - f32 + f33 - f34 + f35 + f4 - f5 - f6 + f7 - f8 + f9 = 2)
    (h27 : f0 - f1 + f10 + f11 + f12 - f13 + f14 - f15 + f16 + f17 + f18 + f19 - f2 + f20 + f21 + f22 + f23 + f24 - f25 + f26 - f27 - f28 - f29 + f3 - f30 - f31 - f32 - f33 - f34 - f35 + f4 + f5 - f6 - f7 - f8 - f9 = 2)
    (h28 : f0 - f1 - f10 - f11 + f12 - f13 - f14 + f15 + f16 + f17 - f18 - f19 + f2 + f20 + f21 - f22 - f23 - f24 + f25 + f26 - f27 + f28 + f29 - f3 - f30 - f31 + f32 + f33 - f34 - f35 + f4 + f5 + f6 + f7 - f8 - f9 = 2)
    (h29 : f0 + f1 - f10 + f11 + f12 + f13 - f14 - f15 + f16 - f17 - f18 + f19 + f2 + f20 - f21 - f22 + f23 - f24 - f25 + f26 + f27 + f28 - f29 + f3 - f30 + f31 + f32 - f33 - f34 + f35 + f4 - f5 + f6 - f7 - f8 + f9 = 2)
    (h30 : f0 - f1 + f10 + f11 + f12 - f13 + f14 - f15 + f16 + f17 + f18 + f19 - f2 + f20 + f21 + f22 + f23 - f24 + f25 - f26 + f27 + f28 + f29 + f3 + f30 + f31 + f32 + f33 + f34 + f35 + f4 + f5 - f6 - f7 - f8 - f9 = 2)
    (h31 : f0 + f1 + f10 - f11 + f12 + f13 + f14 + f15 + f16 - f17 + f18 - f19 - f2 + f20 - f21 + f22 - f23 - f24 - f25 - f26 - f27 + f28 - f29 - f3 + f30 - f31 + f32 - f33 + f34 - f35 + f4 - f5 - f6 + f7 - f8 + f9 = 2)
    : f0 = 1 ∧
      f1 = 0 ∧
      f2 = 0 ∧
      f3 = 0 ∧
      f4 = -f29 ∧
      f5 = -f28 ∧
      f6 = f31 ∧
      f7 = f30 ∧
      f8 = -f31 ∧
      f9 = -f30 ∧
      f10 = f29 + 1 ∧
      f11 = f28 ∧
      f12 = f29 + 1 ∧
      f13 = -f28 ∧
      f14 = f31 ∧
      f15 = -f30 ∧
      f16 = 0 ∧
      f17 = 0 ∧
      f18 = 0 ∧
      f19 = 0 ∧
      f20 = -f31 ∧
      f21 = -f30 ∧
      f22 = -f29 - 1 ∧
      f23 = -f28 ∧
      f24 = f28 ∧
      f25 = -f29 ∧
      f26 = f30 ∧
      f27 = -f31 ∧
      f32 = 0 ∧
      f33 = 0 ∧
      f34 = 0 ∧
      f35 = 0 := by
  have hn4 : (4:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(2:K)=0 := by grind
    exact hchar (cancel_two hchar 2 hh)
  have hn8 : (8:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(4:K)=0 := by grind
    exact hn4 (cancel_two hchar 4 hh)
  have hn16 : (16:K) ≠ 0 := by
    intro h
    have hh : (2:K)*(8:K)=0 := by grind
    exact hn8 (cancel_two hchar 8 hh)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind


theorem misaligned_dependence {K : Type} [Field K]
    (P Q R S a b c : K) (hn : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0)
    (h1 : Q*a=0) (h2 : Q*b=0) (h3 : Q*c=0)
    (h4 : -P*a+S*b=0) (h5 : (R+1)*b+P*c=0) (h6 : R*a+S*c=0) :
    Q=0 ∧ P*S=0 := by
  constructor
  · by_cases hQ : Q=0
    · exact hQ
    · have hi := Field.mul_inv_cancel hQ
      grind
  · have hPa : P*a=0 := by grind
    by_cases hP : P=0
    · grind
    by_cases hS : S=0
    · grind
    have hi := Field.mul_inv_cancel hP
    have hj := Field.mul_inv_cancel hS
    grind

theorem aligned_difference_transport {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (rb rn rz Lb Ln Lz Mb Mn Mz : K)
    (h0 : rb=Ln+Lz) (h1 : rb= -Ln+Lz)
    (h2 : rn+rz=Lb) (h3 : rn-rz= -Lb)
    (h4 : -rb=Mn-Mz) (h5 : -rb= -Mn-Mz)
    (h6 : -rn-rz= -Mb) (h7 : -rn+rz=Mb) :
    rn=0 ∧ Lb=Mb ∧ Ln=Mn ∧ Lz=Mz ∧ Lb=rz ∧ Ln=0 ∧ Lz=rb := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem aligned_mean_transport {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (da dm dw q : K) (h0 : da+q=0) (h1 : da-q=0)
    (h2 : dm+dw=0) (h3 : dm-dw=0) :
    da=0 ∧ dm=0 ∧ dw=0 ∧ q=0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

theorem common_component {K : Type} [Field K] (x y z : K)
    (h0 : z*x*x*y=1) (h1 : z*y*y*x=1) : x=y := by
  have hz : z*x*y ≠ 0 := by grind
  have hi := Field.mul_inv_cancel hz
  grind

#print axioms cancel_two
#print axioms misaligned_dependence
#print axioms aligned_difference_transport
#print axioms aligned_mean_transport
#print axioms common_component
#print axioms aligned_cross
#print axioms misaligned_cross
end TwoRepeat74
