import Std

namespace ProductWords

inductive Letter (A B : Type) where
  | left : A → Letter A B
  | right : B → Letter A B
  deriving Repr

variable {A B : Type}

def leftWord (w : List (Letter A B)) : List A :=
  w.filterMap fun t => match t with
    | .left a => some a
    | .right _ => none

def rightWord (w : List (Letter A B)) : List B :=
  w.filterMap fun t => match t with
    | .left _ => none
    | .right b => some b

/-- Each tagged letter belongs to exactly one component, so projection
    partitions the word without changing its total length. -/
theorem length_left_add_right (w : List (Letter A B)) :
    (leftWord w).length + (rightWord w).length = w.length := by
  induction w with
  | nil => simp [leftWord, rightWord]
  | cons t w ih =>
      cases t <;> simp [leftWord, rightWord] at * <;> omega

def Allowed (S : A → Prop) (T : B → Prop) : Letter A B → Prop
  | .left a => S a
  | .right b => T b

def ValidWord (S : A → Prop) (T : B → Prop) (w : List (Letter A B)) : Prop :=
  ∀ t, t ∈ w → Allowed S T t

theorem leftWord_allowed {S : A → Prop} {T : B → Prop}
    {w : List (Letter A B)} (h : ValidWord S T w) :
    ∀ a, a ∈ leftWord w → S a := by
  intro a ha
  rcases (List.mem_filterMap).1 ha with ⟨t, ht, hmap⟩
  cases t with
  | left b =>
      simp at hmap
      subst a
      exact h (.left b) ht
  | right b => simp at hmap

theorem rightWord_allowed {S : A → Prop} {T : B → Prop}
    {w : List (Letter A B)} (h : ValidWord S T w) :
    ∀ b, b ∈ rightWord w → T b := by
  intro b hb
  rcases (List.mem_filterMap).1 hb with ⟨t, ht, hmap⟩
  cases t with
  | left a => simp at hmap
  | right c =>
      simp at hmap
      subst b
      exact h (.right c) ht

variable [Add A] [Zero A] [Add B] [Zero B]

def evalWord (w : List (Letter A B)) : A × B :=
  ((leftWord w).sum, (rightWord w).sum)

theorem evalWord_fst (w : List (Letter A B)) :
    (evalWord w).1 = (leftWord w).sum := by rfl

theorem evalWord_snd (w : List (Letter A B)) :
    (evalWord w).2 = (rightWord w).sum := by rfl

/-- Exact additivity of shortest word length across a direct product when
    every generator belongs to exactly one coordinate. -/
theorem product_word_minimal
    (S : A → Prop) (T : B → Prop) (x : A) (y : B) (m n : Nat)
    (left_exists : ∃ l : List A, l.length = m ∧ l.sum = x ∧ ∀ a, a ∈ l → S a)
    (left_min : ∀ l : List A, (∀ a, a ∈ l → S a) → l.sum = x → m ≤ l.length)
    (right_exists : ∃ l : List B, l.length = n ∧ l.sum = y ∧ ∀ b, b ∈ l → T b)
    (right_min : ∀ l : List B, (∀ b, b ∈ l → T b) → l.sum = y → n ≤ l.length) :
    ∃ w : List (Letter A B),
      w.length = m + n ∧ evalWord w = (x, y) ∧ ValidWord S T w ∧
      ∀ v : List (Letter A B), ValidWord S T v →
        evalWord v = (x, y) → m + n ≤ v.length := by
  obtain ⟨lx, hlx, sx, hxs⟩ := left_exists
  obtain ⟨ly, hly, sy, hys⟩ := right_exists
  refine ⟨lx.map Letter.left ++ ly.map Letter.right, ?_, ?_, ?_, ?_⟩
  · simp [hlx, hly]
  · have hleft : leftWord (lx.map Letter.left ++ ly.map Letter.right) = lx := by
      simp [leftWord, List.filterMap_map, Function.comp_def]
    have hright : rightWord (lx.map Letter.left ++ ly.map Letter.right) = ly := by
      simp [rightWord, List.filterMap_map, Function.comp_def]
    simp [evalWord, hleft, hright, sx, sy]
  · intro t ht
    rcases List.mem_append.mp ht with hleft | hright
    · rcases (List.mem_map).1 hleft with ⟨a, ha, rfl⟩
      exact hxs a ha
    · rcases (List.mem_map).1 hright with ⟨b, hb, rfl⟩
      exact hys b hb
  · intro v hv hval
    have hx : (leftWord v).sum = x := by
      have := evalWord_fst v
      rw [hval] at this
      exact this.symm
    have hy : (rightWord v).sum = y := by
      have := evalWord_snd v
      rw [hval] at this
      exact this.symm
    have hxm := left_min (leftWord v) (leftWord_allowed hv) hx
    have hym := right_min (rightWord v) (rightWord_allowed hv) hy
    have hlen := length_left_add_right v
    omega

end ProductWords
