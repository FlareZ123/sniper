import OrderedCovariance96
import ChainCovariance96

/-!
An explicit nonnegative divisibility-chain covariance counterexample.

This module joins the arbitrary-length chain theorem (including repeated
indices) to the literal twelve-variable obstruction.  It quantifies over
every linearly ordered commutative ring with an element h satisfying 2h=1.
Consequently the algebraic statement applies to the real numbers; this
standalone Std development does not construct an external Real type.

A global completion means an arbitrary symmetric kernel on positive
integers whose EVERY finite quadratic form is nonnegative, and which has
the prescribed values on every comparable pair.  No stationarity,
Toeplitz assumption, or assignment of incomparable entries is imposed.
-/

namespace DivisibilityCounterexample96

variable {R : Type} [Lean.Grind.CommRing R]
attribute [local instance] Lean.Grind.Ring.intCast

def covarianceFunction (h : R) (q : Nat) : R :=
  h * (ChainCovariance96.twoSupportProfile q : R)

def chainValue (c : Nat → R) (a b : Nat) : R :=
  if a ∣ b then c (b / a) else if b ∣ a then c (a / b) else 0

def AllChainTests [LE R] (c : Nat → R) : Prop :=
  ∀ (n : Nat) (indices : Fin n → Nat),
    (∀ i, 0 < indices i) →
    (∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i) →
    ChainCovariance96.PositiveSemidefinite
      (fun i j => chainValue c (indices i) (indices j))

def HasPSDCompletion [LE R] (c : Nat → R) : Prop :=
  ∃ K : Nat → Nat → R,
    (∀ a b, 0 < a → 0 < b → K a b = K b a) ∧
    (∀ (n : Nat) (indices : Fin n → Nat), (∀ i, 0 < indices i) →
      ChainCovariance96.PositiveSemidefinite (fun i j => K (indices i) (indices j))) ∧
    (∀ a b, 0 < a → 0 < b → a ∣ b → K a b = c (b / a))

theorem covariance_one (h : R) (hh : 2 * h = 1) : covarianceFunction h 1 = 1 := by
  simp only [covarianceFunction, ChainCovariance96.twoSupportProfile,
    if_pos rfl, Lean.Grind.Ring.intCast_ofNat]
  grind

theorem doubled_covariance (h : R) (hh : 2 * h = 1) (q : Nat) :
    2 * covarianceFunction h q = (ChainCovariance96.twoSupportProfile q : R) := by
  have he := congrArg (fun z : R => z * (ChainCovariance96.twoSupportProfile q : R)) hh
  unfold covarianceFunction
  grind

theorem chainValue_symmetric (c : Nat → R) (a b : Nat) : chainValue c a b = chainValue c b a := by
  by_cases hab : a ∣ b
  · by_cases hba : b ∣ a
    · have he := Nat.dvd_antisymm hab hba
      simp only [chainValue, if_pos hab, if_pos hba]
      rw [he]
    · simp only [chainValue, if_pos hab, if_neg hba]
  · by_cases hba : b ∣ a
    · simp only [chainValue, if_neg hab, if_pos hba]
    · simp only [chainValue, if_neg hab, if_neg hba]

theorem sums_agree {α : Type} (is : List α) (f : α → R) :
    OrderedCovariance96.sumR is f = ChainCovariance96.sumR is f := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [OrderedCovariance96.sumR, ChainCovariance96.sumR, ih]

theorem quadratics_agree {n : Nat} (C : Fin n → Fin n → R) (v : Fin n → R) :
    OrderedCovariance96.quadratic C v = ChainCovariance96.quadratic C v := by
  simp only [OrderedCovariance96.quadratic, ChainCovariance96.quadratic,
    ChainCovariance96.pairSum, sums_agree]

section Ordered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem covariance_nonnegative (h : R) (hh : 2 * h = 1) :
    ∀ q : Nat, 0 ≤ covarianceFunction h q := by
  have hn : 0 ≤ h := by grind
  intro q
  by_cases hq : q = 1
  · subst q
    rw [covariance_one h hh]
    exact Lean.Grind.OrderedRing.zero_le_one
  · by_cases hs : q = 4 ∨ q = 6
    · simp only [covarianceFunction, ChainCovariance96.twoSupportProfile,
        if_neg hq, if_pos hs, Lean.Grind.Ring.intCast_one]
      grind
    · simp only [covarianceFunction, ChainCovariance96.twoSupportProfile,
        if_neg hq, if_neg hs, Lean.Grind.Ring.intCast_zero]
      grind

theorem all_chain_tests (h : R) (hh : 2 * h = 1) : AllChainTests (covarianceFunction h) := by
  intro n indices hpos hchain
  apply ChainCovariance96.two_support_all_chains indices hpos hchain
  · intro i j
    exact chainValue_symmetric _ _ _
  · intro i j hd
    change 2 * chainValue (covarianceFunction h) (indices i) (indices j) = _
    simp only [chainValue, if_pos hd]
    exact doubled_covariance h hh _

theorem no_psd_completion (h : R) (hh : 2 * h = 1) :
    ¬ HasPSDCompletion (covarianceFunction h) := by
  rintro ⟨K, hsym, hpsd, hmatch⟩
  let C : Fin 12 → Fin 12 → R := fun i j =>
    K (OrderedCovariance96.indices12 i) (OrderedCovariance96.indices12 j)
  have hpos : ∀ i : Fin 12, 0 < OrderedCovariance96.indices12 i :=
    OrderedCovariance96.twelve_distinct_positive.1
  have hCsym : OrderedCovariance96.Symmetric C := by
    intro i j
    exact hsym _ _ (hpos i) (hpos j)
  have hCmatch : OrderedCovariance96.MatchesDivisibility
      OrderedCovariance96.indices12 OrderedCovariance96.twoSupport C := by
    intro i j hd
    have he := hmatch _ _ (hpos i) (hpos j) hd
    change 2 * K (OrderedCovariance96.indices12 i) (OrderedCovariance96.indices12 j) = _
    rw [he]
    simpa only [ChainCovariance96.twoSupportProfile, OrderedCovariance96.twoSupport] using
      doubled_covariance h hh (OrderedCovariance96.indices12 j / OrderedCovariance96.indices12 i)
  have hCpsd : OrderedCovariance96.PositiveSemidefinite C := by
    intro v
    rw [quadratics_agree]
    exact hpsd 12 OrderedCovariance96.indices12 hpos v
  exact OrderedCovariance96.twelve_no_psd_completion C hCsym hCmatch hCpsd

theorem nonnegative_counterexample (h : R) (hh : 2 * h = 1) :
    ∃ c : Nat → R, c 1 = 1 ∧ (∀ q : Nat, 0 ≤ c q) ∧
      AllChainTests c ∧ ¬ HasPSDCompletion c := by
  exact ⟨covarianceFunction h, covariance_one h hh, covariance_nonnegative h hh,
    all_chain_tests h hh, no_psd_completion h hh⟩

end Ordered

#print axioms all_chain_tests
#print axioms no_psd_completion
#print axioms nonnegative_counterexample

end DivisibilityCounterexample96
