import Std

namespace TracePairs9

def projection (a b : Nat) (w : List Nat) : List Nat :=
  w.filter (fun x => x == a || x == b)

def Agree (D : Nat → Nat → Bool) (w v : List Nat) : Prop :=
  ∀ a b, D a b = true → projection a b w = projection a b v

inductive TraceEq (D : Nat → Nat → Bool) : List Nat → List Nat → Prop where
  | refl (w) : TraceEq D w w
  | swap (a b : Nat) (w : List Nat) (h : D a b = false) :
      TraceEq D (a::b::w) (b::a::w)
  | cons (a : Nat) : TraceEq D w v → TraceEq D (a::w) (a::v)
  | trans : TraceEq D w v → TraceEq D v u → TraceEq D w u

-- A dependent pair cannot distinguish an adjacent independent swap.
theorem swap_projection (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (a b c d : Nat) (w : List Nat) (hab : D a b = false) (hcd : D c d = true) :
    projection c d (a::b::w) = projection c d (b::a::w) := by
  have hnot : ¬ ((a = c ∨ a = d) ∧ (b = c ∨ b = d)) := by
    rintro ⟨ha,hb⟩
    rcases ha with ha|ha <;> rcases hb with hb|hb <;> subst_vars
    · rw [hr] at hab; contradiction
    · rw [hcd] at hab; contradiction
    · rw [hs, hcd] at hab; contradiction
    · rw [hr] at hab; contradiction
  simp only [projection, List.filter_cons, Bool.or_eq_true, beq_iff_eq]
  split <;> split <;> simp_all

theorem sound (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (w v : List Nat) (h : TraceEq D w v) : Agree D w v := by
  induction h with
  | refl => intro a b h; rfl
  | swap a b w h => intro c d hcd; exact swap_projection D hr hs a b c d w h hcd
  | cons a h ih =>
    intro c d hcd
    simp only [projection, List.filter_cons]
    have he := ih c d hcd
    simp only [projection] at he
    rw [he]
  | trans h1 h2 ih1 ih2 => intro a b hab; exact (ih1 a b hab).trans (ih2 a b hab)

-- A letter whose dependent projections all start with it can be bubbled
-- to the front of a representative using only independent swaps.
theorem front (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (a : Nat) (v : List Nat)
    (h : ∀ b, D a b = true → ∃ z, projection a b v = a::z) :
    ∃ z, TraceEq D v (a::z) := by
  induction v with
  | nil =>
    obtain ⟨z,hz⟩ := h a (hr a)
    simp [projection] at hz
  | cons b v ih =>
    by_cases hab : a = b
    · subst b
      exact ⟨v, TraceEq.refl _⟩
    · have hD : D a b = false := by
        cases hdb : D a b with
        | false => rfl
        | true =>
          obtain ⟨z,hz⟩ := h b hdb
          simp [projection] at hz
          exact False.elim (hab hz.1.symm)
      have hDb : D b a = false := by rw [hs, hD]
      have ht : ∀ d, D a d = true → ∃ z, projection a d v = a::z := by
        intro d hd
        have hbd : b ≠ d := by
          intro he
          subst d
          rw [hD] at hd
          contradiction
        obtain ⟨z,hz⟩ := h d hd
        exact ⟨z, by simpa [projection, Ne.symm hab, hbd] using hz⟩
      obtain ⟨z,hz⟩ := ih ht
      exact ⟨b::z, TraceEq.trans (TraceEq.cons b hz) (TraceEq.swap b a z hDb)⟩

theorem symm (D : Nat → Nat → Bool)
    (hs : ∀ a b, D a b = D b a) (w v : List Nat) (h : TraceEq D w v) :
    TraceEq D v w := by
  induction h with
  | refl => exact TraceEq.refl _
  | swap a b w h => exact TraceEq.swap b a w (by rw [hs]; exact h)
  | cons a _ ih => exact TraceEq.cons a ih
  | trans _ _ ih1 ih2 => exact TraceEq.trans ih2 ih1

theorem complete (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (w v : List Nat) (h : Agree D w v) : TraceEq D w v := by
  induction w generalizing v with
  | nil =>
    cases v with
    | nil => exact TraceEq.refl _
    | cons b v =>
      have he := h b b (hr b)
      simp [projection] at he
  | cons a w ih =>
    have hfront : ∀ b, D a b = true → ∃ z, projection a b v = a::z := by
      intro b hb
      refine ⟨projection a b w, ?_⟩
      have he := h a b hb
      simpa [projection] using he.symm
    obtain ⟨z,hz⟩ := front D hr hs a v hfront
    have ha := sound D hr hs v (a::z) hz
    have hwz : Agree D w z := by
      intro c d hcd
      have he := (h c d hcd).trans (ha c d hcd)
      simp only [projection, List.filter_cons] at he ⊢
      split at he <;> simp_all
    exact TraceEq.trans (TraceEq.cons a (ih z hwz)) (symm D hs v (a::z) hz)

theorem trace_iff_pair_projections (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (w v : List Nat) : TraceEq D w v ↔ Agree D w v :=
  ⟨sound D hr hs w v, complete D hr hs w v⟩

#print axioms swap_projection
#print axioms front
#print axioms trace_iff_pair_projections
end TracePairs9
