import Std

namespace KneserParallel

-- A row of a partition transversal takes one element in each group.
-- Rows indexed by the alphabet form a partition iff the column maps are bijective.
abbrev Word (I A : Type) := I → A

def Part {I A : Type} (rows : A → Word I A) : Prop :=
  ∀ i, Function.Injective (fun a => rows a i) ∧ Function.Surjective (fun a => rows a i)

def Step {I A : Type} (B : Word I A → Prop) (w : Word I A) : Prop :=
  B w ∨ ∃ rows : A → Word I A, ∃ t : A,
    Part rows ∧ rows t = w ∧ ∀ j, j ≠ t → B (rows j)

def const {I A : Type} (a : A) : Word I A := fun _ => a

def two {I A : Type} (S : I → Bool) (a b : A) : Word I A :=
  fun i => if S i then b else a

def sw {A : Type} [DecidableEq A] (a b x : A) : A :=
  if x = a then b else if x = b then a else x

theorem sw_involutive {A : Type} [DecidableEq A] (a b x : A) :
    sw a b (sw a b x) = x := by
  by_cases hab : a = b
  · subst b
    by_cases h : x = a <;> simp [sw, h]
  · by_cases ha : x = a
    · subst x
      simp [sw, hab, Ne.symm hab]
    · by_cases hb : x = b
      · subst x
        simp [sw, hab, Ne.symm hab]
      · simp [sw, ha, hb]

theorem sw_bij {A : Type} [DecidableEq A] (a b : A) :
    Function.Injective (sw a b) ∧ Function.Surjective (sw a b) := by
  constructor
  · intro x y h
    have := congrArg (sw a b) h
    simpa [sw_involutive] using this
  · intro x
    exact ⟨sw a b x, sw_involutive a b x⟩

theorem id_bij {A : Type} : Function.Injective (fun x : A => x) ∧
    Function.Surjective (fun x : A => x) := by
  constructor
  · intro x y h; exact h
  · intro x; exact ⟨x, rfl⟩

-- If the row indexed by b is omitted, the remaining rows are precisely
-- two prescribed small-support words and constants. Two disjoint supports
-- are combined by the next partition with the row indexed by a omitted.
def mergeRows {I A : Type} [DecidableEq A] (S T : I → Bool) (a b c : A) : A → Word I A :=
  fun j i => if S i then sw a b j else if T i then sw b c j else j

theorem merge_part {I A : Type} [DecidableEq A] (S T : I → Bool) (a b c : A) :
    Part (mergeRows S T a b c) := by
  intro i
  by_cases hs : S i = true
  · simpa [mergeRows, hs] using sw_bij a b
  · by_cases ht : T i = true
    · simpa [mergeRows, hs, ht] using sw_bij b c
    · simpa [mergeRows, hs, ht] using (id_bij (A := A))

theorem merge_first {I A : Type} [DecidableEq A]
    (S T : I → Bool) (a b c : A) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (disj : ∀ i, S i = true → T i = false)
    (B : Word I A → Prop)
    (hS : B (two S a b)) (hT : B (two T c b))
    (hc : ∀ d, d ≠ a → d ≠ b → d ≠ c → B (const d)) :
    Step B (mergeRows S T a b c b) := by
  right
  refine ⟨mergeRows S T a b c, b, merge_part S T a b c, rfl, ?_⟩
  intro j hj
  by_cases ha : j = a
  · subst j
    have he : mergeRows S T a b c a = two S a b := by
      funext i
      by_cases hs : S i = true
      · simp [mergeRows, two, hs, sw]
      · simp [mergeRows, two, hs, sw, hab, hac]
    rw [he]; exact hS
  · by_cases hcc : j = c
    · subst j
      have he : mergeRows S T a b c c = two T c b := by
        funext i
        by_cases hs : S i = true
        · have ht := disj i hs
          simp [mergeRows, two, hs, ht, sw, Ne.symm hac, Ne.symm hbc]
        · simp [mergeRows, two, hs, sw, Ne.symm hbc]
      rw [he]; exact hT
    · have he : mergeRows S T a b c j = const j := by
        funext i
        simp [mergeRows, const, sw, ha, hj, hcc]
      rw [he]; exact hc j ha hj hcc

