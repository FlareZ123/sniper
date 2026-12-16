import Std

namespace EdgeDomaticGap21

abbrev Edge (n : Nat) := Fin n × Fin n

def incident {n : Nat} (e : Edge n) (v : Fin n) : Prop := e.1 = v ∨ e.2 = v

def touch {n : Nat} (e f : Edge n) : Prop :=
  e.1 = f.1 ∨ e.1 = f.2 ∨ e.2 = f.1 ∨ e.2 = f.2

-- Closed line-graph neighborhoods: the edge itself is included via touch.
theorem cover_to_domatic {n k : Nat} (E : Edge n → Prop) (C : Fin n → Prop)
    (col : Edge n → Fin k)
    (cover : ∀ e, E e → C e.1 ∨ C e.2)
    (allColors : ∀ v, C v → ∀ c, ∃ f, E f ∧ incident f v ∧ col f = c) :
    ∀ e, E e → ∀ c, ∃ f, E f ∧ touch e f ∧ col f = c := by
  intro e he c
  rcases cover e he with hc | hc
  · obtain ⟨f,hf,hi,hcolor⟩ := allColors e.1 hc c
    refine ⟨f,hf,?_,hcolor⟩
    rcases hi with h | h
    · exact Or.inl h.symm
    · exact Or.inr (Or.inl h.symm)
  · obtain ⟨f,hf,hi,hcolor⟩ := allColors e.2 hc c
    refine ⟨f,hf,?_,hcolor⟩
    rcases hi with h | h
    · exact Or.inr (Or.inr (Or.inl h.symm))
    · exact Or.inr (Or.inr (Or.inr h.symm))

def cyc (u v : Fin 6) : Bool :=
  decide (u.val < v.val) && (decide (u.val+1=v.val) || (u==0 && v==5))
def chords (u v : Fin 6) : Bool := decide (u.val+3=v.val)
def original (u v : Fin 6) : Bool := cyc u v || chords u v

def colorA (u v : Fin 6) : Bool := (u==1 && v==2) || (u==4 && v==5)
def colorB (u v : Fin 6) : Bool := !(colorA u v)

def touches (u v a b : Fin 6) : Bool := u==a || u==b || v==a || v==b

def degree (p : Fin 6 → Fin 6 → Bool) (v : Fin 6) : Nat :=
  ((List.finRange 6).flatMap (fun a => (List.finRange 6).map (fun b => (a,b)))).countP
    (fun e => p e.1 e.2 && (e.1==v || e.2==v))

-- The root is the simple graph K_{3,3}, on even and odd residues.
theorem root_exact : ∀ u v : Fin 6,
    original u v = (decide (u.val < v.val) && decide (u.val%2 ≠ v.val%2)) := by decide

theorem matching_disjoint : ∀ u v : Fin 6, chords u v = true → cyc u v = false := by decide

theorem root_min_degree_three : ∀ v : Fin 6, degree original v = 3 := by decide
theorem removed_perfect_matching : ∀ v : Fin 6, degree chords v = 1 := by decide
theorem remaining_min_degree_two : ∀ v : Fin 6, degree cyc v = 2 := by decide

-- Color A and its complement in the remaining C6 each dominate that C6.
theorem residual_A_dominates : ∀ u v : Fin 6, cyc u v = true →
    ∃ a b : Fin 6, cyc a b = true ∧ colorA a b = true ∧ touches u v a b = true := by decide

theorem residual_B_dominates : ∀ u v : Fin 6, cyc u v = true →
    ∃ a b : Fin 6, cyc a b = true ∧ colorB a b = true ∧ touches u v a b = true := by decide

-- But the deleted edge (0,3) is not dominated by A.
theorem missing_deleted_edge : chords 0 3 = true ∧
    (∀ a b : Fin 6, cyc a b = true → colorA a b = true → touches 0 3 a b = false) := by decide

-- It is a maximal independent edge set: it is a matching and dominates.
theorem removed_dominates : ∀ u v : Fin 6, original u v = true →
    ∃ a b : Fin 6, chords a b = true ∧ touches u v a b = true := by decide

-- Numeric obligations in the corrected splitting proof.
theorem enough_private_edges (k internal privateCount : Nat)
    (hk : 1 ≤ k) (hp : 1 ≤ privateCount) (hd : k ≤ internal + privateCount) :
    k - min internal (k-1) ≤ privateCount := by omega

theorem sharp_line_degree (D a b : Nat) (h : D + 2 ≤ a + b) :
    (D+1)/2 + 1 ≤ max a b := by omega

#print axioms enough_private_edges
#print axioms sharp_line_degree
#print axioms cover_to_domatic
#print axioms root_exact
#print axioms matching_disjoint
#print axioms root_min_degree_three
#print axioms removed_perfect_matching
#print axioms remaining_min_degree_two
#print axioms residual_A_dominates
#print axioms residual_B_dominates
#print axioms missing_deleted_edge
#print axioms removed_dominates

end EdgeDomaticGap21
