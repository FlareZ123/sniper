import Std

/-! Core lemmas for the Poisson proof of Bahturin--Olshanskii Problem 10.
The rank lemma is over an arbitrary field. The Bonferroni lemma uses exact
integer binomial coefficients. Probability/asymptotic passages are separate. -/
namespace RandomAlgebraMinimal

open Lean.Grind
open Lean.Grind.Semiring
open Lean.Grind.Field

section TensorRank
variable {K ι : Type} [Field K] [DecidableEq ι]

def diagonal (a : ι → K) (i j : ι) : K :=
  if i = j then a i else 0

def outer (x : ι → K) (i j : ι) : K :=
  x i * x j

/-- A nonzero vector not lying on any coordinate axis has two distinct
nonzero coordinates. This is the distinct-projective-lines hypothesis. -/
theorem two_nonzero_coordinates (x : ι → K)
    (hx : ∃ i, x i ≠ 0)
    (haxis : ∀ i c, ∃ j, x j ≠ (if j = i then c else 0)) :
    ∃ i j, i ≠ j ∧ x i ≠ 0 ∧ x j ≠ 0 := by
  obtain ⟨i, hi⟩ := hx
  obtain ⟨j, hj⟩ := haxis i (x i)
  have hji : j ≠ i := by
    intro h
    subst j
    simp at hj
  refine ⟨i, j, Ne.symm hji, hi, ?_⟩
  simpa [hji] using hj

/-- Diagonal rank-one basis tensors and one extra rank-one tensor from
a distinct projective line are independent. In coordinates the only
linear relation has the indicated form; an off-diagonal entry first
forces the extra coefficient to vanish. -/
theorem diagonal_plus_outer_independent (a x : ι → K) (c : K)
    (i j : ι) (hij : i ≠ j) (hi : x i ≠ 0) (hj : x j ≠ 0)
    (h : ∀ r s, diagonal a r s + c * outer x r s = 0) :
    c = 0 ∧ ∀ r, a r = 0 := by
  have hoff := h i j
  simp only [diagonal, if_neg hij, outer] at hoff
  have hc : c = 0 := by grind
  refine ⟨hc, ?_⟩
  intro r
  have hd := h r r
  simp [diagonal, hc, zero_mul, add_zero] at hd
  exact hd

/-- The diagonal basis tensors themselves are independent. -/
theorem diagonal_independent (a : ι → K)
    (h : ∀ i j, diagonal a i j = 0) :
    ∀ i, a i = 0 := by
  intro i
  simpa [diagonal] using h i i

/-- A nonzero off-diagonal coefficient can be solved for uniquely. This
is the extra independent linear condition in the counting argument. -/
theorem solve_extra (u b : K) (hb : b ≠ 0) :
    ∃ z : K, b*z = u ∧ ∀ y, b*y=u → y=z := by
  refine ⟨b⁻¹*u, ?_, ?_⟩
  · rw [← mul_assoc, mul_inv_cancel hb, one_mul]
  · intro y hy
    calc
      y = 1*y := (one_mul y).symm
      _ = (b⁻¹*b)*y := by rw [inv_mul_cancel hb]
      _ = b⁻¹*(b*y) := mul_assoc _ _ _
      _ = b⁻¹*u := by rw [hy]

end TensorRank

section Counting

/-- Number of conditions for a fixed k-dimensional subalgebra after
subtracting the Grassmannian exponent is k(k-1)(m-k). For all nontrivial
proper k>=2 this is at least m-1, a sufficient vanishing union bound. -/
theorem higher_subspace_exponent (m k : Nat)
    (hk : 2 ≤ k) (hm : k < m) :
    m-1 ≤ k*(k-1)*(m-k) := by
  have ha : 1 ≤ k-1 := by omega
  have hb : 1 ≤ m-k := by omega
  have hc : k ≤ k*(k-1) := by
    simpa using Nat.mul_le_mul_left k ha
  have hleft : k*(m-k) ≤ k*(k-1)*(m-k) :=
    Nat.mul_le_mul_right (m-k) hc
  have heq : m-1 = (k-1)+(m-k) := by omega
  have h1 : k-1 ≤ (k-1)*(m-k) := by
    simpa using Nat.mul_le_mul_left (k-1) hb
  have h2 : (k-1)*(m-k)+(m-k) = k*(m-k) := by
    rw [← Nat.succ_mul]
    congr 1
    omega
  omega

/-- Dependent r-tuples of lines spanning d dimensions have at least d+1
independent square tensors; the exponents in the counting bound leave
a loss of m-d-1. The equality is in Int to avoid truncation. -/
theorem dependent_exponent (m d : Int) :
    m*d - (m-1)*(d+1) = d+1-m := by
  grind

