import Std

namespace GroupRotation35

variable {H L A : Type}

/-- The factor list of a G syllable has been recovered from its UD code.
    Erase identity H syllables between successive G letters. -/
def encodeTail [DecidableEq H] (e : H) : List (H × L) → List (Sum H L)
  | [] => []
  | (h, l) :: t =>
      if h = e then Sum.inr l :: encodeTail e t
      else Sum.inl h :: Sum.inr l :: encodeTail e t

theorem encodeTail_injective [DecidableEq H] (e : H)
    (xs ys : List (H × L)) (heq : encodeTail e xs = encodeTail e ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons hd tl =>
      rcases hd with ⟨h, l⟩
      by_cases hh : h = e <;> simp [encodeTail, hh] at heq
  | cons hd tl ih =>
    rcases hd with ⟨h, l⟩
    cases ys with
    | nil => by_cases hh : h = e <;> simp [encodeTail, hh] at heq
    | cons hd' tl' =>
      rcases hd' with ⟨h', l'⟩
      by_cases hh : h = e <;> by_cases hh' : h' = e
      · subst h
        subst h'
        simp [encodeTail] at heq
        obtain ⟨hl, ht⟩ := heq
        rw [hl, ih tl' ht]
      · simp [encodeTail, hh, hh'] at heq
      · simp [encodeTail, hh, hh'] at heq
      · simp [encodeTail, hh, hh'] at heq
        obtain ⟨hEq, lEq, tailEq⟩ := heq
        rw [hEq, lEq, ih tl' tailEq]

/-- Include the outer H syllables and a distinguished first G letter.
    The leading/trailing optional H tokens can be removed uniquely. -/
def encodeFull [DecidableEq H] (e : H) (h0 : H) (l0 : L)
    (xs : List (H × L)) (hEnd : H) : List (Sum H L) :=
  (if h0 = e then [] else [Sum.inl h0]) ++ [Sum.inr l0] ++
  encodeTail e xs ++ (if hEnd = e then [] else [Sum.inl hEnd])

/-- Add one literal rotation to a conjugacy walk. -/
theorem rotate_walk_step (w v t s y : List A)
    (hw : w ++ t = t ++ v) (hv : v = s ++ y) :
    w ++ (t ++ s) = (t ++ s) ++ (y ++ s) := by
  rw [← List.append_assoc, hw, hv]
  simp [List.append_assoc]

theorem rotate_length (s t : List A) : (s ++ t).length = (t ++ s).length := by
  simp [Nat.add_comm]

theorem rotate_count [BEq A] [LawfulBEq A] (a : A) (s t : List A) :
    (s ++ t).count a = (t ++ s).count a := by
  simp [List.count_append, Nat.add_comm]

/-- Every gap can be recovered after conjugating by its fixed neighbours. -/
theorem recovered_gaps {X : Type} (f : H → X → H → H)
    (left right : H) (hinj : Function.Injective (fun x => f left x right))
    (u v : X) (h : f left u right = f left v right) : u = v := hinj h

#print axioms encodeTail_injective
#print axioms rotate_walk_step
#print axioms rotate_length
#print axioms rotate_count
#print axioms recovered_gaps

end GroupRotation35
