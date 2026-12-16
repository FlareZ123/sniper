import Std
namespace StarSearch42

def allowed (n : Nat) : Bool := n == 0 || n == 1 || n == 3 || n == 7

def possible (n u : Nat) : Bool :=
  n <= 7 && (allowed n || (n == 2 && u >= 1) ||
    (n == 4 && u >= 3) || (n == 5 && u >= 2) || (n == 6 && u >= 1))

theorem allowed_eq (n : Nat) : allowed n = true ↔ n = 0 ∨ n = 1 ∨ n = 3 ∨ n = 7 := by
  simp only [allowed, Bool.or_eq_true, beq_iff_eq]
  omega

theorem possible_iff (n u : Nat) : possible n u = true ↔
    ∃ k : Nat, n ≤ k ∧ k ≤ n + u ∧ allowed k = true := by
  simp only [possible, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq,
    decide_eq_true_eq, allowed_eq]
  constructor
  · intro h
    by_cases h0 : n = 0
    · exact ⟨0, by omega, by omega, by omega⟩
    by_cases h1 : n = 1
    · exact ⟨1, by omega, by omega, by omega⟩
    by_cases h3 : n ≤ 3
    · exact ⟨3, by omega, by omega, by omega⟩
    exact ⟨7, by omega, by omega, by omega⟩
  · rintro ⟨k, hnk, hku, hk⟩
    omega

def positives : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + positives bs

theorem positives_le_length (bs : List Bool) : positives bs ≤ bs.length := by
  induction bs with
  | nil => simp [positives]
  | cons b bs ih => cases b <;> simp [positives] <;> omega

theorem positives_zero_iff (bs : List Bool) : positives bs = 0 ↔ true ∉ bs := by
  induction bs with
  | nil => simp [positives]
  | cons b bs ih => cases b <;> simp [positives, ih]

theorem pruning_sound (n : Nat) (bs : List Bool) (h : allowed (n + positives bs) = true) :
    possible n bs.length = true := by
  apply (possible_iff n bs.length).2
  exact ⟨n + positives bs, by omega, by have := positives_le_length bs; omega, h⟩

theorem violated_needs_positive (n : Nat) (bs : List Bool)
    (hbad : allowed n = false) (hok : allowed (n + positives bs) = true) : true ∈ bs := by
  by_cases hn : true ∈ bs
  · exact hn
  · have hz := (positives_zero_iff bs).2 hn
    simp [hz, hbad] at hok

def firstTrue : List Bool → Option Nat
  | [] => none
  | true :: _ => some 0
  | false :: bs => (firstTrue bs).map Nat.succ

theorem firstTrue_exists (bs : List Bool) (h : true ∈ bs) : ∃ i, firstTrue bs = some i := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    cases b with
    | true => exact ⟨0, rfl⟩
    | false =>
      have ht : true ∈ bs := by simpa using h
      obtain ⟨i, hi⟩ := ih ht
      exact ⟨i+1, by simp [firstTrue, hi]⟩

theorem firstTrue_unique (bs : List Bool) (i j : Nat)
    (hi : firstTrue bs = some i) (hj : firstTrue bs = some j) : i = j := by
  rw [hi] at hj
  exact Option.some.inj hj

theorem partition_has_branch (n : Nat) (bs : List Bool)
    (hbad : allowed n = false) (hok : allowed (n + positives bs) = true) :
    ∃ i, firstTrue bs = some i :=
  firstTrue_exists bs (violated_needs_positive n bs hbad hok)

#print axioms possible_iff
#print axioms pruning_sound
#print axioms partition_has_branch
#print axioms firstTrue_unique
end StarSearch42
