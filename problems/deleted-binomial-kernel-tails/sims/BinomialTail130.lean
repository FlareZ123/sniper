import Std

/-!
Standalone support for the deleted-binomial alternating-tail proof.

Scope: all-parameter binomial bounds for the exceptional Bernstein coefficients;
positivity and index bookkeeping for the explicit factorial certificate; and
small exact checks of the literal source formulas.  The analytic identity between
the alternating coefficient sum and the factorial certificate is NOT proved here.
Consequently this module does not claim a full formalization of MO511146.

No native_decide, sorry, additional axioms, or external packages are used.
-/

namespace BinomialTail130

/-- Pascal's recursive definition of the ordinary binomial coefficient. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def sumN (n : Nat) (f : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | m + 1 => sumN m f + f m

def sumZ (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | m + 1 => sumZ m f + f m

def prodN (n : Nat) (f : Nat → Nat) : Nat :=
  match n with
  | 0 => 1
  | m + 1 => prodN m f * f m

theorem mulPositive {a b : Nat} (ha : 0 < a) (hb : 0 < b) : 0 < a * b := by
  cases a with
  | zero => omega
  | succ a =>
    rw [Nat.succ_mul]
    omega

theorem fact_positive (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    exact mulPositive (by omega) ih

theorem binom_zero (n : Nat) : binom n 0 = 1 := by
  cases n <;> rfl

theorem binom_one (n : Nat) : binom n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change binom n 0 + binom n 1 = n + 1
    rw [binom_zero, ih]
    omega

theorem binom_positive (n k : Nat) (hk : k ≤ n) : 0 < binom n k := by
  induction n generalizing k with
  | zero =>
    have h : k = 0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => rw [binom_zero]; decide
    | succ k =>
      have h := ih k (by omega)
      change 0 < binom n k + binom n (k + 1)
      omega

/-- Every nontrivial binomial coefficient is at least the top index. -/
theorem binomial_interior_lower (n k : Nat)
    (hk : 1 ≤ k) (hkn : k < n) : n ≤ binom n k := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      cases k with
      | zero =>
        rw [binom_one]
        omega
      | succ k =>
        have hleft := ih (k + 1) (by omega) (by omega)
        have hright := binom_positive n (k + 2) (by omega)
        change n + 1 ≤ binom n (k + 1) + binom n (k + 2)
        omega

/-- A stronger bound on the second interior of Pascal's triangle. -/
theorem binomial_second_region_lower (n k : Nat)
    (hn : 4 ≤ n) (hk : 2 ≤ k) (hkn : k + 2 ≤ n) :
    2 * (n - 1) ≤ binom n k := by
  cases n with
  | zero => omega
  | succ n =>
    cases k with
    | zero => omega
    | succ k =>
      have hleft := binomial_interior_lower n k (by omega) (by omega)
      have hright := binomial_interior_lower n (k + 1) (by omega) (by omega)
      change 2 * (n + 1 - 1) ≤ binom n k + binom n (k + 1)
      omega

theorem boundary_binomial_lower (L ell : Nat)
    (hL : 2 ≤ L) (hell : ell ≤ L - 2) (hodd : ell % 2 = 1) :
    2 * L ≤ binom (2 * L - 2) (ell + 1) := by
  have hr : 4 ≤ 2 * L - 2 := by omega
  have hk : 2 ≤ ell + 1 := by omega
  have hkn : ell + 1 + 2 ≤ 2 * L - 2 := by omega
  have h := binomial_second_region_lower (2 * L - 2) (ell + 1) hr hk hkn
  omega

theorem boundary_binomial_strict (L ell : Nat)
    (hL : 4 ≤ L) (hell : ell ≤ L - 2) (hodd : ell % 2 = 1) :
    2 * L < binom (2 * L - 2) (ell + 1) := by
  have hr : 4 ≤ 2 * L - 2 := by omega
  have hk : 2 ≤ ell + 1 := by omega
  have hkn : ell + 1 + 2 ≤ 2 * L - 2 := by omega
  have h := binomial_second_region_lower (2 * L - 2) (ell + 1) hr hk hkn
  omega

/-- Numerator after clearing the positive binomial denominator in the s=2 formula. -/
def boundaryNumerator (L ell : Nat) : Int :=
  (binom (2 * L - 2) (ell + 1) : Int) +
    if ell % 2 = 0 then ((2 * L : Nat) : Int) else -((2 * L : Nat) : Int)

def boundaryDenominator (L ell : Nat) : Nat :=
  (2 * L - 1) * (ell + 1) * binom (2 * L - 2) (ell + 1)

theorem boundary_numerator_nonnegative (L ell : Nat)
    (hL : 2 ≤ L) (hell : ell ≤ L - 2) :
    0 ≤ boundaryNumerator L ell := by
  unfold boundaryNumerator
  split
  · omega
  · have hodd : ell % 2 = 1 := by omega
    have h := boundary_binomial_lower L ell hL hell hodd
    omega

theorem boundary_numerator_zero_iff (L ell : Nat)
    (hL : 2 ≤ L) (hell : ell ≤ L - 2) :
    boundaryNumerator L ell = 0 ↔ L = 3 ∧ ell = 1 := by
  constructor
  · intro hz
    by_cases heven : ell % 2 = 0
    · simp only [boundaryNumerator, heven, if_true] at hz
      omega
    · have hodd : ell % 2 = 1 := by omega
      have hL3 : 3 ≤ L := by omega
      by_cases hL4 : 4 ≤ L
      · have hb := boundary_binomial_strict L ell hL4 hell hodd
        simp only [boundaryNumerator, heven, if_false] at hz
        omega
      · have heq : L = 3 := by omega
        constructor
        · exact heq
        · omega
  · intro h
    rcases h with ⟨rfl, rfl⟩
    decide

theorem boundary_denominator_positive (L ell : Nat)
    (hL : 2 ≤ L) (hell : ell ≤ L - 2) :
    0 < boundaryDenominator L ell := by
  have hb := binom_positive (2 * L - 2) (ell + 1) (by omega)
  exact mulPositive (mulPositive (by omega) (by omega)) hb

def weight (ell i j : Nat) : Nat :=
  if i = 0 ∧ j = 0 then (if ell % 2 = 0 then 2 else 0) else 1

def coefficient (s k e : Nat) : Nat :=
  if e = 0 then (k - 1) * (k - 1)
  else if e = 1 then (s - 1) * (2 * k - 3)
  else (s - 1) * (s - 2)

def summand (L s ell e v i j : Nat) : Nat :=
  let h := 2 * L - s - ell - 1
  binom e v * binom (h - e) i * binom (s - 1 - e) j * weight ell i j *
    fact (h + e - i - v) * fact (ell + i + j + v) * fact (s - 1 - e - j)

def inner (L s ell e : Nat) : Nat :=
  let h := 2 * L - s - ell - 1
  sumN (e + 1) (fun v =>
    sumN (h - e + 1) (fun i =>
      sumN (s - 1 - e + 1) (fun j => summand L s ell e v i j)))

def certificateNumerator (L s k ell : Nat) : Nat :=
  s * sumN 3 (fun e => coefficient s k e * inner L s ell e)

theorem sumN_single_le (f : Nat → Nat) (n i : Nat) (hi : i < n) :
    f i ≤ sumN n f := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    change f i ≤ sumN n f + f n
    by_cases heq : i = n
    · subst i
      omega
    · have h := ih i (by omega)
      omega

/-- All factorial indices have the exact common denominator degree 2L. -/
theorem factorial_index_balance (L s ell e v i j : Nat)
    (hs : 3 ≤ s) (hsL : s ≤ L) (hell : ell ≤ L - s)
    (he : e ≤ 2) (hv : v ≤ e)
    (hi : i ≤ 2 * L - s - ell - 1 - e) (hj : j ≤ s - 1 - e) :
    (2 * L - s - ell - 1 + e - i - v) +
      (ell + i + j + v) + (s - 1 - e - j) + 2 = 2 * L := by
  omega

theorem positive_summand (L s ell : Nat) (hs : 3 ≤ s) :
    0 < summand L s ell 0 0 0 1 := by
  let h := 2 * L - s - ell - 1
  have hb0 : 0 < binom 0 0 := by decide
  have hb1 : 0 < binom (h - 0) 0 := binom_positive _ _ (by omega)
  have hb2 : 0 < binom (s - 1 - 0) 1 := binom_positive _ _ (by omega)
  have hw : 0 < weight ell 0 1 := by simp [weight]
  have hf0 : 0 < fact (h + 0 - 0 - 0) := fact_positive _
  have hf1 : 0 < fact (ell + 0 + 1 + 0) := fact_positive _
  have hf2 : 0 < fact (s - 1 - 0 - 1) := fact_positive _
  exact mulPositive
    (mulPositive
      (mulPositive
        (mulPositive
          (mulPositive (mulPositive hb0 hb1) hb2) hw) hf0) hf1) hf2

theorem inner_positive (L s ell : Nat) (hs : 3 ≤ s) :
    0 < inner L s ell 0 := by
  let h := 2 * L - s - ell - 1
  have hj := sumN_single_le (fun j => summand L s ell 0 0 0 j)
    (s - 1 - 0 + 1) 1 (by omega)
  have hi := sumN_single_le
    (fun i => sumN (s - 1 - 0 + 1) (fun j => summand L s ell 0 0 i j))
    (h - 0 + 1) 0 (by omega)
  have hv := sumN_single_le
    (fun v => sumN (h - 0 + 1) (fun i =>
      sumN (s - 1 - 0 + 1) (fun j => summand L s ell 0 v i j)))
    (0 + 1) 0 (by decide)
  have hp := positive_summand L s ell hs
  change 0 < sumN (0 + 1) (fun v => sumN (h - 0 + 1) (fun i =>
    sumN (s - 1 - 0 + 1) (fun j => summand L s ell 0 v i j)))
  omega

/-- The literal integer numerator of the displayed factorial certificate is positive. -/
theorem certificate_positive (L s k ell : Nat)
    (hs : 3 ≤ s) (hsL : s ≤ L) (hk : 2 ≤ k) (hks : k ≤ s)
    (hell : ell ≤ L - s) : 0 < certificateNumerator L s k ell := by
  have hc : 0 < coefficient s k 0 := by
    change 0 < (k - 1) * (k - 1)
    exact mulPositive (by omega) (by omega)
  have hi := inner_positive L s ell hs
  have ht := mulPositive hc hi
  have hsum := sumN_single_le (fun e => coefficient s k e * inner L s ell e)
    3 0 (by decide)
  have hp : 0 < sumN 3 (fun e => coefficient s k e * inner L s ell e) := by omega
  exact mulPositive (by omega) hp

theorem certificate_denominator_positive (L : Nat) : 0 < fact (2 * L) :=
  fact_positive _

/- Literal source rational values are represented by numerator/denominator pairs.
   Denominators are positive for the checked source parameter ranges. -/

def sourceBNum (N a b : Nat) : Nat :=
  if b ≤ N then
    binom (2 * N) N * 2 ^ (2 * N - a - b + 1) * (b - a) ^ 2 * binom N a * binom N b
  else
    binom (2 * N) N * 2 ^ (N - a) * binom N a * (N + 1 - a)

def sourceBDen (N a b : Nat) : Nat :=
  if b ≤ N then (N + 1 - a) * (N + 1 - b) else N + 1

def deletedProduct (N a b : Nat) : Nat :=
  prodN (N + 2) (fun i => if i = a ∨ i = b then 1 else 2 * N + 2 - i)

def sourceYNum (N a b : Nat) : Nat := sourceBNum N a b * deletedProduct N a b

def normalizedYNum (L a b : Nat) : Nat :=
  binom (2 * L - 2) (L - 1) * 2 ^ (2 * L - a - 1) * binom L a *
    prodN (L + 1) (fun i => 2 * L - i) * (b - a) ^ 2 * binom L b

def normalizedYDen (L a b : Nat) : Nat :=
  L ^ 2 * (2 * L - a) * 2 ^ b * (2 * L - b)

theorem source_denominators_positive (N a b : Nat)
    (hN : 1 ≤ N) (hab : a < b) (hb : b ≤ N + 1) :
    0 < sourceBDen N a b ∧ 0 < normalizedYDen (N + 1) a b := by
  have hs : 0 < sourceBDen N a b := by
    unfold sourceBDen
    split
    · exact mulPositive (by omega) (by omega)
    · omega
  have hp (n : Nat) : 0 < 2 ^ n := by
    induction n with
    | zero => decide
    | succ n ih =>
      rw [Nat.pow_succ]
      exact mulPositive ih (by decide)
  have hn : 0 < (N + 1) ^ 2 := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    exact mulPositive (by omega) (by omega)
  have ht : 0 < normalizedYDen (N + 1) a b := by
    exact mulPositive (mulPositive (mulPositive hn (by omega)) (hp b)) (by omega)
  exact ⟨hs, ht⟩

theorem literal_source_normalization_through_four :
    ∀ n : Fin 4, let N := n.val + 1
      ∀ a : Fin (N + 1), ∀ b : Fin (N + 2), a.val < b.val →
        sourceYNum N a.val b.val * normalizedYDen (N + 1) a.val b.val =
        normalizedYNum (N + 1) a.val b.val * sourceBDen N a.val b.val := by
  decide

def sourceTailScaled (N a k : Nat) : Int :=
  let length := N + 2 - a - k
  sumZ length (fun j =>
    let b := a + k + j
    let numerator := sourceYNum N a b *
      prodN length (fun i => if i = j then 1 else sourceBDen N a (a + k + i))
    if j % 2 = 0 then (numerator : Int) else -(numerator : Int))

theorem literal_source_tails_through_four :
    ∀ n : Fin 4, let N := n.val + 1
      ∀ a : Fin (N + 1), ∀ k : Fin (N + 2),
        2 ≤ k.val → a.val + k.val ≤ N + 1 → 0 < sourceTailScaled N a.val k.val := by
  decide

end BinomialTail130
