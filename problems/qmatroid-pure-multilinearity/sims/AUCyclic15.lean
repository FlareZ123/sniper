import Std

/- Dimension and degree core of cyclic-head rigidity.  The abstract
   dimensions and degree hypotheses are established by the analytic proof;
   this file does not claim to implement finite fields or rational matrices. -/
namespace AUCyclic15

-- A codimension-one growth step bounds all successive drops.
theorem dropBound (d : Nat → Int) (h0 : d 0 - d 1 ≤ 1)
    (step : ∀ i, d (i+1) - d (i+2) ≤ d i - d (i+1)) :
    ∀ i, d i - d (i+1) ≤ 1 := by
  intro i
  induction i with
  | zero => exact h0
  | succ i ih =>
    have h := step i
    simpa [Nat.succ_eq_add_one, Nat.add_assoc] using (Int.le_trans h ih)

theorem chainLower (d : Nat → Int) (h0 : d 0 - d 1 ≤ 1)
    (step : ∀ i, d (i+1) - d (i+2) ≤ d i - d (i+1)) :
    ∀ i : Nat, d 0 - (i : Int) ≤ d i := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    have h := dropBound d h0 step i
    simp only [Nat.succ_eq_add_one, Int.natCast_add, Int.natCast_one]
    omega

theorem nonzeroChain (n : Nat) (d : Nat → Int) (hn : 5 ≤ n)
    (hd : d 0 = (n : Int) - 2) (h0 : d 0 - d 1 ≤ 1)
    (step : ∀ i, d (i+1) - d (i+2) ≤ d i - d (i+1)) :
    1 ≤ d (n-3) := by
  have h := chainLower d h0 step (n-3)
  omega

-- An inverse projective line spanning n dimensions forces a primitive
-- homogeneous kernel vector of degree n-1 once cofactors have degree n-1.
theorem primitiveSaturation (n d c : Nat)
    (hspan : n ≤ d+1) (hcof : d+c=n-1) (hn : 1 ≤ n) :
    d=n-1 ∧ c=0 := by omega

-- Any proper factor of smallest degree has degree <= n/2 in a reducible
-- degree-n minimal polynomial (counting multiplicities).
theorem reducibleQuotientGap (n r : Nat) (hn : 5 ≤ n) (hr : 2*r ≤ n) :
    r < n-2 := by omega

-- Arithmetic used for q=n-1: after a linear syzygy the high-power blocks
-- have disjoint monomial support, since q+2<2q.
theorem uniqueHighExponent (q a b total : Nat) (hq : 4 ≤ q)
    (hdeg : total = q+2) (hs : a+b ≤ total) :
    ¬ (q ≤ a ∧ q ≤ b) := by omega

-- Residual cyclic characteristic-factor types at n=6.
-- A repeated irreducible factor of degree >=2 must have degree 2 or 3.
theorem repeatedFactorSix (r k : Nat) (hr : 2 ≤ r) (hk : 2 ≤ k)
    (hdeg : r*k ≤ 6) : r = 2 ∨ r = 3 := by
  have h := Nat.mul_le_mul_left r hk
  omega

-- Aggregate degree budget version of the earlier toric-factor argument.
theorem massSaturation (n d N : Int) (hn : 3 ≤ n)
    (hdeg : 2*d = n-2+N) (hspan : n ≤ d+1)
    (hbudget : (n-2)*N ≤ (n-2)*n) : N = n ∧ d = n-1 := by
  have hN : n ≤ N := by omega
  have hu : N ≤ n := by
    by_cases h : N ≤ n
    · exact h
    · have H : n+1 ≤ N := by omega
      have M := Int.mul_le_mul_of_nonneg_left H (show 0 ≤ n-2 by omega)
      rw [Int.mul_add, Int.mul_one] at M
      omega
  omega

theorem pairMassOne {A : Type} (m : A → Int)
    (h : ∀ i j, i ≠ j → m i + m j = 2)
    (a b c : A) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∀ i, m i = 1 := by
  have H1 := h a b hab
  have H2 := h a c hac
  have H3 := h b c hbc
  have ha : m a = 1 := by omega
  intro i
  by_cases hi : i = a
  · simpa [hi] using ha
  · have H4 := h i a hi
    omega

#print axioms dropBound
#print axioms chainLower
#print axioms nonzeroChain
#print axioms primitiveSaturation
#print axioms reducibleQuotientGap
#print axioms uniqueHighExponent
#print axioms repeatedFactorSix
#print axioms massSaturation
#print axioms pairMassOne
end AUCyclic15
