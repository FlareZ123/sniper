import Std
import TailVandermonde19

/-! Supporting algebra for the odd-resonance d=1 threshold and moment submersion.
The real analytic inverse function theorem, Gaussian moments, sign variation,
compactification and Hardy/Besov estimates are proved in the manuscript, not
in this file. The two Jacobian blocks after removing nonzero row multipliers
are ordinary and nonzero-weighted Vandermonde matrices. -/
namespace OddResonanceD1_9
open Lean.Grind TailVandermonde

structure Node (F : Type) where
  widthSq : F
  mass : F
  dc : F
  da : F

variable {F : Type} [Field F]

def evenRows (xs : List (Node F)) : List (F × F) :=
  xs.map (fun x => (x.dc, x.widthSq))

def oddRows (xs : List (Node F)) : List (F × F) :=
  xs.map (fun x => (x.mass * x.da, x.widthSq))

/-- The kernel of the block-diagonal normalized Jacobian is trivial. The
hypotheses are exactly the first r even and odd moment equations in the r
free mass variables and the r free center variables. -/
theorem jacobian_kernel_zero (xs : List (Node F))
    (hd : xs.Pairwise (fun a b => a.widthSq ≠ b.widthSq))
    (hc : ∀ x ∈ xs, x.mass ≠ 0)
    (he : ∀ l < xs.length, moment (evenRows xs) l = 0)
    (ho : ∀ l < xs.length, moment (oddRows xs) l = 0) :
    ∀ x ∈ xs, x.dc = 0 ∧ x.da = 0 := by
  have hde : (evenRows xs).Pairwise (fun a b => a.2 ≠ b.2) := by
    apply List.pairwise_map.mpr
    exact hd
  have hdo : (oddRows xs).Pairwise (fun a b => a.2 ≠ b.2) := by
    apply List.pairwise_map.mpr
    exact hd
  have hze : ∀ l < (evenRows xs).length, moment (evenRows xs) l = 0 := by
    intro l hl
    exact he l (by simpa [evenRows] using hl)
  have hzo : ∀ l < (oddRows xs).length, moment (oddRows xs) l = 0 := by
    intro l hl
    exact ho l (by simpa [oddRows] using hl)
  have ve := vandermonde_zero (evenRows xs) hde hze
  have vo := vandermonde_zero (oddRows xs) hdo hzo
  intro x hx
  have hxe := ve (x.dc,x.widthSq) (List.mem_map.mpr ⟨x,hx,rfl⟩)
  have hxo := vo (x.mass*x.da,x.widthSq) (List.mem_map.mpr ⟨x,hx,rfl⟩)
  change x.dc = 0 at hxe
  change x.mass*x.da = 0 at hxo
  exact ⟨hxe,(Field.of_mul_eq_zero hxo).resolve_left (hc x hx)⟩

/-- Including the nonzero Gaussian moment and derivative row multipliers does
not change the kernel. `oddScale` is (2*l+1)*beta_l over the real field. -/
theorem scaled_jacobian_kernel_zero (xs : List (Node F))
    (evenScale oddScale : Nat → F)
    (hd : xs.Pairwise (fun a b => a.widthSq ≠ b.widthSq))
    (hc : ∀ x ∈ xs, x.mass ≠ 0)
    (hse : ∀ l < xs.length, evenScale l ≠ 0)
    (hso : ∀ l < xs.length, oddScale l ≠ 0)
    (he : ∀ l < xs.length, evenScale l * moment (evenRows xs) l = 0)
    (ho : ∀ l < xs.length, oddScale l * moment (oddRows xs) l = 0) :
    ∀ x ∈ xs, x.dc = 0 ∧ x.da = 0 := by
  apply jacobian_kernel_zero xs hd hc
  · intro l hl
    exact (Field.of_mul_eq_zero (he l hl)).resolve_left (hse l hl)
  · intro l hl
    exact (Field.of_mul_eq_zero (ho l hl)).resolve_left (hso l hl)

/-- The cutoff of every proper cluster is strictly below odd K=2*k+1 when
at most k+2 atoms are present. A cluster with that many atoms is the entire sum. -/
theorem odd_cluster_budget (k n m j : Nat)
    (hn : n ≤ k+2) (hm : m ≤ n) (hj : j ≤ 2*m-2)
    (hfull : m = n → 2*k+1 < j) : j ≠ 2*k+1 := by
  by_cases h : m = n
  · have := hfull h
    omega
  · omega

/-- Stronger explicit degree dichotomy at the minimal admissible odd budget. -/
theorem odd_cluster_dichotomy (k n m j : Nat)
    (hn : n ≤ k+2) (hm : m ≤ n) (hj : j ≤ 2*m-2)
    (hfull : m = n → 2*k+1 < j) :
    j ≤ 2*k ∨ j = 2*k+2 := by
  by_cases h : m = n
  · have := hfull h
    omega
  · omega

/-- The near group uses k+2 atoms, leaving one corrective broad atom. -/
theorem odd_threshold_arithmetic (k : Nat) : (2*k+1+1)/2+2 = k+3 := by omega

theorem even_threshold_arithmetic (k : Nat) : (2*k+1)/2+2 = k+2 := by omega

/-- The induction budget in the signed-Gaussian zero bound, when b smallest
variance atoms have been removed and the continuous residual is nonzero. -/
theorem zero_bound_budget (m b q : Nat)
    (hb : b ≤ m) (hr : 1 ≤ m-b) (hq : q ≤ 2*(m-b)-2) :
    q+2*b ≤ 2*m-2 := by omega

#print axioms jacobian_kernel_zero
#print axioms scaled_jacobian_kernel_zero
#print axioms odd_cluster_budget
#print axioms odd_cluster_dichotomy
#print axioms odd_threshold_arithmetic
#print axioms even_threshold_arithmetic
#print axioms zero_bound_budget
end OddResonanceD1_9
