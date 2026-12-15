import Lean.Elab.Tactic.Omega
import Init.Tactics

abbrev X := Fin 3
abbrev Y := Fin 20
abbrev V := Fin 10

def negX (x : X) : X := ⟨(3 - x.val) % 3, by omega⟩
def negY (y : Y) : Y := ⟨(20 - y.val) % 20, by omega⟩

def selector (x : X) : Int := if x.val == 1 then 1 else 0

def evenSlice (x : X) (t : V) : Int :=
  (if t.val == 0 then 1 else 0) - selector x

def oddSlice (_x : X) (t : V) : Int :=
  if t.val == 2 then 1 else 0

def f (x : X) (y : Y) : Int :=
  if y.val % 2 == 0 then
    evenSlice x ⟨y.val / 2, by omega⟩
  else
    oddSlice x ⟨(y.val - 1) / 2, by omega⟩

theorem diagonal_one : f 0 0 = 1 := by decide

theorem fooling_identity :
  ∀ x : X, ∀ y : Y,
    (x.val ≠ 0 ∨ y.val ≠ 0) → f x y * f (negX x) (negY y) = 0 := by
  decide

def spectrumNonzero (a b : Nat) : Bool :=
  if a == 0 then
    if b == 0 || b == 10 then true else b % 4 != 2
  else
    b == 0 || b == 10

def spectrumCount : Nat :=
  (List.range 3).foldl (fun n a =>
    n + (List.range 20).foldl (fun m b =>
      m + if spectrumNonzero a b then 1 else 0) 0) 0

theorem spectrum_count_is_20 : spectrumCount = 20 := by decide

theorem even_slice_additive (x : X) (t : V) :
    evenSlice x t = (-(selector x)) + (if t.val == 0 then 1 else 0) := by
  simp only [evenSlice]
  omega

theorem odd_slice_additive (x : X) (t : V) :
    oddSlice x t = 0 + (if t.val == 2 then 1 else 0) := by
  simp [oddSlice]
