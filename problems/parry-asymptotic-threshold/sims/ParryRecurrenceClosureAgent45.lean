import Std

/-!
Generic finite-to-infinite closure for the ordinary Parry recurrence.
Agent45, 2026-12-04. Std only; no external packages or native computation.

Theorems here verify recurrence algebra and the propagation of a finite
integer certificate. They do not prove that a particular Parry sequence has
the required recurrence, or supply/check an unlisted numerical seed table.
-/

namespace ParryClosureAudit

/-- An m-term block bounded below by C remains so if every error is <= C. -/
theorem stable_block
    (T e : Nat → Int) (m start : Nat) (C : Int)
    (hm : 1 ≤ m)
    (hrec : ∀ n, m ≤ n → T n = T (n - 1) + T (n - m) - e n)
    (herr : ∀ n, m ≤ n → e n ≤ C)
    (hblock : ∀ n, start ≤ n → n < start + m → C ≤ T n) :
    ∀ n, start ≤ n → C ≤ T n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
      intro hstart
      by_cases hbase : n < start + m
      · exact hblock n hstart hbase
      have hlarge : m ≤ n := by omega
      have hpred_small : n - 1 < n := by omega
      have hlag_small : n - m < n := by omega
      have hpred_start : start ≤ n - 1 := by omega
      have hlag_start : start ≤ n - m := by omega
      have hp := ih (n - 1) hpred_small hpred_start
      have hl := ih (n - m) hlag_small hlag_start
      have he := herr n hlarge
      have hr := hrec n hlarge
      omega

/-- The finite prefix and a stable seed block imply global nonnegativity. -/
theorem nonnegative_closure
    (T e : Nat → Int) (m start : Nat) (C : Int)
    (hm : 1 ≤ m) (hC : 0 ≤ C)
    (hrec : ∀ n, m ≤ n → T n = T (n - 1) + T (n - m) - e n)
    (herr : ∀ n, m ≤ n → e n ≤ C)
    (hprefix : ∀ n, n < start + m → 0 ≤ T n)
    (hblock : ∀ n, start ≤ n → n < start + m → C ≤ T n) :
    (∀ n, 0 ≤ T n) ∧ (∀ n, start ≤ n → C ≤ T n) := by
  have htail := stable_block T e m start C hm hrec herr hblock
  refine ⟨?_, htail⟩
  intro n
  by_cases hfinite : n < start + m
  · exact hprefix n hfinite
  · have hs : start ≤ n := by omega
    have h := htail n hs
    omega

/-- The requested error-at-most-two form, including m=1 and start=0. -/
theorem error_two_closure
    (T e : Nat → Int) (m start : Nat)
    (hm : 1 ≤ m)
    (hrec : ∀ n, m ≤ n → T n = T (n - 1) + T (n - m) - e n)
    (herr : ∀ n, m ≤ n → e n ≤ 2)
    (hprefix : ∀ n, n < start + m → 0 ≤ T n)
    (hblock : ∀ n, start ≤ n → n < start + m → 2 ≤ T n) :
    (∀ n, 0 ≤ T n) ∧ (∀ n, start ≤ n → 2 ≤ T n) :=
  nonnegative_closure T e m start 2 hm (by omega) hrec herr hprefix hblock

/-- Exact cross-multiplied recurrence; num and den need not be positive here. -/
theorem integer_difference_recurrence
    (A S indicator : Nat → Int) (num den : Int) (m : Nat)
    (hA : ∀ n, m ≤ n → A n = A (n - 1) + A (n - m))
    (hS : ∀ n, m ≤ n → S n = S (n - 1) + S (n - m) + 1 + indicator n) :
    ∀ n, m ≤ n →
      num * A n - den * S n =
        (num * A (n - 1) - den * S (n - 1)) +
        (num * A (n - m) - den * S (n - m)) - den * (1 + indicator n) := by
  intro n hn
  rw [hA n hn, hS n hn]
  simp only [Int.mul_add, Int.mul_one]
  omega

/-- A nonnegative denominator and a 0/1 indicator give error at most 2*den. -/
theorem scaled_error_bound (den i : Int) (hden : 0 ≤ den) (hi : i ≤ 1) :
    den * (1 + i) ≤ 2 * den := by
  have hsum : 1 + i ≤ 2 := by omega
  have h := Int.mul_le_mul_of_nonneg_left hsum hden
  simpa only [Int.mul_comm den 2] using h

