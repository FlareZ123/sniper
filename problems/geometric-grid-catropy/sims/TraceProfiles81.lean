import TracePairs9

namespace TraceProfiles81
open TracePairs9

-- Parikh counts, and the exact fixed-count splitting of the trace monoid.
def CountsEq (w v : List Nat) : Prop :=
  ∀ a, (projection a a w).length = (projection a a v).length

theorem pairLength (a b : Nat) (w : List Nat) (hne : a ≠ b) :
    (projection a b w).length = (projection a a w).length + (projection b b w).length := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    by_cases hxa : x = a
    · subst x
      simp [projection, hne, Nat.add_assoc, Nat.add_comm]
      simpa [projection] using ih
    · by_cases hxb : x = b
      · subst x
        simp [projection, hxa, Nat.add_comm, Nat.add_left_comm]
        simpa [projection] using ih
      · simpa [projection, hxa, hxb] using ih

theorem counts_pairLength (w v : List Nat) (h : CountsEq w v) (a b : Nat) :
    (projection a b w).length = (projection a b v).length := by
  by_cases hab : a = b
  · subst b; exact h a
  · rw [pairLength a b w hab, pairLength a b v hab, h a, h b]

theorem projection_append (a b : Nat) (w v : List Nat) :
    projection a b (w ++ v) = projection a b w ++ projection a b v := by
  simp [projection, List.filter_append]

theorem split_agree (D : Nat → Nat → Bool) (u v u' v' : List Nat)
    (hc : CountsEq u u') (h : Agree D (u ++ v) (u' ++ v')) :
    Agree D u u' ∧ Agree D v v' := by
  constructor <;> intro a b hab
  · have he := h a b hab
    rw [projection_append, projection_append] at he
    exact (List.append_inj he (counts_pairLength u u' hc a b)).1
  · have he := h a b hab
    rw [projection_append, projection_append] at he
    exact (List.append_inj he (counts_pairLength u u' hc a b)).2

theorem split_trace (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (u v u' v' : List Nat) (hc : CountsEq u u')
    (h : TraceEq D (u ++ v) (u' ++ v')) : TraceEq D u u' ∧ TraceEq D v v' := by
  obtain ⟨hu,hv⟩ := split_agree D u v u' v' hc (sound D hr hs _ _ h)
  exact ⟨complete D hr hs _ _ hu, complete D hr hs _ _ hv⟩

inductive BlockRel (R : List Nat → List Nat → Prop) : List (List Nat) → List (List Nat) → Prop where
  | nil : BlockRel R [] []
  | cons : R u v → BlockRel R us vs → BlockRel R (u::us) (v::vs)

theorem blocks_cancel (D : Nat → Nat → Bool)
    (hr : ∀ a, D a a = true) (hs : ∀ a b, D a b = D b a)
    (us vs : List (List Nat)) (hc : BlockRel CountsEq us vs)
    (h : TraceEq D us.flatten vs.flatten) : BlockRel (TraceEq D) us vs := by
  induction hc with
  | nil => exact BlockRel.nil
  | @cons u v us vs hc _ ih =>
    simp only [List.flatten_cons] at h
    obtain ⟨hu,hv⟩ := split_trace D hr hs u us.flatten v vs.flatten hc h
    exact BlockRel.cons hu (ih hv)

-- A pair-projection survives a substitution coupling after at most one
-- deletion on each side per changed input position. No representative
-- of the old trace has to be retained or reconstructed.
inductive Changes : List Nat → List Nat → Nat → Prop where
  | nil : Changes [] [] 0
  | same (a : Nat) : Changes w v k → Changes (a::w) (a::v) k
  | change (a b : Nat) : Changes w v k → Changes (a::w) (b::v) (k+1)

def CommonDeletion (u v : List Nat) (k : Nat) : Prop :=
  ∃ z : List Nat, z.Sublist u ∧ z.Sublist v ∧ u.length ≤ z.length + k ∧ v.length ≤ z.length + k

theorem commonDeletion_same (u v : List Nat) (k a : Nat) (h : CommonDeletion u v k) :
    CommonDeletion (a::u) (a::v) k := by
  obtain ⟨z,hu,hv,hlu,hlv⟩ := h
  exact ⟨a::z, hu.cons_cons a, hv.cons_cons a, by simp only [List.length_cons]; omega,
    by simp only [List.length_cons]; omega⟩

theorem projected_edits (a b : Nat) (w v : List Nat) (k : Nat) (h : Changes w v k) :
    CommonDeletion (projection a b w) (projection a b v) k := by
  induction h with
  | nil => exact ⟨[], List.Sublist.refl [], List.Sublist.refl [], by simp [projection], by simp [projection]⟩
  | @same w v k x _ ih =>
    simp only [projection, List.filter_cons] at ih ⊢
    split
    · exact commonDeletion_same _ _ _ _ ih
    · exact ih
  | @change w v k x y _ ih =>
    obtain ⟨z,hu,hv,hlu,hlv⟩ := ih
    simp only [projection, List.filter_cons] at hu hv hlu hlv ⊢
    split <;> split
    · exact ⟨z, hu.cons x, hv.cons y, by simp only [List.length_cons]; omega, by simp only [List.length_cons]; omega⟩
    · exact ⟨z, hu.cons x, hv, by simp only [List.length_cons]; omega, by omega⟩
    · exact ⟨z, hu, hv.cons y, by omega, by simp only [List.length_cons]; omega⟩
    · exact ⟨z, hu, hv, by omega, by omega⟩

def hamming : List Nat → List Nat → Nat
  | x::xs, y::ys => (if x = y then 0 else 1) + hamming xs ys
  | _, _ => 0

theorem changes_hamming (w v : List Nat) (hl : w.length = v.length) :
    Changes w v (hamming w v) := by
  induction w generalizing v with
  | nil =>
    cases v with
    | nil => exact Changes.nil
    | cons y ys => simp at hl
  | cons x xs ih =>
    cases v with
    | nil => simp at hl
    | cons y ys =>
      have ht : xs.length = ys.length := by simpa using hl
      by_cases he : x = y
      · subst y
        simpa [hamming] using Changes.same x (ih ys ht)
      · simpa [hamming, he, Nat.add_comm] using Changes.change x y (ih ys ht)

theorem hamming_projection (a b : Nat) (w v : List Nat) (hl : w.length = v.length) :
    CommonDeletion (projection a b w) (projection a b v) (hamming w v) :=
  projected_edits a b w v _ (changes_hamming w v hl)

#print axioms pairLength
#print axioms split_trace
#print axioms blocks_cancel
#print axioms projected_edits
#print axioms hamming_projection
end TraceProfiles81
