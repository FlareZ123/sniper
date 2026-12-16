import Std

namespace RetainedRank85

/-- Exact additive-order-rank relation for any odd primary cyclic factor. -/
def AddRank (a b c : Nat) : Prop :=
  (a = b ∧ c ≤ a) ∨ (a < b ∧ c = b) ∨ (b < a ∧ c = a)

def WordRank : List Nat → Nat → Prop
  | [], t => t = 0
  | a :: xs, t => ∃ s, WordRank xs s ∧ AddRank a s t

theorem add_comm (a b c : Nat) : AddRank a b c ↔ AddRank b a c := by
  simp [AddRank]
  omega

theorem add_upper {a b c k : Nat} (ha : a ≤ k) (hb : b ≤ k)
    (h : AddRank a b c) : c ≤ k := by
  rcases h with ⟨_, h⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> omega

theorem add_max {a b : Nat} : AddRank a b (max a b) := by
  unfold AddRank
  omega

theorem add_dominant {a b c : Nat} (h : b < a) : AddRank a b c ↔ c = a := by
  unfold AddRank
  omega

theorem rank_word_upper (xs : List Nat) (t k : Nat)
    (hxs : ∀ a ∈ xs, a ≤ k) (ht : WordRank xs t) : t ≤ k := by
  induction xs generalizing t with
  | nil => simp [WordRank] at ht; omega
  | cons a xs ih =>
    rcases ht with ⟨s, hs, hadd⟩
    apply add_upper (hxs a (by simp)) _ hadd
    apply ih s (fun b hb => hxs b (by simp [hb])) hs

theorem rank_word_exists_bounded (xs : List Nat) (k : Nat)
    (hxs : ∀ a ∈ xs, a ≤ k) : ∃ t, t ≤ k ∧ WordRank xs t := by
  induction xs with
  | nil => exact ⟨0, Nat.zero_le _, rfl⟩
  | cons a xs ih =>
    obtain ⟨s, hs, hw⟩ := ih (fun b hb => hxs b (by simp [hb]))
    exact ⟨max a s, Nat.max_le.mpr ⟨hxs a (by simp), hs⟩, s, hw, add_max⟩

/-- A designated maximum letter always realizes that maximum. -/
theorem one_max (xs : List Nat) (k : Nat)
    (hxs : ∀ a ∈ xs, a ≤ k) : WordRank (k :: xs) k := by
  obtain ⟨s, hs, hw⟩ := rank_word_exists_bounded xs k hxs
  exact ⟨s, hw, by unfold AddRank; omega⟩

/-- Two maximal letters can reach every lower retained rank, regardless of
    the remaining lower letters. -/
theorem two_max (xs : List Nat) (k t : Nat)
    (hxs : ∀ a ∈ xs, a ≤ k) (ht : t ≤ k) : WordRank (k :: k :: xs) t := by
  exact ⟨k, one_max xs k hxs, Or.inl ⟨rfl, ht⟩⟩

/-- With one strictly dominant letter, cancellation to a smaller rank is impossible. -/
theorem unique_max (xs : List Nat) (k t : Nat)
    (hxs : ∀ a ∈ xs, a < k) (hk : 0 < k) (hw : WordRank (k :: xs) t) : t = k := by
  obtain ⟨s, hs, ha⟩ := hw
  have hbound := rank_word_upper xs s (k - 1) (fun a h => by have := hxs a h; omega) hs
  exact (add_dominant (by omega)).mp ha

/-- A strictly increasing relabeling preserves the exact binary rank relation. -/
theorem rank_embedding (f : Nat → Nat)
    (hf : ∀ a b, a < b → f a < f b) (a b c : Nat) :
    AddRank (f a) (f b) (f c) ↔ AddRank a b c := by
  have lt_iff (x y : Nat) : f x < f y ↔ x < y := by
    constructor
    · intro h
      by_cases hxy : x < y
      · exact hxy
      · have hyx : y ≤ x := by omega
        rcases Nat.eq_or_lt_of_le hyx with heq | hlt
        · subst y; omega
        · have := hf y x hlt; omega
    · exact hf x y
  have eq_iff (x y : Nat) : f x = f y ↔ x = y := by
    constructor
    · intro h
      have h1 : ¬ x < y := fun hxy => by have := hf x y hxy; omega
      have h2 : ¬ y < x := fun hyx => by have := hf y x hyx; omega
      omega
    · intro h; rw [h]
  have le_iff (x y : Nat) : f x ≤ f y ↔ x ≤ y := by
    have := lt_iff y x
    omega
  simp only [AddRank, eq_iff, lt_iff, le_iff]

/-- Every compressed word, with zero preserved, lifts to a literal rank word. -/
theorem lift_word (f : Nat → Nat) (hz : f 0 = 0)
    (hf : ∀ a b, a < b → f a < f b) (xs : List Nat) (t : Nat)
    (hw : WordRank xs t) : WordRank (xs.map f) (f t) := by
  induction xs generalizing t with
  | nil =>
    have ht : t = 0 := hw
    simp [WordRank, ht, hz]
  | cons a xs ih =>
    obtain ⟨s, hs, ha⟩ := hw
    exact ⟨f s, ih s hs, (rank_embedding f hf a s t).mpr ha⟩

/-- Thin coordinates are order ranks 0 and 1. This is the exact relation used
    to replace a pair of first letters by a pair realizing the same thin sum. -/
def ThinSum (a b c : Bool) : Prop := AddRank a.toNat b.toNat c.toNat

instance (a b c : Nat) : Decidable (AddRank a b c) := by unfold AddRank; infer_instance
instance (a b c : Bool) : Decidable (ThinSum a b c) := by unfold ThinSum; infer_instance

theorem thin_assoc (a b c d : Bool) :
    (∃ e : Bool, ThinSum a b e ∧ ThinSum e c d) ↔
    (∃ e : Bool, ThinSum b c e ∧ ThinSum a e d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem bound_four (d : Nat) (hd : d ≤ 9) :
    1 + 2 * (8 + 7) + 3 * (3 + 6) + (d - 2) + 2 ≤ 67 := by omega

#print axioms add_comm
#print axioms add_upper
#print axioms rank_word_upper
#print axioms rank_word_exists_bounded
#print axioms one_max
#print axioms two_max
#print axioms unique_max
#print axioms rank_embedding
#print axioms lift_word
#print axioms thin_assoc
#print axioms bound_four

end RetainedRank85
