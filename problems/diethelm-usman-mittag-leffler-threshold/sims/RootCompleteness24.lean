import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind

namespace RootCompleteness24

variable {K : Type} [Field K]

/-- Coefficient n of the product of a polynomial a of degree at most k
    with the one-sided power series b. -/
def conv (a b : Nat → K) : Nat → Nat → K
  | 0, n => a 0 * b n
  | k+1, n => conv a b k n + if k+1 ≤ n then a (k+1) * b (n-(k+1)) else 0

/-- Coefficients from the negative-index side of the gamma sequence:
    the remainder of mixing shifted full series rather than their tails. -/
def remCoeff (a g : Nat → K) : Nat → Nat → K
  | 0, _ => 0
  | k+1, n => remCoeff a g k n + if n < k+1 then a (k+1) * g (k+1-n) else 0

/-- Full series obtained by shifting b to the left, filling negative
    indices with g.  The index j is the shift, n the series coefficient. -/
def shiftCoeff (b g : Nat → K) (j n : Nat) : K :=
  if j ≤ n then b (n-j) else g (j-n)

def mix (a b g : Nat → K) : Nat → Nat → K
  | 0, n => a 0 * shiftCoeff b g 0 n
  | k+1, n => mix a b g k n + a (k+1) * shiftCoeff b g (k+1) n

/-- The exact coefficient identity behind E_{zeta-alpha*j}(z)
    = z^j E_zeta(z) + its initial Taylor polynomial. -/
theorem shift_mixture_identity (a b g : Nat → K) (k n : Nat) :
    mix a b g k n = conv a b k n + remCoeff a g k n := by
  induction k with
  | zero => simp [mix, shiftCoeff, conv, remCoeff, AddCommMonoid.add_zero]
  | succ k ih =>
    by_cases h : k+1 ≤ n
    · have h' : ¬ n < k+1 := by omega
      simp only [mix, conv, remCoeff, shiftCoeff, ite_eq_left h, ite_eq_right h', ih,
        AddCommMonoid.add_zero]
      grind
    · have h' : n < k+1 := by omega
      simp only [mix, conv, remCoeff, shiftCoeff, ite_eq_right h, ite_eq_left h', ih,
        AddCommMonoid.add_zero]
      grind

