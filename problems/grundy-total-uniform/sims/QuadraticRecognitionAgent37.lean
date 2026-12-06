import Std

/-! Literal legal total sequences on arbitrary bipartitions. This kernel file
    establishes the adversarial one-edge-deletion family used for the query
    lower bound, not a formalization of finite-projective coordinatization. -/
namespace Agent37

variable {V : Type}
def Covered (adj : V → V → Prop) (xs : List V) (x : V) : Prop :=
  ∃ v ∈ xs, adj v x

def LegalFrom (adj : V → V → Prop) (prior : List V) : List V → Prop
  | [] => True
  | v :: tail => (∃ x, adj v x ∧ ¬ Covered adj prior x) ∧
      LegalFrom adj (v :: prior) tail

def TotalSequence (adj : V → V → Prop) (xs : List V) : Prop :=
  LegalFrom adj [] xs ∧ ∀ x, Covered adj xs x

def Uniform (adj : V → V → Prop) : Prop :=
  ∃ k : Nat, ∀ xs, TotalSequence adj xs → xs.length = k

variable {L R : Type}
def K : Sum L R → Sum L R → Prop
  | .inl _, .inr _ => True
  | .inr _, .inl _ => True
  | _, _ => False

def deleted (u : L) (v : R) : Sum L R → Sum L R → Prop
  | .inl a, .inr b => ¬ (a = u ∧ b = v)
  | .inr b, .inl a => ¬ (a = u ∧ b = v)
  | _, _ => False

theorem K_symmetric (x y : Sum L R) : K x y ↔ K y x := by
  cases x <;> cases y <;> simp [K]

theorem K_loopless (x : Sum L R) : ¬ K x x := by cases x <;> simp [K]

theorem deleted_symmetric (u : L) (v : R) (x y : Sum L R) :
    deleted u v x y ↔ deleted u v y x := by
  cases x <;> cases y <;> simp [deleted]

theorem deleted_loopless (u : L) (v : R) (x : Sum L R) :
    ¬ deleted u v x x := by cases x <;> simp [deleted]

theorem K_legal_length (xs : List (Sum L R))
    (h : LegalFrom K [] xs) : xs.length ≤ 2 := by
  cases xs with
  | nil => simp
  | cons a xs =>
    cases xs with
    | nil => simp
    | cons b xs =>
      cases xs with
      | nil => simp
      | cons c xs =>
        simp only [LegalFrom] at h
        rcases h with ⟨_, ⟨x, hx, hn⟩, ⟨y, hy, hm⟩, _⟩
        exfalso
        cases a <;> cases b <;> cases c <;> cases x <;> cases y <;>
          simp_all [K, Covered]

theorem K_total_length (l : L) (_r : R) (xs : List (Sum L R))
    (h : TotalSequence K xs) : xs.length = 2 := by
  have hu := K_legal_length xs h.1
  cases xs with
  | nil => exact False.elim (by simpa [Covered] using h.2 (.inl l))
  | cons a xs =>
    cases xs with
    | nil => exact False.elim (by simpa [Covered, K_loopless] using h.2 a)
    | cons b xs => simp only [List.length_cons] at hu ⊢; omega

theorem K_uniform (l : L) (r : R) : Uniform (K : Sum L R → Sum L R → Prop) :=
  ⟨2, fun xs h => K_total_length l r xs h⟩

theorem deleted_two (u a : L) (v b : R) (ha : a ≠ u) (hb : b ≠ v) :
    TotalSequence (deleted u v) [.inl a, .inr b] := by
  constructor
  · simp only [LegalFrom, and_true]
    constructor
    · exact ⟨.inr b, by simp [deleted, ha], by simp [Covered]⟩
    · exact ⟨.inl a, by simp [deleted, ha], by simp [Covered, deleted]⟩
  · intro x
    cases x with
    | inl x => exact ⟨.inr b, by simp, by simp [deleted, hb]⟩
    | inr x => exact ⟨.inl a, by simp, by simp [deleted, ha]⟩

theorem deleted_three (u a : L) (v b : R) (ha : a ≠ u) (hb : b ≠ v) :
    TotalSequence (deleted u v) [.inl u, .inl a, .inr b] := by
  constructor
  · simp only [LegalFrom, and_true]
    refine ⟨⟨.inr b, ?_, ?_⟩, ⟨.inr v, ?_, ?_⟩, ⟨.inl a, ?_, ?_⟩⟩ <;>
      simp [deleted, Covered, ha, hb]
  · intro x
    cases x with
    | inl x => exact ⟨.inr b, by simp, by simp [deleted, hb]⟩
    | inr x => exact ⟨.inl a, by simp, by simp [deleted, ha]⟩

theorem deleted_not_uniform (u a : L) (v b : R) (ha : a ≠ u) (hb : b ≠ v) :
    ¬ Uniform (deleted u v) := by
  rintro ⟨k, hk⟩
  have h2 := hk _ (deleted_two u a v b ha hb)
  have h3 := hk _ (deleted_three u a v b ha hb)
  simp only [List.length_cons, List.length_nil] at h2 h3
  omega

theorem deleted_no_isolate (u a : L) (v b : R) (ha : a ≠ u) (hb : b ≠ v)
    (x : Sum L R) : ∃ y, deleted u v x y := by
  cases x with
  | inl x => exact ⟨.inr b, by simp [deleted, hb]⟩
  | inr x => exact ⟨.inl a, by simp [deleted, ha]⟩

#print axioms K_uniform
#print axioms deleted_not_uniform
#print axioms deleted_no_isolate
end Agent37
