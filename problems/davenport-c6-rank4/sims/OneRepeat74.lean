import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace OneRepeat74

theorem cancel_two {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 2*x=0) : x=0 := by
  have hI := Field.mul_inv_cancel hchar
  grind

theorem one_repeat_cross {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f30 f31 f32 f33 f34 f35 f36 f37 f38 f39 f40 f41 f42 f43 f44 f45 f46 f47 : K)
    (h0 : f0 + f10 + f2 + f8 = 1)
    (h1 : f0 + f10 - f2 - f8 = 1)
    (h2 : f13 + f15 + f5 + f7 = 1)
    (h3 : -f13 + f15 + f5 - f7 = 1)
    (h4 : f0 - f10 - f2 + f8 = 1)
    (h5 : f0 - f10 + f2 - f8 = 1)
    (h6 : f13 - f15 + f5 - f7 = 1)
    (h7 : -f13 - f15 + f5 + f7 = 1)
    (h8 : f17 + f19 + f25 + f27 + f33 + f35 + f41 + f43 = 1)
    (h9 : f17 - f19 - f25 + f27 + f33 - f35 - f41 + f43 = 1)
    (h10 : f20 + f22 + f28 + f30 + f36 + f38 + f44 + f46 = 1)
    (h11 : f20 - f22 - f28 + f30 + f36 - f38 - f44 + f46 = 1)
    (h12 : f17 - f19 + f25 - f27 - f33 + f35 - f41 + f43 = 1)
    (h13 : f17 + f19 - f25 - f27 - f33 - f35 + f41 + f43 = 1)
    (h14 : f20 - f22 + f28 - f30 - f36 + f38 - f44 + f46 = 1)
    (h15 : f20 + f22 - f28 - f30 - f36 - f38 + f44 + f46 = 1)
    (h16 : 2 * f0 + 2 * f10 + 2 * f21 + 2 * f31 + 2 * f39 + 2 * f45 = 2)
    (h17 : 2 * f0 - 2 * f10 + 2 * f21 - 2 * f31 - 2 * f39 + 2 * f45 = 2)
    (h18 : 2 * f1 + 2 * f11 + 2 * f20 + 2 * f30 + 2 * f38 + 2 * f44 = 2)
    (h19 : 2 * f1 - 2 * f11 + 2 * f20 - 2 * f30 - 2 * f38 + 2 * f44 = 2)
    (h20 : 2 * f0 - 2 * f10 + 2 * f21 - 2 * f31 + 2 * f39 - 2 * f45 = 2)
    (h21 : 2 * f0 + 2 * f10 + 2 * f21 + 2 * f31 - 2 * f39 - 2 * f45 = 2)
    (h22 : 2 * f1 - 2 * f11 + 2 * f20 - 2 * f30 + 2 * f38 - 2 * f44 = 2)
    (h23 : 2 * f1 + 2 * f11 + 2 * f20 + 2 * f30 - 2 * f38 - 2 * f44 = 2)
    (h24 : 2 * f14 + 2 * f17 + 2 * f27 + 2 * f35 + 2 * f4 + 2 * f41 = 2)
    (h25 : -2 * f14 + 2 * f17 - 2 * f27 - 2 * f35 + 2 * f4 + 2 * f41 = 2)
    (h26 : 2 * f15 + 2 * f16 + 2 * f26 + 2 * f34 + 2 * f40 + 2 * f5 = 2)
    (h27 : -2 * f15 + 2 * f16 - 2 * f26 - 2 * f34 + 2 * f40 + 2 * f5 = 2)
    (h28 : -2 * f14 + 2 * f17 - 2 * f27 + 2 * f35 + 2 * f4 - 2 * f41 = 2)
    (h29 : 2 * f14 + 2 * f17 + 2 * f27 - 2 * f35 + 2 * f4 - 2 * f41 = 2)
    (h30 : -2 * f15 + 2 * f16 - 2 * f26 + 2 * f34 - 2 * f40 + 2 * f5 = 2)
    (h31 : 2 * f15 + 2 * f16 + 2 * f26 - 2 * f34 - 2 * f40 + 2 * f5 = 2)
    : f0 = 1 ∧
      f1 = f46 ∧
      f2 = 0 ∧
      f4 = f43 ∧
      f5 = 1 ∧
      f7 = 0 ∧
      f8 = 0 ∧
      f10 = 0 ∧
      f11 = f36 ∧
      f13 = 0 ∧
      f14 = f33 ∧
      f15 = 0 ∧
      f16 = 0 ∧
      f17 = 1 - f43 ∧
      f19 = 0 ∧
      f20 = 1 - f46 ∧
      f21 = 0 ∧
      f22 = 0 ∧
      f25 = 0 ∧
      f26 = 0 ∧
      f27 = -f33 ∧
      f28 = 0 ∧
      f30 = -f36 ∧
      f31 = 0 ∧
      f34 = 0 ∧
      f35 = 0 ∧
      f38 = 0 ∧
      f39 = 0 ∧
      f40 = 0 ∧
      f41 = 0 ∧
      f44 = 0 ∧
      f45 = 0 := by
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

