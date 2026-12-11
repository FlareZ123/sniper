import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace TwoParallelograms74

theorem cancel_two {K : Type} [Field K] (hchar : (2:K) ≠ 0) (x : K)
    (h : 2*x=0) : x=0 := by
  have hI := Field.mul_inv_cancel hchar
  grind

theorem same_missing {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f30 f31 f32 f33 f34 f35 : K)
    (h0 : f0 = 1)
    (h1 : f5 = 0)
    (h2 : f10 = 0)
    (h3 : f13 = 0)
    (h4 : f16 = 0)
    (h5 : f23 = 0)
    (h6 : f26 = 0)
    (h7 : f31 = 0)
    (h8 : f32 = 0)
    (h9 : f0 + f17 + f34 = 2)
    (h10 : f1 + f16 + f35 = 0)
    (h11 : f19 + f2 + f32 = 0)
    (h12 : f18 + f3 + f33 = 0)
    (h13 : f13 + f4 = 0)
    (h14 : f12 + f5 = 0)
    (h15 : f15 + f6 = 0)
    (h16 : f14 + f7 = 0)
    (h17 : f26 + f8 = 0)
    (h18 : f27 + f9 = 0)
    (h19 : f10 + f24 = 0)
    (h20 : f11 + f25 = 0)
    (h21 : f21 + f30 = 0)
    (h22 : f20 + f31 = 0)
    (h23 : f23 + f28 = 0)
    (h24 : f22 + f29 = 0)
    : f0 = 1 ∧
      f1 = -f35 ∧
      f2 = -f19 ∧
      f3 = -f18 - f33 ∧
      f4 = 0 ∧
      f5 = 0 ∧
      f6 = -f15 ∧
      f7 = -f14 ∧
      f8 = 0 ∧
      f9 = -f27 ∧
      f10 = 0 ∧
      f11 = -f25 ∧
      f12 = 0 ∧
      f13 = 0 ∧
      f16 = 0 ∧
      f17 = 1 - f34 ∧
      f20 = 0 ∧
      f21 = -f30 ∧
      f22 = -f29 ∧
      f23 = 0 ∧
      f24 = 0 ∧
      f26 = 0 ∧
      f28 = 0 ∧
      f31 = 0 ∧
      f32 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem different_missing {K : Type} [Field K] (hchar : (2:K) ≠ 0)
    (f0 f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f30 f31 f32 f33 f34 f35 : K)
    (h0 : f0 = 1)
    (h1 : f5 = 0)
    (h2 : f11 = 0)
    (h3 : f13 = 0)
    (h4 : f16 = 0)
    (h5 : f22 = 0)
    (h6 : f26 = 0)
    (h7 : f31 = 0)
    (h8 : f33 = 0)
    (h9 : f0 + f17 = 2)
    (h10 : f1 + f16 = 0)
    (h11 : f19 + f2 = 0)
    (h12 : f18 + f3 = 0)
    (h13 : f13 + f34 + f4 = 0)
    (h14 : f12 + f35 + f5 = 0)
    (h15 : f15 + f32 + f6 = 0)
    (h16 : f14 + f33 + f7 = 0)
    (h17 : f21 + f26 = 0)
    (h18 : f20 + f27 = 0)
    (h19 : f23 + f24 = 0)
    (h20 : f22 + f25 = 0)
    (h21 : f30 + f8 = 0)
    (h22 : f31 + f9 = 0)
    (h23 : f10 + f28 = 0)
    (h24 : f11 + f29 = 0)
    : f0 = 1 ∧
      f1 = 0 ∧
      f2 = -f19 ∧
      f3 = -f18 ∧
      f4 = -f34 ∧
      f5 = 0 ∧
      f6 = -f15 - f32 ∧
      f7 = -f14 ∧
      f8 = -f30 ∧
      f9 = 0 ∧
      f10 = -f28 ∧
      f11 = 0 ∧
      f12 = -f35 ∧
      f13 = 0 ∧
      f16 = 0 ∧
      f17 = 1 ∧
      f20 = -f27 ∧
      f21 = 0 ∧
      f22 = 0 ∧
      f23 = -f24 ∧
      f25 = 0 ∧
      f26 = 0 ∧
      f29 = 0 ∧
      f31 = 0 ∧
      f33 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

-- Rank-one mean slice: equal projected means follow from the Q identity.
theorem equal_means {K : Type} [Field K] (n c : K)
    (hn : n ≠ 0) (hc : c ≠ 0) (h1 : n*c=1) (h2 : c+n*n*c=2) : n=1 := by
  have hi := Field.mul_inv_cancel hc
  have hsq : (n-1)*(n-1)=0 := by grind
  grind

-- Generic off-diagonal basis changes kill the mixed entries of the last slice.
theorem invertible_pair {K : Type} [Field K] (p q r s l m : K)
    (hd : p*s-q*r ≠ 0) (h1 : p*l+q*m=0) (h2 : r*l+s*m=0) : l=0 ∧ m=0 := by
  have hi := Field.mul_inv_cancel hd
  have hl : (p*s-q*r)*l=0 := by grind
  have hm : (p*s-q*r)*m=0 := by grind
  grind

-- Triangular case: rank-one y contraction forces a forbidden diagonal sum.
theorem triangular_rank_one {K : Type} [Field K] (e p q d1 d2 s : K)
    (he : e*e=1) (h1 : s*e*d2= -(p*e+q)*d1)
    (h2 : (p+e*q)*d1+s*d2=1) : False := by
  have hh : e*((p+e*q)*d1+s*d2)=0 := by grind
  grind

-- Aligned basis: if the cross off-diagonal is nonzero both factors square to one.
theorem aligned_scales {K : Type} [Field K] (p s x y : K)
    (hp : p ≠ 0) (hs : s ≠ 0) (hx : x ≠ 0)
    (h1 : x= -p*s*y) (h2 : y= -p*s*x)
    (h3 : s*x+p*y=0) (h4 : p*x+s*y=0) : p*p=1 ∧ s*s=1 := by
  have ix := Field.mul_inv_cancel hx
  have ip := Field.mul_inv_cancel hp
  have is := Field.mul_inv_cancel hs
  have hpp : p*x*(1-s*s)=0 := by grind
  have hss : s*x*(1-p*p)=0 := by grind
  grind

-- Final signed mean-slice identity; entries are scaled by 2.
theorem signed_mean_sum {K : Type} [Field K]
    (a b c d e f g h i j k l : K)
    (h1 : a=b-c) (h2 : d=e-f) (h3 : g=h+i)
    (h4 : a+j= -i) (h5 : d+k= -h) (h6 : g+l= -e-b)
    (h7 : j+k=l) (h8 : c+f=1) : False := by grind

#print axioms cancel_two
#print axioms same_missing
#print axioms different_missing
#print axioms equal_means
#print axioms invertible_pair
#print axioms triangular_rank_one
#print axioms aligned_scales
#print axioms signed_mean_sum
end TwoParallelograms74
