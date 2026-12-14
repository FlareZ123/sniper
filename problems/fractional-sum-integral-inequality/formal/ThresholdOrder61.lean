import Std

/-!
Natural-index and strict-endpoint bridge for the fractional integral problem.

The ordered type, integral values, per-index critical values, and their sign
law are explicit parameters.  This file does NOT construct the real numbers,
define an improper integral, prove the analytic sign law, or certify the
finite interval enclosures.  It proves the exact logical consequences needed
to combine the finite comparisons 2,...,59 with the analytic tail n >= 60,
and to identify the first STRICT failure, including equality endpoints.

Only Lean's standard distribution is imported.  Until a strict statement
audit and ordinary kernel replay pass, this file remains a proof draft.
-/

namespace ThresholdOrder61

open Std

universe u

section LinearOrder

variable {A : Type u} [ordLE : LE A] [ordLT : LT A]
  [ordLaw : LawfulOrderLT A] [ordLinear : IsLinearOrder A]

include ordLE ordLT ordLaw ordLinear

/-- A strict failure at n, with every earlier admissible natural index excluded. -/
def FirstStrictFailure (left right : Nat → A → A) (n : Nat) (x : A) : Prop :=
  2 ≤ n ∧ right n x < left n x ∧
    ∀ m : Nat, 2 ≤ m → m < n → ¬ right m x < left m x

/-- One rational separator gives the correctly oriented adjacent root order. -/
theorem separator_orders (critical : Nat → A) (left right : Nat → A → A)
    (lo hi b : A) (n : Nat) (hn : 2 ≤ n) (hblo : lo < b) (hbhi : b < hi)
    (hbelow : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (left k x < right k x ↔ x < critical k))
    (habove : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (right k x < left k x ↔ critical k < x))
    (hnegative : left n b < right n b)
    (hpositive : right (n + 1) b < left (n + 1) b) :
    critical (n + 1) < critical n := by
  have hn1 : 2 ≤ n + 1 := by omega
  have hleft := (hbelow n hn b hblo hbhi).mp hnegative
  have hright := (habove (n + 1) hn1 b hblo hbhi).mp hpositive
  grind

/-- The 58 finite pairs and the n>=60 tail cover every admissible index. -/
theorem all_steps_from_finite_and_tail
    (critical separators : Nat → A) (left right : Nat → A → A) (lo hi : A)
    (hbelow : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (left k x < right k x ↔ x < critical k))
    (habove : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (right k x < left k x ↔ critical k < x))
    (hfinite : ∀ n : Nat, 2 ≤ n → n < 60 →
      lo < separators n ∧ separators n < hi ∧
      left n (separators n) < right n (separators n) ∧
      right (n + 1) (separators n) < left (n + 1) (separators n))
    (htail : ∀ n : Nat, 60 ≤ n → critical (n + 1) < critical n) :
    ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n := by
  intro n hn
  by_cases hsmall : n < 60
  · obtain ⟨hlo, hhi, hnegative, hpositive⟩ := hfinite n hn hsmall
    exact separator_orders critical left right lo hi (separators n) n hn
      hlo hhi hbelow habove hnegative hpositive
  · exact htail n (by omega)

