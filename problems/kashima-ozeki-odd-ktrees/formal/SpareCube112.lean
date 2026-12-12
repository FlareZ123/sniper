import Std

namespace SpareCube112

/-- A pattern fixes some coordinates and leaves `none` coordinates free. -/
def subcube : List (Option Bool) → List (List Bool)
  | [] => [[]]
  | some b :: p => (subcube p).map (fun xs => b :: xs)
  | none :: p => (subcube p).map (fun xs => false :: xs) ++
                 (subcube p).map (fun xs => true :: xs)

def free : List (Option Bool) → Nat
  | [] => 0
  | some _ :: p => free p
  | none :: p => free p + 1

def cube (n : Nat) := subcube (List.replicate n none)

theorem subcube_length (p : List (Option Bool)) :
    (subcube p).length = 2 ^ free p := by
  induction p with
  | nil => rfl
  | cons h t ih =>
    cases h with
    | none => simp [subcube, free, ih, Nat.pow_succ, Nat.mul_two]
    | some b => simp [subcube, free, ih]

theorem free_replicate (n : Nat) : free (List.replicate n none) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, free, ih]

theorem prepend_nodup (b : Bool) {xs : List (List Bool)} (h : xs.Nodup) :
    (xs.map (fun ys => b :: ys)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons] at h ⊢
    constructor
    · intro hm
      obtain ⟨y, hy, he⟩ := List.mem_map.mp hm
      have he' : y = x := (List.cons.inj he).2
      exact h.1 (he' ▸ hy)
    · exact ih h.2

theorem subcube_nodup (p : List (Option Bool)) : (subcube p).Nodup := by
  induction p with
  | nil => simp [subcube]
  | cons h t ih =>
    cases h with
    | some b => exact prepend_nodup b ih
    | none =>
      simp only [subcube, List.nodup_append]
      refine ⟨prepend_nodup false ih, prepend_nodup true ih, ?_⟩
      intro a ha b hb he
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp ha
      obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hb
      cases he

theorem cube_length (n : Nat) : (cube n).length = 2 ^ n := by
  simp [cube, subcube_length, free_replicate]

/-- Exact cardinality union bound, no probability or independence hypothesis. -/
theorem uncovered (n : Nat) (ps : List (List (Option Bool)))
    (h : (ps.map (fun p => 2 ^ free p)).sum < 2 ^ n) :
    ∃ x ∈ cube n, x ∉ ps.flatMap subcube := by
  classical
  by_cases hn : ∃ x ∈ cube n, x ∉ ps.flatMap subcube
  · exact hn
  · have hsub : cube n ⊆ ps.flatMap subcube := by
      intro x hx
      by_cases hnx : x ∈ ps.flatMap subcube
      · exact hnx
      · exact False.elim (hn ⟨x, hx, hnx⟩)
    have hnodup : (cube n).Nodup := subcube_nodup (List.replicate n none)
    have hle := List.Nodup.length_le_of_subset hnodup hsub
    rw [cube_length, List.length_flatMap] at hle
    simp only [subcube_length] at hle
    omega

/-- In a two-spare-color leaf cube, the m occupied rows each exclude
    at most two vertices, and the k+1-m other rows at most one. -/
theorem leaf_threshold (k m : Nat) (hm : m ≤ k + 1)
    (h : k + 1 + m < 2 ^ m) :
    2 * m + (k + 1 - m) < 2 ^ m := by omega

/-- If two bit pairs differ, at least one avoids any prescribed pair. -/
theorem one_avoids (a b t : Bool × Bool) (h : a ≠ b) : a ≠ t ∨ b ≠ t := by
  by_cases ha : a = t
  · exact Or.inr (fun hb => h (ha.trans hb.symm))
  · exact Or.inl ha

abbrev addPair (a b : Bool × Bool) : Bool × Bool := (a.1 ^^ b.1, a.2 ^^ b.2)

theorem xor_solve (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  cases a <;> cases b <;> decide

theorem xor_solve_left (a b : Bool) : ((b ^^ a) ^^ a) = b := by
  cases a <;> cases b <;> decide

theorem xor_flip_right {a b c d : Bool} (ha : a ≠ b) (hc : c ≠ d) :
    (a ^^ c) = (b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem xor_change_right {a b c : Bool} (h : a ≠ b) : (a ^^ c) ≠ (b ^^ c) := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem xor_change_left {a b c : Bool} (h : a ≠ b) : (c ^^ a) ≠ (c ^^ b) := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem xor_opposite {a b c target : Bool} (h : b ≠ c) :
    (a ^^ b) = target ∨ (a ^^ c) = target := by
  cases a <;> cases b <;> cases c <;> cases target <;> simp_all

/-- Two distinct face factors: a prescribed parity bit can be obtained
    while avoiding a forbidden value in the two private-color bits.
    `ha`, `hb` are the outer-row parities; `pa`, `pb` are the two
    private-color bits of the new-vertex row. -/
theorem two_factor {A B : Type} (ha : A → Bool) (hb : B → Bool)
    (pa : A → Bool × Bool) (pb : B → Bool × Bool)
    (hsa : ∀ t, ∃ a, ha a = t) (hsb : ∀ t, ∃ b, hb b = t)
    (a0 a1 : A) (b0 b1 : B)
    (haa : (pa a0).1 ≠ (pa a1).1)
    (hbb : (pb b0).2 ≠ (pb b1).2)
    (hbi : (pb b0).1 = (pb b1).1)
    (targetH : Bool) (targetP : Bool × Bool) :
    ∃ a b, (ha a ^^ hb b) = targetH ∧ addPair (pa a) (pb b) ≠ targetP := by
  by_cases hA : ha a0 = ha a1
  · obtain ⟨b, hb'⟩ := hsb (ha a0 ^^ targetH)
    have he0 : (ha a0 ^^ hb b) = targetH := by rw [hb', xor_solve]
    have he1 : (ha a1 ^^ hb b) = targetH := by rw [← hA, he0]
    have hd : addPair (pa a0) (pb b) ≠ addPair (pa a1) (pb b) := by
      intro he
      exact xor_change_right haa (congrArg Prod.fst he)
    rcases one_avoids _ _ targetP hd with h | h
    · exact ⟨a0, b, he0, h⟩
    · exact ⟨a1, b, he1, h⟩
  · by_cases hB : hb b0 = hb b1
    · obtain ⟨a, ha'⟩ := hsa (targetH ^^ hb b0)
      have he0 : (ha a ^^ hb b0) = targetH := by rw [ha', xor_solve_left]
      have he1 : (ha a ^^ hb b1) = targetH := by rw [← hB, he0]
      have hd : addPair (pa a) (pb b0) ≠ addPair (pa a) (pb b1) := by
        intro he
        exact xor_change_left hbb (congrArg Prod.snd he)
      rcases one_avoids _ _ targetP hd with h | h
      · exact ⟨a, b0, he0, h⟩
      · exact ⟨a, b1, he1, h⟩
    · rcases xor_opposite (a := ha a0) (target := targetH) hB with he | he
      · have he' : (ha a1 ^^ hb b1) = targetH := (xor_flip_right hA hB).symm.trans he
        have hd : addPair (pa a0) (pb b0) ≠ addPair (pa a1) (pb b1) := by
          intro h
          have hp := congrArg Prod.fst h
          change ((pa a0).1 ^^ (pb b0).1) = ((pa a1).1 ^^ (pb b1).1) at hp
          rw [← hbi] at hp
          exact xor_change_right haa hp
        rcases one_avoids _ _ targetP hd with h | h
        · exact ⟨a0, b0, he, h⟩
        · exact ⟨a1, b1, he', h⟩
      · have he' : (ha a1 ^^ hb b0) = targetH := (xor_flip_right hA (Ne.symm hB)).symm.trans he
        have hd : addPair (pa a0) (pb b1) ≠ addPair (pa a1) (pb b0) := by
          intro h
          have hp := congrArg Prod.fst h
          change ((pa a0).1 ^^ (pb b1).1) = ((pa a1).1 ^^ (pb b0).1) at hp
          rw [← hbi] at hp
          exact xor_change_right haa hp
        rcases one_avoids _ _ targetP hd with h | h
        · exact ⟨a0, b1, he, h⟩
        · exact ⟨a1, b0, he', h⟩

#print axioms subcube_length
#print axioms subcube_nodup
#print axioms cube_length
#print axioms uncovered
#print axioms leaf_threshold
#print axioms two_factor
end SpareCube112
