import Std
set_option warningAsError true
namespace FractionalBasis114

/-- A finite interval of equal adjacent labels has constant label. -/
theorem intervalConstant (b : Nat → Nat) (N k : Nat)
    (h : ∀ i, N ≤ i → i < N+k → b i = b (i+1)) :
    b (N+k) = b N := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he := h (N+k) (by omega) (by omega)
    have hp := ih (fun i hlo hhi => h i hlo (by omega))
    exact he.symm.trans hp

/-- An explicit late witness of a different label bounds the first crossing. -/
theorem crossingBefore (b : Nat → Nat) (N k : Nat)
    (hne : b (N+k) ≠ b N) :
    ∃ i, N ≤ i ∧ i < N+k ∧ b i ≠ b (i+1) := by
  by_cases hn : ∃ i, N ≤ i ∧ i < N+k ∧ b i ≠ b (i+1)
  · exact hn
  · exfalso
    apply hne
    apply intervalConstant
    intro i hlo hhi
    by_cases he : b i = b (i+1)
    · exact he
    · exact False.elim (hn ⟨i,hlo,hhi,he⟩)

/-- Finite brackets, expressed by eventual escape from each individual label. -/
theorem lateCrossing (b : Nat → Nat)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j) (N : Nat) :
    ∃ i, N ≤ i ∧ b i ≠ b (i+1) := by
  obtain ⟨B,hB⟩ := hf (b N)
  obtain ⟨i,hi,_,hneq⟩ := crossingBefore b N B (hB (N+B) (by omega))
  exact ⟨i,hi,hneq⟩

/-- At a crossing, a small distance gives a quantitative projection-norm lower bound.
    Rat is used for the scalar certificate; the corresponding real inequality is
    the same ordered-field argument, not a formalization of Banach-space norms. -/
theorem scaleBound (P d L : Rat) (hd : 0 < d)
    (hsmall : L*d ≤ 1) (hsep : 1 ≤ P*d) : L ≤ P :=
  Rat.le_of_mul_le_mul_right (Rat.le_trans hsmall hsep) hd

/-- Every finite grouping has arbitrarily late crossings with the quantitative
    scale lower bound. No uniform cap on the size of the brackets is assumed. -/
theorem unboundedProjection (b : Nat → Nat) (d scale P : Nat → Rat)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j)
    (hd : ∀ n, 0 < d n)
    (hsmall : ∀ n, scale n*d n ≤ 1)
    (hsep : ∀ n, b n ≠ b (n+1) → 1 ≤ P (b n)*d n)
    (hgrow : ∀ K : Rat, ∃ N, ∀ n, N ≤ n → K ≤ scale n)
    (K : Rat) (N : Nat) :
    ∃ n, N ≤ n ∧ b n ≠ b (n+1) ∧ K ≤ scale n ∧ scale n ≤ P (b n) := by
  obtain ⟨B,hB⟩ := hgrow K
  obtain ⟨n,hn,hne⟩ := lateCrossing b hf (N+B)
  exact ⟨n,by omega,hne,hB n (by omega),scaleBound _ _ _ (hd n) (hsmall n) (hsep n hne)⟩

/-- With a = zeta = 1, the admissibility delta > 1/p excludes the
    hypothetical Volterra preimage x^(gamma-2) from L^p. -/
theorem zeroFreePreimage (beta u gamma delta : Rat)
    (hgamma : gamma = 1+beta) (hdelta : delta = 1-beta)
    (hadm : u < delta) : gamma-2+u < 0 := by
  grind

/-- For a=2 and zeta>3, the large exponential has scaled power -beta;
    it cannot offset the logarithmic decay of its L^p norm. -/
theorem secondOrderExponent (gamma beta zeta : Rat)
    (h : zeta = gamma-beta) (hb : 0 ≤ beta) (hz : 3 < zeta) :
    3 < gamma ∧ 3-gamma+(zeta-3) = -beta ∧ 3-gamma+(zeta-3) ≤ 0 := by
  grind

/-- If zeta=3, gamma=3 is precisely the beta=0 boundary of the
    weak-limit case; all other admissible gamma are strictly larger. -/
theorem secondOrderBoundary (gamma beta zeta : Rat)
    (h : zeta = gamma-beta) (hb : 0 ≤ beta) (hz : zeta = 3) :
    (gamma=3 ∧ beta=0) ∨ (3<gamma ∧ 0<beta) := by
  grind

#print axioms intervalConstant
#print axioms crossingBefore
#print axioms lateCrossing
#print axioms scaleBound
#print axioms unboundedProjection
#print axioms zeroFreePreimage
#print axioms secondOrderExponent
#print axioms secondOrderBoundary
end FractionalBasis114
