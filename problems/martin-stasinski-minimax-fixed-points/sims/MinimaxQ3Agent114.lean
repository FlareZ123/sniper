import Lean

/-! Finite combinatorial and gate-cancellation core of the coloured-cycle proof.
No external axioms. The infinite probability/Poisson arguments are in the manuscript.
The insertion index represents (previous position, unused colour) in lexicographic
order; for n>0 it has exactly n*k possibilities at step k+1. -/
namespace MinimaxQ3Agent114

inductive Choice where
  | insertion : Nat → Choice
  | singleton : Nat → Choice
  deriving DecidableEq, Repr

def choices (n k : Nat) : List Choice :=
  (List.range (n*k)).map Choice.insertion ++ (List.range n).map Choice.singleton

def good (c : Nat) : Choice → Bool
  | .insertion _ => true
  | .singleton i => decide (c ≤ i)

def avoids (c : Nat) (h : List Choice) : Bool := h.all (good c)

def histories (n : Nat) : Nat → List (List Choice)
  | 0 => [[]]
  | k+1 => (histories n k).flatMap (fun h => (choices n k).map (fun x => x::h))

def totalCount (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => totalCount n k * (n*(k+1))

def avoidCount (n c : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => avoidCount n c k * (n*(k+1)-c)

theorem filter_range_ge_length (m c : Nat) :
    ((List.range m).filter (fun i => decide (c ≤ i))).length = m-c := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.range_succ, List.filter_append, List.length_append, ih]
    by_cases h : c ≤ m
    · simp [h]; omega
    · simp [h]; omega

theorem choices_length (n k : Nat) : (choices n k).length = n*(k+1) := by
  simp [choices, Nat.mul_add]

theorem good_choices_length (n k c : Nat) (hc : c ≤ n) :
    ((choices n k).filter (good c)).length = n*(k+1)-c := by
  have h : (List.range (n*k)).filter (fun _ => true) = List.range (n*k) := by
    apply List.filter_eq_self.mpr
    simp
  simp [choices, List.filter_append, List.filter_map, Function.comp_def, good,
    h, filter_range_ge_length, Nat.mul_add]
  omega

theorem bad_choices_length (n k c : Nat) (hc : c ≤ n) :
    ((choices n k).filter (fun x => !(good c x))).length = c := by
  have h : ((List.range n).filter (fun i => decide (i < c))).length = c := by
    induction n with
    | zero => simp at hc; simp [hc]
    | succ n ih =>
      rw [List.range_succ, List.filter_append, List.length_append]
      by_cases hl : c ≤ n
      · have hh := ih hl
        have hn : ¬ n < c := by omega
        simp [hh, hn]
      · have he : c = n+1 := by omega
        subst c
        have he : (List.range n).filter (fun i => decide (i < n+1)) = List.range n := by
          apply List.filter_eq_self.mpr
          intro i hi
          have h := List.mem_range.mp hi
          simp; omega
        rw [he]
        simp
  have h0 : (List.range (n*k)).filter (fun _ => false) = [] := by simp
  have he : (fun i : Nat => !decide (c ≤ i)) = (fun i : Nat => decide (i < c)) := by
    funext i
    by_cases h : c ≤ i
    · have h2 : ¬ i < c := by omega
      simp [h, h2]
    · have h2 : i < c := by omega
      simp [h, h2]
  simp [choices, List.filter_append, List.filter_map, Function.comp_def, good, h0, he, h]

/-- Actual list enumeration, not only a product of formal factors. -/
theorem extend_length {α : Type} (hs : List (List α)) (cs : List α) :
    (hs.flatMap (fun h => cs.map (fun x => x::h))).length = hs.length * cs.length := by
  induction hs with
  | nil => simp
  | cons h hs ih => simp [List.flatMap_cons, ih, Nat.add_mul, Nat.add_comm]

/-- Count histories whose earlier choices and last choice satisfy the predicate. -/
theorem extend_filtered_length {α : Type} (p : α → Bool) (hs : List (List α)) (cs : List α) :
    ((hs.flatMap (fun h => cs.map (fun x => x::h))).filter (fun h => h.all p)).length =
      (hs.filter (fun h => h.all p)).length * (cs.filter p).length := by
  induction hs with
  | nil => simp
  | cons h hs ih =>
    simp only [List.flatMap_cons, List.filter_append, List.length_append, ih, List.filter_cons]
    cases hh : h.all p <;>
      simp [List.filter_map, Function.comp_def, hh, Nat.add_mul, Nat.add_comm]

theorem histories_length (n k : Nat) : (histories n k).length = totalCount n k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [histories, totalCount, extend_length, choices_length, ih]

theorem avoiding_histories_length (n c k : Nat) (hc : c ≤ n) :
    ((histories n k).filter (avoids c)).length = avoidCount n c k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change ((histories n (k+1)).filter (fun h => h.all (good c))).length = avoidCount n c (k+1)
    change ((histories n k).filter (fun h => h.all (good c))).length = avoidCount n c k at ih
    simp only [histories, avoidCount, extend_filtered_length, ih, good_choices_length _ _ _ hc]

/-- First forbidden colour at the last insertion, with all prior choices allowed. -/
def firstForbiddenLast (c : Nat) : List Choice → Bool
  | [] => false
  | x::h => !(good c x) && avoids c h

theorem extend_first_count (c : Nat) (hs : List (List Choice)) (cs : List Choice) :
    ((hs.flatMap (fun h => cs.map (fun x => x::h))).filter (firstForbiddenLast c)).length =
      (hs.filter (avoids c)).length * (cs.filter (fun x => !(good c x))).length := by
  induction hs with
  | nil => simp
  | cons h hs ih =>
    simp only [List.flatMap_cons, List.filter_append, List.length_append, ih, List.filter_cons]
    cases hh : avoids c h <;>
      simp [List.filter_map, Function.comp_def, firstForbiddenLast, hh, Nat.add_mul, Nat.add_comm]

theorem first_hit_history_count (n c k : Nat) (hc : c ≤ n) :
    ((histories n (k+1)).filter (firstForbiddenLast c)).length = avoidCount n c k * c := by
  simp only [histories, extend_first_count, avoiding_histories_length _ _ _ hc,
    bad_choices_length _ _ _ hc]

/-- The numerators telescope under the common denominator for the next step. -/
theorem avoidance_first_hit_partition (n c k : Nat) (hc : c ≤ n) :
    avoidCount n c (k+1) + avoidCount n c k * c = avoidCount n c k * (n*(k+1)) := by
  have h : c ≤ n*(k+1) := by
    rw [Nat.mul_add, Nat.mul_one]; omega
  rw [avoidCount, ← Nat.mul_add, Nat.sub_add_cancel h]

theorem all_colours_avoided_zero (n k : Nat) : avoidCount n n (k+1) = 0 := by
  induction k with
  | zero => simp [avoidCount]
  | succ k ih =>
    rw [show avoidCount n n (k+1+1) = avoidCount n n (k+1) * (n*(k+1+1)-n) from rfl, ih, Nat.zero_mul]

theorem total_positive (n k : Nat) (hn : 0 < n) : 0 < totalCount n k := by
  induction k with
  | zero => simp [totalCount]
  | succ k ih => exact Nat.mul_pos ih (Nat.mul_pos hn (by omega))

theorem one_colour_avoid_positive (n k : Nat) (hn : 1 < n) : 0 < avoidCount n 1 k := by
  induction k with
  | zero => simp [avoidCount]
  | succ k ih =>
    apply Nat.mul_pos ih
    rw [Nat.mul_add, Nat.mul_one]; omega

/-- Coefficient numerator for Sibuya mass at k+1. Its denominator is totalCount n (k+1).
    The recurrence is the exact scaled binomial-coefficient recurrence. -/
def massNum (n k : Nat) : Nat := avoidCount n 1 k

theorem mass_recurrence (n k : Nat) : massNum n (k+1) = massNum n k * (n*(k+1)-1) := rfl

theorem mass_identification (n k : Nat) (hn : 0 < n) :
    ((histories n (k+1)).filter (firstForbiddenLast 1)).length = massNum n k := by
  rw [first_hit_history_count n 1 k (by omega), Nat.mul_one, massNum]

/-! The gate maps are actual AND probabilities A on the input probability domain.
O is the complement dual. The probabilistic construction supplies inverse conditions
for P (deterministic/binomial gate) and S (Sibuya or tilted Sibuya gate). -/

def dual {α : Type} (C A : α → α) (x : α) : α := C (A (C x))

def minimax {α : Type} (C A : α → α) (x : α) : α := dual C A (A x)

theorem dual_comp {α : Type} (C A B : α → α) (hc : ∀ x, C (C x) = x) (x : α) :
    dual C (fun y => A (B y)) x = dual C A (dual C B x) := by
  simp [dual, hc]

theorem complement_inverse {α : Type} (C P S : α → α) (hc : ∀ x, C (C x) = x)
    (h₁ : ∀ x, P (dual C S x) = x) (h₂ : ∀ x, dual C S (P x) = x) :
    (∀ x, dual C P (S x) = x) ∧ (∀ x, S (dual C P x) = x) := by
  constructor
  · intro x
    have hh := congrArg C (h₁ (C x))
    simpa [dual, hc] using hh
  · intro x
    have hh := congrArg C (h₂ (C x))
    simpa [dual, hc] using hh

theorem both_composite_gates_minimax {α : Type} (C P S : α → α)
    (hc : ∀ x, C (C x) = x)
    (h₁ : ∀ x, P (dual C S x) = x) (h₂ : ∀ x, dual C S (P x) = x) (x : α) :
    minimax C (fun y => P (S y)) x = x ∧ minimax C (fun y => S (P y)) x = x := by
  obtain ⟨h₃, h₄⟩ := complement_inverse C P S hc h₁ h₂
  constructor
  · unfold minimax
    rw [dual_comp C P S hc, h₂, h₃]
  · unfold minimax
    rw [dual_comp C S P hc, h₃, h₂]

/-- Word composition of complementary inverse pairs; dual partner order reverses. -/
theorem dual_pair_compose {α : Type} (C P S Q T : α → α)
    (hc : ∀ x, C (C x) = x)
    (hp₁ : ∀ x, P (dual C S x) = x) (hp₂ : ∀ x, dual C S (P x) = x)
    (hq₁ : ∀ x, Q (dual C T x) = x) (hq₂ : ∀ x, dual C T (Q x) = x) :
    (∀ x, (fun y => P (Q y)) (dual C (fun y => T (S y)) x) = x) ∧
      (∀ x, dual C (fun y => T (S y)) ((fun y => P (Q y)) x) = x) := by
  constructor
  · intro x
    rw [dual_comp C T S hc]
    change P (Q (dual C T (dual C S x))) = x
    rw [hq₁, hp₁]
  · intro x
    rw [dual_comp C T S hc]
    change dual C T (dual C S (P (Q x))) = x
    rw [hp₂, hq₂]

#print axioms choices_length
#print axioms good_choices_length
#print axioms bad_choices_length
#print axioms extend_length
#print axioms extend_filtered_length
#print axioms histories_length
#print axioms avoiding_histories_length
#print axioms first_hit_history_count
#print axioms avoidance_first_hit_partition
#print axioms all_colours_avoided_zero
#print axioms total_positive
#print axioms one_colour_avoid_positive
#print axioms mass_recurrence
#print axioms mass_identification
#print axioms dual_comp
#print axioms complement_inverse
#print axioms both_composite_gates_minimax
#print axioms dual_pair_compose

end MinimaxQ3Agent114