theorem repeated_other_transport {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (q0 q1 q2 q3 r0 r1 r2 r3 P0 P1 P2 P3 S0 S1 S2 S3 U0 U1 U2 U3 V0 V1 V2 V3 : K)
    (h0 : P1 + P3 + S1 + S3 + q0 + q2 = 1)
    (h1 : -U1 - U3 - V1 - V3 + r0 + r2 = 0)
    (h2 : P1 - P3 + S1 - S3 + q0 - q2 = 1)
    (h3 : U1 - U3 + V1 - V3 + r0 - r2 = 0)
    (h4 : P0 + P2 + S0 + S2 + q1 + q3 = 1)
    (h5 : -U0 - U2 - V0 - V2 + r1 + r3 = 0)
    (h6 : P0 - P2 + S0 - S2 + q1 - q3 = 1)
    (h7 : U0 - U2 + V0 - V2 + r1 - r3 = 0)
    (h8 : P1 - P3 - S1 + S3 + q0 + q2 = 1)
    (h9 : U1 - U3 - V1 + V3 - r0 - r2 = 0)
    (h10 : P1 + P3 - S1 - S3 + q0 - q2 = 1)
    (h11 : -U1 - U3 + V1 + V3 - r0 + r2 = 0)
    (h12 : P0 - P2 - S0 + S2 + q1 + q3 = 1)
    (h13 : -U0 + U2 + V0 - V2 - r1 - r3 = 0)
    (h14 : P0 + P2 - S0 - S2 + q1 - q3 = 1)
    (h15 : U0 + U2 - V0 - V2 - r1 + r3 = 0)
    : q0 = 1 - P1 ∧
      q1 = 1 - P0 ∧
      q2 = -S3 ∧
      q3 = -S2 ∧
      r0 = V3 ∧
      r1 = U2 ∧
      r2 = U1 ∧
      r3 = V0 ∧
      P2 = 0 ∧
      P3 = 0 ∧
      S0 = 0 ∧
      S1 = 0 ∧
      U0 = 0 ∧
      U3 = 0 ∧
      V1 = 0 ∧
      V2 = 0 := by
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
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem other_other_transport {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (P0 P1 P2 S0 S1 S2 U0 U1 U2 V0 V1 V2 p0 p1 p2 s0 s1 s2 u0 u1 u2 v0 v1 v2 : K)
    (h0 : P0 + S0 + p1 + p2 + s1 + s2 = 1)
    (h1 : U0 + V0 - u1 - u2 - v1 - v2 = 0)
    (h2 : P0 + S0 + p1 - p2 + s1 - s2 = 1)
    (h3 : U0 + V0 + u1 - u2 + v1 - v2 = 0)
    (h4 : P1 + P2 + S1 + S2 + p0 + s0 = 1)
    (h5 : U1 + U2 + V1 + V2 - u0 - v0 = 0)
    (h6 : P1 - P2 + S1 - S2 + p0 + s0 = 1)
    (h7 : U1 - U2 + V1 - V2 + u0 + v0 = 0)
    (h8 : P0 - S0 + p1 - p2 - s1 + s2 = 1)
    (h9 : -U0 + V0 + u1 - u2 - v1 + v2 = 0)
    (h10 : P0 - S0 + p1 + p2 - s1 - s2 = 1)
    (h11 : -U0 + V0 - u1 - u2 + v1 + v2 = 0)
    (h12 : P1 + P2 - S1 - S2 + p0 - s0 = 1)
    (h13 : -U1 - U2 + V1 + V2 - u0 + v0 = 0)
    (h14 : P1 - P2 - S1 + S2 + p0 - s0 = 1)
    (h15 : -U1 + U2 + V1 - V2 + u0 - v0 = 0)
    : P0 = 1 - p1 ∧
      P1 = 1 - p0 ∧
      P2 = 0 ∧
      S0 = -s1 ∧
      S1 = -s0 ∧
      S2 = 0 ∧
      U0 = v2 ∧
      U1 = 0 ∧
      U2 = v0 ∧
      V0 = u2 ∧
      V1 = 0 ∧
      V2 = u0 ∧
      p2 = 0 ∧
      s2 = 0 ∧
      u1 = 0 ∧
      v1 = 0 := by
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
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem rank_one_scalars {K : Type} [Field K] (r s : K)
    (h : r*s=1) (hm : (1-r)*(1-s)=0) : r=1 ∧ s=1 := by
  by_cases hr : r=1
  · grind
  · have hs : s=1 := by grind
    grind

#print axioms cancel_two
#print axioms one_repeat_cross
#print axioms repeated_other_transport
#print axioms other_other_transport
#print axioms rank_one_scalars
end OneRepeat74