-- Second partition: on S swap a,b; on T use the cycle a→b→c→a.
def finishRows {I A : Type} [DecidableEq A] (S T : I → Bool) (a b c : A) : A → Word I A :=
  fun j i => if S i then sw a b j else if T i then sw a c (sw a b j) else j

theorem comp_sw_bij {A : Type} [DecidableEq A] (a b c : A) :
    Function.Injective (fun j => sw a c (sw a b j)) ∧
    Function.Surjective (fun j => sw a c (sw a b j)) := by
  constructor
  · intro x y h
    exact (sw_bij a b).1 ((sw_bij a c).1 h)
  · intro x
    exact ⟨sw a b (sw a c x), by simp [sw_involutive]⟩

theorem finish_part {I A : Type} [DecidableEq A] (S T : I → Bool) (a b c : A) :
    Part (finishRows S T a b c) := by
  intro i
  by_cases hs : S i = true
  · simpa [finishRows, hs] using sw_bij a b
  · by_cases ht : T i = true
    · simpa [finishRows, hs, ht] using comp_sw_bij a b c
    · simpa [finishRows, hs, ht] using (id_bij (A := A))

theorem merge_two_rounds {I A : Type} [DecidableEq A]
    (S T : I → Bool) (a b c : A) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (disj : ∀ i, S i = true → T i = false)
    (B : Word I A → Prop)
    (hS : B (two S a b)) (hT : B (two T c b)) (hT' : B (two T c a))
    (hc : ∀ d, d ≠ a → d ≠ b → d ≠ c → B (const d)) :
    Step (Step B) (two (fun i => S i || T i) a b) := by
  right
  refine ⟨finishRows S T a b c, a, finish_part S T a b c, ?_, ?_⟩
  · funext i
    by_cases hs : S i = true
    · simp [finishRows, two, hs, sw]
    · by_cases ht : T i = true
      · simp [finishRows, two, hs, ht, sw, Ne.symm hab, hbc]
      · simp [finishRows, two, hs, ht]
  · intro j hj
    by_cases hb : j = b
    · subst j
      have he : finishRows S T a b c b = mergeRows S T a b c b := by
        funext i
        by_cases hs : S i = true
        · simp [finishRows, mergeRows, hs]
        · by_cases ht : T i = true
          · simp [finishRows, mergeRows, hs, ht, sw, Ne.symm hab]
          · simp [finishRows, mergeRows, hs, ht]
      rw [he]
      exact merge_first S T a b c hab hac hbc disj B hS hT hc
    · by_cases hcc : j = c
      · subst j
        have he : finishRows S T a b c c = two T c a := by
          funext i
          by_cases hs : S i = true
          · have ht := disj i hs
            simp [finishRows, two, hs, ht, sw, Ne.symm hac, Ne.symm hbc]
          · simp [finishRows, two, hs, sw, Ne.symm hac, Ne.symm hbc]
        rw [he]; exact Or.inl hT'
      · have he : finishRows S T a b c j = const j := by
          funext i
          simp [finishRows, const, sw, hj, hb, hcc]
        rw [he]; exact Or.inl (hc j hj hb hcc)

-- Once every two-color word is burned, arbitrary transversals follow in one step.
def mixRows {I A : Type} [DecidableEq A] (a : A) (w : Word I A) : A → Word I A :=
  fun j i => sw a (w i) j

theorem mix_part {I A : Type} [DecidableEq A] (a : A) (w : Word I A) :
    Part (mixRows a w) := fun i => sw_bij a (w i)

theorem mix_one_round {I A : Type} [DecidableEq A] (a : A) (w : Word I A)
    (B : Word I A → Prop)
    (h : ∀ b, b ≠ a → B (two (fun i => decide (w i = b)) b a)) : Step B w := by
  right
  refine ⟨mixRows a w, a, mix_part a w, ?_, ?_⟩
  · funext i
    simp [mixRows, sw]
  · intro j hj
    have he : mixRows a w j = two (fun i => decide (w i = j)) j a := by
      funext i
      by_cases hw : w i = j
      · subst j
        simp [mixRows, two, sw, hj]
      · simp [mixRows, two, sw, hj, hw, Ne.symm hw]
    rw [he]; exact h j hj

#print axioms merge_two_rounds
#print axioms mix_one_round
end KneserParallel
