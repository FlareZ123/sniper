import Std

/-!
Finite and arithmetic certificates for Agent 49's minimum-eleven manuscript.

Scope: this file checks the unbounded natural-number classification of a
three-positive adjacent 2-by-2 link; the finite scalar-budget inequalities
with exact denominator identities; the integer inverse/Schur/Gram data of
the last completion case; and the literal eleven-index obstruction.

It DOES NOT state or prove the universal theorem that every partial
covariance matrix on at most ten indices has a PSD completion. That theorem
also uses real Gram constructions, scalar-chain elimination, the five-level
kernel, and the finite multiplicity reduction explained in the manuscript.
The finite Gram equality below is integer data, not a disguised formal
proof of those analytic steps. No custom axioms or admissions are used.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MinEleven49

def Hit (a b : Nat) : Prop := b = 4 * a ∨ b = 6 * a

/-- The pattern with the upper-left corner absent cannot have three hits. -/
theorem missing_upper_left_impossible
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (had : Hit a d) (hbc : Hit b c) (hbd : Hit b d) : False := by
  rcases had with had | had <;>
    rcases hbc with hbc | hbc <;>
      rcases hbd with hbd | hbd <;> omega

/-- The pattern with the lower-right corner absent cannot have three hits. -/
theorem missing_lower_right_impossible
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (hac : Hit a c) (had : Hit a d) (hbc : Hit b c) : False := by
  rcases hac with hac | hac <;>
    rcases had with had | had <;>
      rcases hbc with hbc | hbc <;> omega

/-- The hard staircase is always H in increasing order on both sides. -/
theorem hard_pattern
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (hac : Hit a c) (hbc : Hit b c) (hbd : Hit b d) :
    2 * b = 3 * a ∧ c = 6 * a ∧ d = 9 * a := by
  rcases hac with hac | hac <;>
    rcases hbc with hbc | hbc <;>
      rcases hbd with hbd | hbd <;> omega

/-- The other staircase has the 8/3 missing quotient. -/
theorem free_pattern
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (hac : Hit a c) (had : Hit a d) (hbd : Hit b d) :
    2 * b = 3 * a ∧ c = 4 * a ∧ d = 6 * a := by
  rcases hac with hac | hac <;>
    rcases had with had | had <;>
      rcases hbd with hbd | hbd <;> omega

theorem hard_missing_pair_is_nine
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (hac : Hit a c) (hbc : Hit b c) (hbd : Hit b d) :
    a ∣ d ∧ d = 9 * a ∧ ¬ Hit a d := by
  obtain ⟨hb, hc, hd⟩ := hard_pattern a b c d hab hcd hac hbc hbd
  refine ⟨?_, hd, ?_⟩
  · exact ⟨9, by omega⟩
  · intro had
    rcases had with h | h <;> omega

