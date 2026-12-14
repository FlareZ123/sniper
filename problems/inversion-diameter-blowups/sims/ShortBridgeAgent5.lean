import Lean

def V2 := Bool × Bool
def dot2 (x y : V2) : Bool := (x.1 && y.1) != (x.2 && y.2)
def iso2 : V2 := (true, true)
def zero2 : V2 := (false, false)

theorem orth_iso2 (x : V2) (h : dot2 x iso2 = false) :
    x = zero2 ∨ x = iso2 := by
  cases x with
  | mk a b =>
    cases a with
    | false =>
      cases b with
      | false => exact Or.inl rfl
      | true => simp [dot2, iso2] at h
    | true =>
      cases b with
      | false => simp [dot2, iso2] at h
      | true => exact Or.inr rfl

theorem short_bridge_obstruction (x y : V2)
    (hleft : dot2 iso2 x = false)
    (hmiddle : dot2 x y = true)
    (hright : dot2 y iso2 = false) : False := by
  have hx : x = zero2 ∨ x = iso2 :=
    orth_iso2 x (by simpa [dot2, Bool.and_comm] using hleft)
  have hy : y = zero2 ∨ y = iso2 :=
    orth_iso2 y (by simpa [dot2, Bool.and_comm] using hright)
  rcases hx with hx | hx <;> rcases hy with hy | hy <;>
    simp [dot2, zero2, iso2, hx, hy] at hmiddle
