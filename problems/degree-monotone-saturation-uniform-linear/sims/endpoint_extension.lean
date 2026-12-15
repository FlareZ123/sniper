import Std

/-!
A minimal kernel-checked path lemma used by the cubic terminal-saturation search.
If a spanning path in a graph with one vertex omitted ends at a neighbour of
that omitted vertex, appending the omitted vertex extends the path.  Therefore
a terminal graph with no path of the target order cannot have an omitted
vertex adjacent to either endpoint of such a path.
-/

universe u
variable {V : Type u}

def AdjPath (R : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => R a b ∧ AdjPath R (b :: xs)

theorem endpoint_extend {R : V → V → Prop} {xs : List V} {x y : V}
    (hpath : AdjPath R (xs ++ [x])) (hxy : R x y) :
    AdjPath R (xs ++ [x, y]) := by
  induction xs with
  | nil =>
      simpa [AdjPath] using hxy
  | cons a xs ih =>
      cases xs with
      | nil =>
          simp [AdjPath] at hpath ⊢
          exact ⟨hpath, hxy⟩
      | cons b xs =>
          simp [AdjPath] at hpath ⊢
          exact ⟨hpath.1, ih hpath.2⟩