theorem free_missing_pair_incomparable
    (a b c d : Nat) (hab : a < b) (hcd : c < d)
    (hac : Hit a c) (had : Hit a d) (hbd : Hit b d) :
    ¬ b ∣ c ∧ ¬ c ∣ b := by
  obtain ⟨hb, hc, hd⟩ := free_pattern a b c d hab hcd hac had hbd
  have hbpos : 0 < b := by omega
  have hbc : b < c := by omega
  have hratio : 3 * c = 8 * b := by omega
  constructor
  · intro hdiv
    obtain ⟨k, hk⟩ := hdiv
    have hm : (3 * k) * b = 8 * b := by
      simpa [hk, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hratio
    have hbad : 3 * k = 8 := Nat.mul_right_cancel hbpos hm
    omega
  · intro hdiv
    have hle : c ≤ b := Nat.le_of_dvd hbpos hdiv
    omega

/-- Exact integer encoding of 360 times the scalar-side variance budget. -/
def budget (l g : Nat) : Nat :=
  if g = 0 then 240 * (l + 1) / (l + 2)
  else 180 * (l + g + 1) / (l + g + 2)

/-- Division in budget is exact over every parameter range used below. -/
theorem budget_denominator_exact :
    ∀ l g : Fin 5, l.val + g.val ≤ 4 →
      budget l.val g.val * (l.val + g.val + 2) =
        if g.val = 0 then 240 * (l.val + 1)
        else 180 * (l.val + g.val + 1) := by
  decide

theorem budget_below_360 :
    ∀ l g : Fin 5, l.val + g.val ≤ 4 →
      budget l.val g.val ≤ 200 := by
  decide

theorem three_block_budgets :
    ∀ l g r h : Fin 5,
      l.val + g.val + r.val + h.val ≤ 4 →
      budget l.val g.val + budget r.val h.val ≤ 360 := by
  decide

/-- Central singleton gaps leave enough variance for the rank-one coupling. -/
theorem central_gap_budgets :
    ∀ l g₁ g₂ g₃ r : Fin 3,
      l.val + g₁.val + g₂.val + g₃.val + r.val = 2 →
      0 < g₂.val →
      budget l.val g₁.val ≤ 180 ∧ budget r.val g₃.val ≤ 180 := by
  decide

/-- All other placements except the two balanced outer arms pass the product test. -/
theorem no_central_gap_product :
    ∀ l g₁ g₂ g₃ r : Fin 3,
      l.val + g₁.val + g₂.val + g₃.val + r.val = 2 →
      g₂.val = 0 →
      ¬ (l.val = 1 ∧ r.val = 1 ∧
         g₁.val = 0 ∧ g₂.val = 0 ∧ g₃.val = 0) →
      43200 ≤ (360 - budget l.val g₁.val) *
        (360 - budget r.val g₃.val) := by
  decide

theorem easy_outer_product :
    43200 ≤ (360 - 120) * (360 - 160) := by
  decide

theorem easy_middle_residual :
    180 ≤ 360 - 160 := by
  decide

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n + 1, f => sumN n f + f n

def dot (n : Nat) (a b : Nat → Int) : Int :=
  sumN n (fun k => a k * b k)

def prod (n : Nat) (A B : Nat → Nat → Int) (i j : Nat) : Int :=
  sumN n (fun k => A i k * B k j)

def trans (A : Nat → Nat → Int) (i j : Nat) : Int := A j i

/-- Four times the positive outer residual block. -/
def outer4 : Nat → Nat → Int
  | 0, 0 => 3
  | 0, 1 => 1
  | 1, 0 => 1
  | 1, 1 => 3
  | _, _ => 0

/-- Twice its inverse. -/
def inverse2 : Nat → Nat → Int
  | 0, 0 => 3
  | 0, 1 => -1
  | 1, 0 => -1
  | 1, 1 => 3
  | _, _ => 0

def hard2 : Nat → Nat → Int
  | 0, 0 => 1
  | 0, 1 => 0
  | 1, 0 => 1
  | 1, 1 => 1
  | _, _ => 0

def leftCorrection8 : Nat → Nat → Int
  | 0, 0 => 4
  | 0, 1 => 2
  | 1, 0 => 2
  | 1, 1 => 3
  | _, _ => 0

def rightCorrection8 : Nat → Nat → Int
  | 0, 0 => 3
  | 0, 1 => 2
  | 1, 0 => 2
  | 1, 1 => 4
  | _, _ => 0

theorem outer_inverse_integer_identity :
    ∀ i j : Fin 2,
      prod 2 outer4 inverse2 i.val j.val =
        if i = j then 8 else 0 := by
  decide

theorem left_schur_integer_identity :
    ∀ i j : Fin 2,
      prod 2 (trans hard2) (prod 2 inverse2 hard2) i.val j.val =
        leftCorrection8 i.val j.val := by
  decide

theorem right_schur_integer_identity :
    ∀ i j : Fin 2,
      prod 2 hard2 (prod 2 inverse2 (trans hard2)) i.val j.val =
        rightCorrection8 i.val j.val := by
  decide

/-- The four integer vectors whose Gram matrix is eight times the residual. -/
def gramVector : Nat → Nat → Int
  | 0, 0 => 2
  | 0, 1 => 0
  | 1, 0 => 1
  | 1, 1 => 2
  | 2, 0 => 2
  | 2, 1 => 1
  | 3, 0 => 0
  | 3, 1 => 2
  | _, _ => 0

def residual8 : Nat → Nat → Int
  | 0, 0 => 4
  | 0, 1 => 2
  | 0, 2 => 4
  | 0, 3 => 0
  | 1, 0 => 2
  | 1, 1 => 5
  | 1, 2 => 4
  | 1, 3 => 4
  | 2, 0 => 4
  | 2, 1 => 4
  | 2, 2 => 5
  | 2, 3 => 2
  | 3, 0 => 0
  | 3, 1 => 4
  | 3, 2 => 2
  | 3, 3 => 4
  | _, _ => 0

def central8 (i j : Nat) : Int :=
  if i / 2 = j / 2 then
    if i = j then 8 else 4
  else if i < 2 then 4 * hard2 i (j - 2)
  else 4 * hard2 j (i - 2)

def corrections8 (i j : Nat) : Int :=
  if i < 2 ∧ j < 2 then leftCorrection8 i j
  else if 2 ≤ i ∧ 2 ≤ j then rightCorrection8 (i - 2) (j - 2)
  else 0

theorem central_schur_assembly :
    ∀ i j : Fin 4,
      central8 i.val j.val - corrections8 i.val j.val =
        residual8 i.val j.val := by
  decide

theorem final_four_vector_gram :
    ∀ i j : Fin 4,
      dot 2 (gramVector i.val) (gramVector j.val) =
        residual8 i.val j.val := by
  decide

def index11 : Nat → Nat
  | 0 => 3
  | 1 => 18
  | 2 => 72
  | 3 => 108
  | 4 => 432
  | 5 => 648
  | 6 => 2592
  | 7 => 3888
  | 8 => 15552
  | 9 => 93312
  | 10 => 559872
  | _ => 0

def coeffA : Nat → Int
  | 0 => -185
  | 1 => 370
  | 2 => -240
  | 3 => -315
  | 4 => 500
  | 5 => 0
  | 6 => -448
  | 7 => 192
  | 8 => 192
  | 9 => -128
  | 10 => 64
  | _ => 0

def coeffB : Nat → Int
  | 0 => -80
  | 1 => 160
  | 2 => 180
  | 3 => -420
  | 4 => 0
  | 5 => 500
  | 6 => -336
  | 7 => -256
  | 8 => 444
  | 9 => -296
  | 10 => 148
  | _ => 0

def Comparable11 (i j : Nat) : Prop :=
  index11 i ∣ index11 j ∨ index11 j ∣ index11 i

/-- Twice the fixed kernel, with unknown entries provisionally replaced by zero. -/
def covariance2 (i j : Nat) : Int :=
  if i = j then 2
  else if Hit (index11 i) (index11 j) ∨ Hit (index11 j) (index11 i)
    then 1 else 0

def doubledKnownVariance (a : Nat → Int) : Int :=
  sumN 11 (fun i => sumN 11 (fun j => a i * a j * covariance2 i j))

theorem eleven_indices_positive_distinct :
    (∀ i : Fin 11, 0 < index11 i.val) ∧
    (∀ i j : Fin 11, index11 i.val = index11 j.val → i = j) := by
  decide

theorem eleven_unknown_pairs :
    ∀ i j : Fin 11, i.val < j.val →
      (¬ Comparable11 i.val j.val ↔
        (i.val = 2 ∧ j.val = 3) ∨
        (i.val = 4 ∧ j.val = 5) ∨
        (i.val = 6 ∧ j.val = 7)) := by
  decide

/-- Every unknown covariance cancels between the two literal quadratic forms. -/
theorem eleven_unknown_cancellation :
    ∀ i j : Fin 11, ¬ Comparable11 i.val j.val →
      coeffA i.val * coeffA j.val + coeffB i.val * coeffB j.val = 0 := by
  decide

theorem eleven_first_constant :
    doubledKnownVariance coeffA = 31284 := by
  decide

theorem eleven_second_constant :
    doubledKnownVariance coeffB = -38784 := by
  decide

theorem eleven_sum_negative :
    doubledKnownVariance coeffA + doubledKnownVariance coeffB = -7500 := by
  decide

#print axioms hard_pattern
#print axioms free_missing_pair_incomparable
#print axioms budget_denominator_exact
#print axioms three_block_budgets
#print axioms no_central_gap_product
#print axioms final_four_vector_gram
#print axioms eleven_unknown_cancellation
#print axioms eleven_sum_negative

end MinEleven49
