import Std
namespace EnColCooldown67

abbrev Letter := Option Bool

/-- The list is the already placed prefix, newest vertex first. -/
def cd (k : Nat) (c : Bool) : List Letter → Nat
  | [] => 0
  | a :: w => if a = some c then k else cd k c w - 1

theorem cd_le_k (k : Nat) (c : Bool) (w : List Letter) : cd k c w ≤ k := by
  induction w with
  | nil => simp [cd]
  | cons a w ih =>
    simp only [cd]
    split <;> omega

theorem cd_threshold (k t : Nat) (c : Bool) (w : List Letter) :
    cd k c w ≤ t ↔ ∀ i, i < k-t → w[i]? ≠ some (some c) := by
  induction w generalizing t with
  | nil => simp [cd]
  | cons a w ih =>
    by_cases ha : a = some c
    · subst a
      simp [cd]
      constructor
      · intro ht i hi
        omega
      · intro h
        by_cases ht : k ≤ t
        · exact ht
        · have hz := h 0 (by omega)
          simp at hz
    · simp [cd, ha]
      rw [ih (t+1)]
      constructor
      · intro h i hi
        cases i with
        | zero => simpa using ha
        | succ i =>
          have hlt : i < k-(t+1) := by omega
          simpa using h i hlt
      · intro h i hi
        have hs : i+1 < k-t := by omega
        simpa using h (i+1) hs

def PairLegal (k : Nat) (w : List Letter) : Prop :=
  ∀ i j c, i < j → j-i ≤ k → w[i]? = some (some c) → w[j]? ≠ some (some c)

def AppendAllowed (k : Nat) (a : Letter) (w : List Letter) : Prop :=
  ∀ c, a = some c → cd k c w = 0

theorem cd_zero (k : Nat) (c : Bool) (w : List Letter) :
    cd k c w = 0 ↔ ∀ i, i < k → w[i]? ≠ some (some c) := by
  simpa using cd_threshold k 0 c w

theorem pair_legal_cons (k : Nat) (a : Letter) (w : List Letter) :
    PairLegal k (a::w) ↔ PairLegal k w ∧ AppendAllowed k a w := by
  constructor
  · intro h
    constructor
    · intro i j c hij hj hi
      have h' := h (i+1) (j+1) c (by omega) (by omega) (by simpa using hi)
      simpa using h'
    · intro c ha
      rw [cd_zero]
      intro i hi
      have h' := h 0 (i+1) c (by omega) (by omega) (by simp [ha])
      simpa using h'
  · intro h i j c hij hj hi
    cases i with
    | zero =>
      have ha : a = some c := by simpa using hi
      cases j with
      | zero => omega
      | succ j =>
        have hz := (cd_zero k c w).mp (h.2 c ha)
        have ht := hz j (by omega)
        simpa using ht
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        have ht := h.1 i j c (by omega) (by omega) (by simpa using hi)
        simpa using ht

def Generated (k : Nat) : List Letter → Prop
  | [] => True
  | a::w => Generated k w ∧ AppendAllowed k a w

theorem generated_iff_pair_legal (k : Nat) (w : List Letter) :
    Generated k w ↔ PairLegal k w := by
  induction w with
  | nil => simp [Generated, PairLegal]
  | cons a w ih =>
    rw [pair_legal_cons]
    simp [Generated, ih]

#print axioms cd_threshold
#print axioms pair_legal_cons
#print axioms generated_iff_pair_legal
end EnColCooldown67