/-- All coefficients of the remainder at or above the top shift vanish. -/
theorem remainder_above_degree (a g : Nat → K) (k n : Nat) (h : k ≤ n) :
    remCoeff a g k n = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h' : k ≤ n := by omega
    have h'' : ¬ n < k+1 := by omega
    simp only [remCoeff, ite_eq_right h'', ih h', AddCommMonoid.add_zero]

/-- The leading remainder term cannot cancel with any lower shift. -/
theorem leading_remainder (a g : Nat → K) (k : Nat) :
    remCoeff a g (k+1) k = a (k+1) * g 1 := by
  have h : k < k+1 := by omega
  have hs : k+1-k = 1 := by omega
  simp only [remCoeff, ite_eq_left h, hs,
    remainder_above_degree a g k k (Nat.le_refl k), AddCommMonoid.zero_add]

/-- A nonzero leading coefficient with nonzero first backward gamma term
    forces a nonzero coefficient at one degree lower. -/
theorem leading_remainder_nonzero (a g : Nat → K) (k : Nat)
    (ha : a (k+1) ≠ 0) (hg : g 1 ≠ 0) : remCoeff a g (k+1) k ≠ 0 := by
  rw [leading_remainder]
  intro h
  rcases Field.of_mul_eq_zero h with h | h
  · exact ha h
  · exact hg h

/-- If the full mixture and its shifted tails agree in every positive
    degree, a nonzero polynomial quotient can have degree at most one. -/
theorem degree_at_most_one (a b g : Nat → K) (k : Nat)
    (ha : a (k+1) ≠ 0) (hg : g 1 ≠ 0)
    (h : ∀ n : Nat, 0 < n → mix a b g (k+1) n = conv a b (k+1) n) : k = 0 := by
  by_cases hn : k = 0
  · exact hn
  · have hk : 0 < k := by omega
    have he := h k hk
    rw [shift_mixture_identity] at he
    have hz : remCoeff a g (k+1) k = 0 := by grind
    exact False.elim (leading_remainder_nonzero a g k ha hg hz)

/-- With no constant residual either, the quotient cannot have positive
    degree.  This is the case for absolutely continuous dual measures. -/
theorem positive_degree_impossible (a b g : Nat → K) (k : Nat)
    (ha : a (k+1) ≠ 0) (hg : g 1 ≠ 0)
    (h : ∀ n : Nat, mix a b g (k+1) n = conv a b (k+1) n) : False := by
  have he := h k
  rw [shift_mixture_identity] at he
  have hz : remCoeff a g (k+1) k = 0 := by grind
  exact leading_remainder_nonzero a g k ha hg hz

/-- In the linear case the single remaining coefficient is a(1)*g(1).
    It must be canceled by the measure at zero. -/
theorem linear_constant_correction (a b g : Nat → K) :
    mix a b g 1 0 = conv a b 1 0 + a 1 * g 1 := by
  rw [shift_mixture_identity, leading_remainder]

/- Algebra of the additional adjoint zero-root chain in the weighted
   continuous realization. The analytic hypotheses are beta-integral
   identities, not axioms added to Lean. -/

variable {M : Type} [AddCommGroup M] [SMul K M]

structure FuncLin (K M : Type) [Field K] [AddCommGroup M] [SMul K M] where
  app : M → K
  sub (x y : M) : app (x-y) = app x - app y
  scalar (a : K) (x : M) : app (a • x) = a * app x

instance : CoeFun (FuncLin K M) (fun _ => M → K) := ⟨FuncLin.app⟩

variable (V T : M → M) (l f0 fs ft : FuncLin K M) (u : M)
variable (hT : ∀ x : M, T x = V x - l x • u)

include hT in
/-- The first endpoint functional annihilates the image of A. -/
theorem adjoint_first_zero (h : ∀ x : M, fs (V x) = l x * fs u) (x : M) :
    fs (T x) = 0 := by
  rw [hT, fs.sub, fs.scalar, h, AddCommGroup.sub_self]

/-- The additional functional J = f_t - f_t(u) f_0 maps under A* to f_s.
    Here f_0 is weighted evaluation at zero; V has zero weighted value
    there, and f_0(u)=1. -/
def correction (ft f0 : FuncLin K M) (u : M) (x : M) : K :=
  ft x - ft u * f0 x

include hT in
theorem adjoint_chain_step (hv : ∀ x : M, ft (V x) = fs x)
    (h0 : ∀ x : M, f0 (V x) = 0) (hu : f0 u = 1) (x : M) :
    correction ft f0 u (T x) = fs x := by
  rw [correction, hT, ft.sub, ft.scalar, hv, f0.sub, f0.scalar, h0, hu]
  grind

include hT in
/-- The second functional has exact generalized zero height two if fs
    is nonzero. -/
theorem adjoint_chain_height_two (hv : ∀ x : M, ft (V x) = fs x)
    (h0 : ∀ x : M, f0 (V x) = 0) (hu : f0 u = 1)
    (hs : ∀ x : M, fs (V x) = l x * fs u) (x : M) :
    correction ft f0 u (T (T x)) = 0 := by
  rw [adjoint_chain_step V T l f0 fs ft u hT hv h0 hu,
    adjoint_first_zero V T l fs u hT hs]

include hT in
theorem adjoint_chain_nontrivial (hv : ∀ x : M, ft (V x) = fs x)
    (h0 : ∀ x : M, f0 (V x) = 0) (hu : f0 u = 1)
    (x : M) (hx : fs x ≠ 0) : correction ft f0 u (T x) ≠ 0 := by
  rw [adjoint_chain_step V T l f0 fs ft u hT hv h0 hu]
  exact hx

#print axioms shift_mixture_identity
#print axioms remainder_above_degree
#print axioms leading_remainder
#print axioms leading_remainder_nonzero
#print axioms degree_at_most_one
#print axioms positive_degree_impossible
#print axioms linear_constant_correction
#print axioms adjoint_first_zero
#print axioms adjoint_chain_step
#print axioms adjoint_chain_height_two
#print axioms adjoint_chain_nontrivial

end RootCompleteness24