/-- Integer cross-product certificate; a positive den gives its rational reading. -/
theorem integer_cross_closure
    (A S indicator : Nat → Int) (num den : Int) (m start : Nat)
    (hm : 1 ≤ m) (hden : 0 ≤ den)
    (hA : ∀ n, m ≤ n → A n = A (n - 1) + A (n - m))
    (hS : ∀ n, m ≤ n → S n = S (n - 1) + S (n - m) + 1 + indicator n)
    (hind : ∀ n, m ≤ n → indicator n ≤ 1)
    (hprefix : ∀ n, n < start + m → den * S n ≤ num * A n)
    (hblock : ∀ n, start ≤ n → n < start + m →
      2 * den ≤ num * A n - den * S n) :
    (∀ n, den * S n ≤ num * A n) ∧
    (∀ n, start ≤ n → 2 * den ≤ num * A n - den * S n) := by
  let T : Nat → Int := fun n => num * A n - den * S n
  let e : Nat → Int := fun n => den * (1 + indicator n)
  have hrec : ∀ n, m ≤ n → T n = T (n - 1) + T (n - m) - e n :=
    integer_difference_recurrence A S indicator num den m hA hS
  have herr : ∀ n, m ≤ n → e n ≤ 2 * den := by
    intro n hn
    exact scaled_error_bound den (indicator n) hden (hind n hn)
  have hfinite : ∀ n, n < start + m → 0 ≤ T n := by
    intro n hn
    have h := hprefix n hn
    dsimp [T]
    omega
  have hC : 0 ≤ 2 * den := by omega
  have result := nonnegative_closure T e m start (2 * den) hm hC
    hrec herr hfinite hblock
  refine ⟨?_, result.2⟩
  intro n
  have h := result.1 n
  dsimp [T] at h
  omega

/-- Natural input sequences, with all subtractions kept in Int rather than Nat. -/
theorem natural_cross_closure
    (A S indicator : Nat → Nat) (num den m start : Nat)
    (hm : 1 ≤ m)
    (hA : ∀ n, m ≤ n → A n = A (n - 1) + A (n - m))
    (hS : ∀ n, m ≤ n → S n = S (n - 1) + S (n - m) + 1 + indicator n)
    (hind : ∀ n, m ≤ n → indicator n ≤ 1)
    (hprefix : ∀ n, n < start + m → den * S n ≤ num * A n)
    (hblock : ∀ n, start ≤ n → n < start + m →
      den * S n + 2 * den ≤ num * A n) :
    (∀ n, den * S n ≤ num * A n) ∧
    (∀ n, start ≤ n → den * S n + 2 * den ≤ num * A n) := by
  let AI : Nat → Int := fun n => (A n : Int)
  let SI : Nat → Int := fun n => (S n : Int)
  let II : Nat → Int := fun n => (indicator n : Int)
  have hAI : ∀ n, m ≤ n → AI n = AI (n - 1) + AI (n - m) := by
    intro n hn
    exact congrArg (fun x : Nat => (x : Int)) (hA n hn)
  have hSI : ∀ n, m ≤ n → SI n = SI (n - 1) + SI (n - m) + 1 + II n := by
    intro n hn
    exact congrArg (fun x : Nat => (x : Int)) (hS n hn)
  have hII : ∀ n, m ≤ n → II n ≤ 1 := by
    intro n hn
    exact Int.ofNat_le.mpr (hind n hn)
  have hden : 0 ≤ (den : Int) := by omega
  have hfinite : ∀ n, n < start + m → (den : Int) * SI n ≤ (num : Int) * AI n := by
    intro n hn
    exact Int.ofNat_le.mpr (hprefix n hn)
  have hseed : ∀ n, start ≤ n → n < start + m →
      2 * (den : Int) ≤ (num : Int) * AI n - (den : Int) * SI n := by
    intro n hs hn
    have h : (den : Int) * SI n + 2 * (den : Int) ≤ (num : Int) * AI n :=
      Int.ofNat_le.mpr (hblock n hs hn)
    omega
  have result := integer_cross_closure AI SI II (num : Int) (den : Int) m start
    hm hden hAI hSI hII hfinite hseed
  refine ⟨?_, ?_⟩
  · intro n
    exact Int.ofNat_le.mp (result.1 n)
  · intro n hs
    have h := result.2 n hs
    have hcross : (den : Int) * SI n + 2 * (den : Int) ≤ (num : Int) * AI n := by omega
    exact Int.ofNat_le.mp hcross

#print axioms stable_block
#print axioms nonnegative_closure
#print axioms error_two_closure
#print axioms integer_difference_recurrence
#print axioms scaled_error_bound
#print axioms integer_cross_closure
#print axioms natural_cross_closure

#check error_two_closure
#check integer_cross_closure
#check natural_cross_closure

end ParryClosureAudit