/-- Adjacent strict decrease supplies every non-strict comparison of indices. -/
theorem antitone_of_steps (critical : Nat → A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (m n : Nat) (hm : 2 ≤ m) (hmn : m ≤ n) :
    critical n ≤ critical m := by
  have aux : ∀ k : Nat, ∀ j : Nat, 2 ≤ j → j ≤ k → critical k ≤ critical j := by
    intro k
    induction k with
    | zero =>
      intro j hj hjk
      omega
    | succ k ih =>
      intro j hj hjk
      by_cases hjprev : j ≤ k
      · have hk : 2 ≤ k := by omega
        have h1 := hstep k hk
        have h2 := ih j hj hjprev
        grind
      · have heq : j = k + 1 := by omega
        subst j
        grind
  exact aux n m hm hmn

/-- Adjacent strict decrease supplies every strict comparison of indices. -/
theorem strict_antitone_of_steps (critical : Nat → A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (m n : Nat) (hm : 2 ≤ m) (hmn : m < n) :
    critical n < critical m := by
  have hm1 : 2 ≤ m + 1 := by omega
  have hmn1 : m + 1 ≤ n := by omega
  have h1 := antitone_of_steps critical hstep (m + 1) n hm1 hmn1
  have h2 := hstep m hm
  grind

/-- The two strict sign laws force equality at the critical parameter. -/
theorem critical_value_equality (critical : Nat → A) (left right : Nat → A → A)
    (lo hi : A) (n : Nat) (hn : 2 ≤ n)
    (hlo : lo < critical n) (hhi : critical n < hi)
    (hbelow : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (left k x < right k x ↔ x < critical k))
    (habove : ∀ k : Nat, 2 ≤ k → ∀ x : A, lo < x → x < hi →
      (right k x < left k x ↔ critical k < x)) :
    left n (critical n) = right n (critical n) := by
  have h1 := hbelow n hn (critical n) hlo hhi
  have h2 := habove n hn (critical n) hlo hhi
  grind

/-- Complete first-failure classification; the upper endpoint is included. -/
theorem first_failure_iff (critical : Nat → A) (left right : Nat → A → A)
    (lo hi x : A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (habove : ∀ k : Nat, 2 ≤ k → ∀ y : A, lo < y → y < hi →
      (right k y < left k y ↔ critical k < y))
    (hxlo : lo < x) (hxhi : x < hi) (n : Nat) :
    FirstStrictFailure left right n x ↔
      2 ≤ n ∧ critical n < x ∧ (n = 2 ∨ x ≤ critical (n - 1)) := by
  constructor
  · intro hfirst
    obtain ⟨hn, hbad, hprior⟩ := hfirst
    refine ⟨hn, (habove n hn x hxlo hxhi).mp hbad, ?_⟩
    by_cases hn2 : n = 2
    · exact Or.inl hn2
    · apply Or.inr
      have hprev : 2 ≤ n - 1 := by omega
      have hprevn : n - 1 < n := by omega
      have hnot := hprior (n - 1) hprev hprevn
      have hsign := habove (n - 1) hprev x hxlo hxhi
      grind
  · intro hbound
    obtain ⟨hn, hbad, hlast⟩ := hbound
    refine ⟨hn, (habove n hn x hxlo hxhi).mpr hbad, ?_⟩
    intro m hm hmn hbadm
    have hsign := (habove m hm x hxlo hxhi).mp hbadm
    rcases hlast with hn2 | hlast
    · omega
    · have hprev : 2 ≤ n - 1 := by omega
      have hmprev : m ≤ n - 1 := by omega
      have horder := antitone_of_steps critical hstep m (n - 1) hm hmprev
      grind

/-- Minimality makes the first strict failure unique, independently of analysis. -/
theorem first_failure_unique (left right : Nat → A → A) (x : A) (m n : Nat)
    (hm : FirstStrictFailure left right m x)
    (hn : FirstStrictFailure left right n x) : m = n := by
  obtain ⟨hm2, hbadm, hpriorm⟩ := hm
  obtain ⟨hn2, hbadn, hpriorn⟩ := hn
  by_cases hmn : m < n
  · exact False.elim (hpriorn m hm2 hmn hbadm)
  · by_cases hnm : n < m
    · exact False.elim (hpriorm n hn2 hnm hbadn)
    · omega

/-- A strict failure persists at every later integer index. -/
theorem failure_persists (critical : Nat → A) (left right : Nat → A → A)
    (lo hi x : A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (habove : ∀ k : Nat, 2 ≤ k → ∀ y : A, lo < y → y < hi →
      (right k y < left k y ↔ critical k < y))
    (hxlo : lo < x) (hxhi : x < hi) (m n : Nat)
    (hm : 2 ≤ m) (hmn : m ≤ n) (hbad : right m x < left m x) :
    right n x < left n x := by
  have hn : 2 ≤ n := by omega
  have hroot := (habove m hm x hxlo hxhi).mp hbad
  have horder := antitone_of_steps critical hstep m n hm hmn
  apply (habove n hn x hxlo hxhi).mpr
  grind

/-- Equality at a_n is excluded: the first STRICT failure is exactly n+1. -/
theorem critical_value_first_next (critical : Nat → A) (left right : Nat → A → A)
    (lo hi : A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (habove : ∀ k : Nat, 2 ≤ k → ∀ y : A, lo < y → y < hi →
      (right k y < left k y ↔ critical k < y))
    (n : Nat) (hn : 2 ≤ n) (hlo : lo < critical n) (hhi : critical n < hi) :
    FirstStrictFailure left right (n + 1) (critical n) := by
  have hn1 : 2 ≤ n + 1 := by omega
  refine ⟨hn1, (habove (n + 1) hn1 (critical n) hlo hhi).mpr (hstep n hn), ?_⟩
  intro m hm hmn hbad
  have hmn' : m ≤ n := by omega
  have horder := antitone_of_steps critical hstep m n hm hmn'
  have hbadroot := (habove m hm (critical n) hlo hhi).mp hbad
  grind

/-- Parameters at or below the lower critical limit have no strict failures. -/
theorem at_or_below_lower_no_failure
    (critical : Nat → A) (left right : Nat → A → A) (lo hi lower x : A)
    (hroot : ∀ n : Nat, 2 ≤ n → lower < critical n)
    (habove : ∀ k : Nat, 2 ≤ k → ∀ y : A, lo < y → y < hi →
      (right k y < left k y ↔ critical k < y))
    (hxlo : lo < x) (hxhi : x < hi) (hx : x ≤ lower) :
    ∀ n : Nat, 2 ≤ n → ¬ right n x < left n x := by
  intro n hn hbad
  have h1 := hroot n hn
  have h2 := (habove n hn x hxlo hxhi).mp hbad
  grind

/-- A witness has a least admissible natural index; no decimal approximation enters. -/
theorem first_failure_exists_from_witness (left right : Nat → A → A) (x : A)
    (hex : ∃ n : Nat, 2 ≤ n ∧ right n x < left n x) :
    ∃ n : Nat, FirstStrictFailure left right n x := by
  have aux : ∀ N : Nat,
      (∃ n : Nat, 2 ≤ n ∧ n ≤ N ∧ right n x < left n x) →
      ∃ n : Nat, FirstStrictFailure left right n x := by
    intro N
    induction N with
    | zero =>
      intro h
      obtain ⟨n, hn, hnN, _⟩ := h
      omega
    | succ N ih =>
      intro h
      by_cases hearlier : ∃ n : Nat, 2 ≤ n ∧ n ≤ N ∧ right n x < left n x
      · exact ih hearlier
      · obtain ⟨n, hn, hnN, hbad⟩ := h
        refine ⟨n, hn, hbad, ?_⟩
        intro m hm hmn hbadm
        apply hearlier
        exact ⟨m, hm, by omega, hbadm⟩
  obtain ⟨n, hn, hbad⟩ := hex
  exact aux n ⟨n, hn, by omega, hbad⟩

/-- The order form of convergence to lower makes the classified intervals exhaustive. -/
theorem interval_cover_from_approach
    (critical : Nat → A) (left right : Nat → A → A) (lo hi lower x : A)
    (hstep : ∀ n : Nat, 2 ≤ n → critical (n + 1) < critical n)
    (habove : ∀ k : Nat, 2 ≤ k → ∀ y : A, lo < y → y < hi →
      (right k y < left k y ↔ critical k < y))
    (happroach : ∀ y : A, lower < y → y < hi →
      ∃ n : Nat, 2 ≤ n ∧ critical n < y)
    (hxlo : lo < x) (hxhi : x < hi) (hxlower : lower < x) :
    ∃ n : Nat, FirstStrictFailure left right n x ∧
      critical n < x ∧ (n = 2 ∨ x ≤ critical (n - 1)) := by
  obtain ⟨n, hn, hroot⟩ := happroach x hxlower hxhi
  have hbad := (habove n hn x hxlo hxhi).mpr hroot
  obtain ⟨k, hk⟩ := first_failure_exists_from_witness left right x ⟨n, hn, hbad⟩
  have hclassification := (first_failure_iff critical left right lo hi x
    hstep habove hxlo hxhi k).mp hk
  exact ⟨k, hk, hclassification.2.1, hclassification.2.2⟩

end LinearOrder

end ThresholdOrder61
