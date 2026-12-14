import Lean

def V2 := Bool × Bool
deriving instance BEq for V2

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

theorem one_edge_bridge_obstruction : dot2 iso2 iso2 ≠ true := by decide

theorem two_edge_bridge_obstruction (x : V2)
    (hleft : dot2 iso2 x = false)
    (hright : dot2 x iso2 = true) : False := by
  have hx : x = zero2 ∨ x = iso2 :=
    orth_iso2 x (by simpa [dot2, Bool.and_comm] using hleft)
  rcases hx with hx | hx <;> simp [dot2, zero2, iso2, hx] at hright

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

def allV2 : List V2 := [zero2, (true, false), (false, true), iso2]

def nextV2 (s : List V2) (b : Bool) : List V2 :=
  allV2.filter (fun y => s.any (fun x => dot2 x y == b))

def pathWordReachable (w : List Bool) : Bool :=
  (w.foldl nextV2 [iso2]).contains iso2

def allWords : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allWords n).flatMap (fun w => [[false] ++ w, [true] ++ w])

def allBridgeWordsReach (n : Nat) : Bool :=
  (allWords n).all pathWordReachable

theorem all_bridge_words_len4 : allBridgeWordsReach 4 = true := by decide
theorem all_bridge_words_len5 : allBridgeWordsReach 5 = true := by decide
theorem all_bridge_words_len6 : allBridgeWordsReach 6 = true := by decide
theorem all_bridge_words_len7 : allBridgeWordsReach 7 = true := by decide
