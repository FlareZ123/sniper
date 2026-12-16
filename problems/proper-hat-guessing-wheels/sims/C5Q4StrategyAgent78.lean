import Std

abbrev C4 := Fin 4
abbrev V5 := Fin 5

def nextV (i : V5) : V5 :=
  ⟨(i.val + 1) % 5, Nat.mod_lt _ (by decide)⟩

def prevV (i : V5) : V5 :=
  ⟨(i.val + 4) % 5, Nat.mod_lt _ (by decide)⟩

def offset (i : V5) : Nat :=
  match i.val with
  | 0 => 2
  | 1 => 2
  | 2 => 2
  | 3 => 2
  | _ => 2

def c5q4Guess (i : V5) (left right : C4) : C4 :=
  ⟨(0 * left.val + 1 * right.val + offset i) % 4, by omega⟩

def ProperC5 (c : V5 → C4) : Prop :=
  ∀ i, c i ≠ c (nextV i)

def WinsC5Q4 (c : V5 → C4) : Prop :=
  ∃ i, c5q4Guess i (c (prevV i)) (c (nextV i)) = c i

/-- A concrete four-color single-guess strategy on C5. -/
theorem c5_has_four_color_strategy :
    ∀ c : V5 → C4, ProperC5 c → WinsC5Q4 c := by
  decide
