import Std

/-! Independent finite-dimensional core for the quantitative and commutative
companions of Bahturin--Olshanskii P10. Counting, probability and infinite
product arguments remain mathematical, not formalized here. -/
namespace MinimalDensityAgent48

open Lean.Grind
open Lean.Grind.Semiring
open Lean.Grind.Field

/-- The extra diagonal coordinate cannot account for a nonzero mixed
coefficient when 2 is nonzero. This is the symmetric-square rank gain. -/
theorem odd_symmetric_rank_gain {K : Type} [Field K] (a b c : K)
    (h2 : (2 : K) ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : c * (2*a*b) = 0) : c = 0 := by
  grind

/-- In characteristic two the mixed term in a commutative square vanishes. -/
theorem char_two_mixed_vanish {K : Type} [Field K] (a b : K)
    (h2 : (1 : K) + 1 = 0) : a*b + b*a = 0 := by
  grind

/-- Nonzero line-stable square can be normalized uniquely to an idempotent.
The scalar equation is t^2 a = t. -/
theorem idempotent_scaling {K : Type} [Field K] (a : K) (ha : a ≠ 0) :
    ∃ t : K, t ≠ 0 ∧ t*t*a=t ∧ ∀ u : K, u ≠ 0 → u*u*a=u → u=t := by
  refine ⟨a⁻¹, ?_, ?_, ?_⟩
  · grind
  · grind
  · intro u hu h
    grind

section SymmetricReconstruction
variable {I W : Type} [DecidableEq I]

/-- With two disjoint pairs, four rows of extra data can be reduced to the
four entries linking the two known source rows to the missing target rows.
Symmetry then recovers both missing columns. -/
theorem two_pair_reconstruction (M N : I → I → W) (a b c d : I)
    (hab : a ≠ b) (had : a ≠ d) (hcb : c ≠ b) (hcd : c ≠ d)
    (symM : ∀ i j, M i j = M j i) (symN : ∀ i j, N i j = N j i)
    (rowB rowD : (I → W) → I → W)
    (hMb : ∀ j, M b j = rowB (M a) j)
    (hNb : ∀ j, N b j = rowB (N a) j)
    (hMd : ∀ j, M d j = rowD (M c) j)
    (hNd : ∀ j, N d j = rowD (N c) j)
    (hfree : ∀ i j, i ≠ b → i ≠ d → j ≠ b → j ≠ d → M i j = N i j)
    (hab' : M a b = N a b) (had' : M a d = N a d)
    (hcb' : M c b = N c b) (hcd' : M c d = N c d) : M = N := by
  have ha : M a = N a := by
    funext j
    by_cases hjb : j = b
    · subst j; exact hab'
    · by_cases hjd : j = d
      · subst j; exact had'
      · exact hfree a j hab had hjb hjd
  have hc : M c = N c := by
    funext j
    by_cases hjb : j = b
    · subst j; exact hcb'
    · by_cases hjd : j = d
      · subst j; exact hcd'
      · exact hfree c j hcb hcd hjb hjd
  have hb : ∀ j, M b j = N b j := by
    intro j; rw [hMb, hNb, ha]
  have hd : ∀ j, M d j = N d j := by
    intro j; rw [hMd, hNd, hc]
  funext i j
  by_cases hib : i = b
  · subst i; exact hb j
  · by_cases hid : i = d
    · subst i; exact hd j
    · by_cases hjb : j = b
      · subst j; rw [symM i b, symN i b]; exact hb i
      · by_cases hjd : j = d
        · subst j; rw [symM i d, symN i d]; exact hd i
        · exact hfree i j hib hid hjb hjd

end SymmetricReconstruction

/-- Two-pair symmetric multiplication count, after the GL union. The
number of free symmetric slots is ((m-2)*(m-1))/2+4; we use doubled
integer exponents to avoid division. -/
theorem two_pair_exponent_doubled (m : Int) :
    m*((m-2)*(m-1)+8) + 2*m*m - m*m*(m+1) = -2*m*m+10*m := by
  grind

/-- One-pair symmetric multiplication count, after a rank-two scalar
perturbation union of size at most q^(4m+1). -/
theorem near_scalar_exponent_doubled (m : Int) :
    m*((m-1)*m+2) + 2*(4*m+1) - m*m*(m+1) = -2*m*m+10*m+2 := by
  grind

/-- Uniform sharpened exponent for symmetric higher-dimensional subspaces;
write k=2+a, m=k+b, b>=1. The doubled exponent exceeds twice
(m-2)+(k-2), giving a geometric rather than m-fold union bound. -/
theorem symmetric_subspace_exponent (a b : Nat) (hb : 1 ≤ b) :
    2*(a+b+a) ≤ (a+2)*(a+1)*b := by
  have h1 : a ≤ a*b := by simpa using Nat.mul_le_mul_left a hb
  have h2 : a*a ≤ a*a*b := by simpa using Nat.mul_le_mul_left (a*a) hb
  have h3 : a ≤ a*a := by
    cases a with
    | zero => simp
    | succ a =>
      have hh : 1 ≤ a+1 := by omega
      simpa using Nat.mul_le_mul_left (a+1) hh
  have h4 : a ≤ a*a*b := Nat.le_trans h3 h2
  calc
    2*(a+b+a) = 4*a+2*b := by omega
    _ ≤ a*a*b + 3*(a*b) + 2*b := by omega
    _ = (a+2)*(a+1)*b := by grind

end MinimalDensityAgent48

#print axioms MinimalDensityAgent48.odd_symmetric_rank_gain
#print axioms MinimalDensityAgent48.char_two_mixed_vanish
#print axioms MinimalDensityAgent48.idempotent_scaling
#print axioms MinimalDensityAgent48.two_pair_reconstruction
#print axioms MinimalDensityAgent48.two_pair_exponent_doubled
#print axioms MinimalDensityAgent48.near_scalar_exponent_doubled
#print axioms MinimalDensityAgent48.symmetric_subspace_exponent