/-- Binomial coefficients in Z, defined recursively so no external
combinatorics library is assumed. -/
def choose : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_nonneg (n k : Nat) : 0 ≤ choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp [choose]
    | succ k =>
      simp only [choose]
      have h1 := ih k
      have h2 := ih (k+1)
      omega

def altSum (n : Nat) : Nat → Int
  | 0 => choose n 0
  | k+1 => altSum n k + (-1 : Int)^(k+1)*choose n (k+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem alt_zero_n (k : Nat) : altSum 0 k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [altSum, choose, ih]

/-- Exact partial alternating-binomial sum for a positive event count. -/
theorem alt_positive_n (n k : Nat) :
    altSum (n+1) k = (-1 : Int)^k * choose n k := by
  induction k with
  | zero => simp [altSum, choose_zero]
  | succ k ih =>
    simp only [altSum, ih, choose, Int.pow_succ]
    grind

theorem negone_even (k : Nat) : (-1 : Int)^(2*k) = 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h : 2*(k+1)=2*k+1+1 := by omega
    rw [h, Int.pow_succ, Int.pow_succ, ih]
    decide

theorem negone_odd (k : Nat) : (-1 : Int)^(2*k+1) = -1 := by
  rw [Int.pow_succ, negone_even]
  decide

/-- Pointwise Bonferroni bounds. Summing over the finite sample space
and dividing by its size gives the usual probability bounds. -/
theorem bonferroni (n k : Nat) :
    altSum n (2*k+1) ≤ (if n=0 then 1 else 0 : Int) ∧
    (if n=0 then 1 else 0 : Int) ≤ altSum n (2*k) := by
  cases n with
  | zero => simp [alt_zero_n]
  | succ n =>
    simp only [Nat.succ_ne_zero, if_false, alt_positive_n, negone_even, negone_odd]
    have h1 := choose_nonneg n (2*k)
    have h2 := choose_nonneg n (2*k+1)
    omega

end Counting

section Automorphism

variable {I W : Type} [DecidableEq I]

/-- Fixed multiplication tables for a nonscalar linear automorphism
are reconstructed from all entries off one row and column, plus one
entry. rowEval and colEval are the known linear transformations on
the selected row and column induced by the automorphism. -/
theorem row_column_reconstruction (M N : I → I → W) (a b : I)
    (hab : a ≠ b)
    (rowEval colEval : (I → W) → I → W)
    (hMr : ∀ j, M b j = rowEval (M a) j)
    (hNr : ∀ j, N b j = rowEval (N a) j)
    (hMc : ∀ i, M i b = colEval (fun k => M k a) i)
    (hNc : ∀ i, N i b = colEval (fun k => N k a) i)
    (hfree : ∀ i j, i ≠ b → j ≠ b → M i j = N i j)
    (hextra : M a b = N a b) :
    M = N := by
  have ha : M a = N a := by
    funext j
    by_cases hj : j = b
    · subst j
      exact hextra
    · exact hfree a j hab hj
  have hb : ∀ j, M b j = N b j := by
    intro j
    rw [hMr, hNr, ha]
  have hc : (fun i => M i a) = (fun i => N i a) := by
    funext i
    by_cases hi : i = b
    · subst i
      exact hb a
    · exact hfree i a hi hab
  have hd : ∀ i, M i b = N i b := by
    intro i
    rw [hMc, hNc, hc]
  funext i j
  by_cases hi : i = b
  · subst i
    exact hb j
  · by_cases hj : j = b
    · subst j
      exact hd i
    · exact hfree i j hi hj

theorem scalar_fixed_zero {K : Type} [Field K]
    (l x : K) (h0 : l ≠ 0) (h1 : l ≠ 1)
    (h : l*x = l*l*x) : x = 0 := by
  grind

/-- Count exponent of the free row/column data and the union over GL. -/
theorem automorphism_exponent (m : Int) :
    m*((m-1)^2+1)+m^2-m^3 = -m^2+2*m := by
  grind

end Automorphism

end RandomAlgebraMinimal

#print axioms RandomAlgebraMinimal.two_nonzero_coordinates
#print axioms RandomAlgebraMinimal.diagonal_plus_outer_independent
#print axioms RandomAlgebraMinimal.diagonal_independent
#print axioms RandomAlgebraMinimal.solve_extra
#print axioms RandomAlgebraMinimal.higher_subspace_exponent
#print axioms RandomAlgebraMinimal.dependent_exponent
#print axioms RandomAlgebraMinimal.alt_positive_n
#print axioms RandomAlgebraMinimal.bonferroni

#print axioms RandomAlgebraMinimal.row_column_reconstruction
#print axioms RandomAlgebraMinimal.scalar_fixed_zero
#print axioms RandomAlgebraMinimal.automorphism_exponent
