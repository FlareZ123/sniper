import Std

namespace DirectionalResiduals

variable {α β : Type}

/-- Factor lists are decoded by concatenating their literal words. -/
def decode (word : β → List α) (xs : List β) : List α := xs.flatMap word

theorem decode_append (word : β → List α) (xs ys : List β) :
    decode word (xs ++ ys) = decode word xs ++ decode word ys := by
  simp [decode, List.flatMap_append]

/-- If a residual has both a right and a left ambiguity witness, the
    witnesses compose. The unequal first factors certify distinct lists. -/
theorem directional_disjoint
    (word : β → List α) (u v x y : List β) (r : List α)
    (hu : u ≠ []) (hv : v ≠ []) (hd : u.head? ≠ v.head?)
    (hr : decode word u = decode word v ++ r)
    (hl : decode word x = r ++ decode word y) :
    decode word (u ++ y) = decode word (v ++ x) ∧ u ++ y ≠ v ++ x := by
  constructor
  · simp only [decode_append, hr, hl, List.append_assoc]
  · intro h
    cases u with
    | nil => exact hu rfl
    | cons a us =>
      cases v with
      | nil => exact hv rfl
      | cons b vs =>
        apply hd
        simpa using congrArg List.head? h

/-- A UD code cannot admit both of the preceding witnesses. -/
theorem ud_directional_disjoint
    (word : β → List α) (injective : Function.Injective (decode word))
    (u v x y : List β) (r : List α)
    (hu : u ≠ []) (hv : v ≠ []) (hd : u.head? ≠ v.head?)
    (hr : decode word u = decode word v ++ r)
    (hl : decode word x = r ++ decode word y) : False := by
  obtain ⟨heq, hne⟩ := directional_disjoint word u v x y r hu hv hd hr hl
  exact hne (injective heq)

/-- If a positive residual witness is followed by two distinct factor
    lists with the same literal core and the same leading run, a new
    right residual results. This is the endpoint-capacity mechanism. -/
theorem carry_residual
    (word : β → List α) (u v p q : List β)
    (a core s t : List α)
    (hr : decode word u = decode word v ++ a)
    (hp : decode word p = core ++ s)
    (hq : decode word q = a ++ core ++ s ++ t) :
    decode word (v ++ q) = decode word (u ++ p) ++ t := by
  simp [decode_append, hr, hp, hq, List.append_assoc]

end DirectionalResiduals
