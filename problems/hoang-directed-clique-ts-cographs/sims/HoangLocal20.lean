import Std
namespace Hoang20
abbrev Pos := Fin 3
abbrev EdgeState := Fin 4 → Pos
-- 0 = private port; 1,2 = the two shared reserves.
def edgeValid (s : EdgeState) : Prop :=
  ∀ i j : Fin 4, i ≠ j → s i ≠ 0 → s i ≠ s j
def fullA (s : EdgeState) : Prop := s 0 = 0 ∧ s 1 = 0
def fullB (s : EdgeState) : Prop := s 2 = 0 ∧ s 3 = 0
def safe (s : EdgeState) : Prop := fullA s ∨ fullB s
def nextPos (i : Fin 4) (p : Pos) : Pos :=
  if i.val < 2 then (if p = 0 then 2 else if p = 2 then 1 else 0)
  else (if p = 0 then 1 else if p = 1 then 2 else 0)
def move (s : EdgeState) (i : Fin 4) : EdgeState :=
  fun j => if j = i then nextPos i (s i) else s j
instance (s : EdgeState) : Decidable (edgeValid s) := inferInstanceAs (Decidable (∀ i j : Fin 4, i ≠ j → s i ≠ 0 → s i ≠ s j))
instance (s : EdgeState) : Decidable (fullA s) := inferInstanceAs (Decidable (s 0 = 0 ∧ s 1 = 0))
instance (s : EdgeState) : Decidable (fullB s) := inferInstanceAs (Decidable (s 2 = 0 ∧ s 3 = 0))
instance (s : EdgeState) : Decidable (safe s) := inferInstanceAs (Decidable (fullA s ∨ fullB s))
def state (a b c d : Pos) : EdgeState := fun i => if i = 0 then a else if i = 1 then b else if i = 2 then c else d
theorem state_eq (s : EdgeState) : s = state (s 0) (s 1) (s 2) (s 3) := by
  funext i
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases h with h | h | h | h <;> subst i <;> rfl
-- Exhaustive, finite local lemma using kernel reduction, not native_decide.
theorem deadlock_table : ∀ a b c d : Pos, ∀ i : Fin 4,
    edgeValid (state a b c d) → safe (state a b c d) →
    edgeValid (move (state a b c d) i) → ¬safe (move (state a b c d) i) →
    ∀ j : Fin 4, ¬edgeValid (move (move (state a b c d) i) j) := by decide

theorem local_deadlock (s : EdgeState) (i : Fin 4)
    (hv : edgeValid s) (hs : safe s) (hm : edgeValid (move s i))
    (hu : ¬safe (move s i)) : ∀ j : Fin 4, ¬edgeValid (move (move s i) j) := by
  rw [state_eq s] at hv hs hm hu ⊢
  exact deadlock_table _ _ _ _ _ hv hs hm hu

def run (s : EdgeState) : List (Fin 4) → EdgeState
  | [] => s
  | i :: is => run (move s i) is

def goodRun (s : EdgeState) : List (Fin 4) → Prop
  | [] => edgeValid s ∧ safe s
  | i :: is => edgeValid s ∧ safe s ∧ goodRun (move s i) is
def decGoodRun (s : EdgeState) (is : List (Fin 4)) : Decidable (goodRun s is) :=
  match is with
  | [] => inferInstanceAs (Decidable (edgeValid s ∧ safe s))
  | i :: is =>
    letI := decGoodRun (move s i) is
    inferInstanceAs (Decidable (edgeValid s ∧ safe s ∧ goodRun (move s i) is))
instance (s : EdgeState) (is : List (Fin 4)) : Decidable (goodRun s is) := decGoodRun s is

def canA : EdgeState := state 0 0 1 2
def canB : EdgeState := state 1 2 0 0
-- In each direction, the list records the identity moved at each slide.
theorem liftAB : goodRun canA [3,2,2,0,0,1] ∧
    ∀ i, run canA [3,2,2,0,0,1] i = canB i := by decide
theorem liftBA : goodRun canB [0,1,1,3,3,2] ∧
    ∀ i, run canB [0,1,1,3,3,2] i = canA i := by decide
-- Exact triangle: 2 copies per part, orient any pair X<Y as the four-cycle.
def tArc (x y : Fin 3 × Bool) : Prop :=
  if x.1 < y.1 then x.2 = y.2
  else if y.1 < x.1 then x.2 ≠ y.2 else False
instance (x y : Fin 3 × Bool) : Decidable (tArc x y) := by
  unfold tArc
  split
  · infer_instance
  · split <;> infer_instance
theorem tOrientation : ∀ x y : Fin 3, ∀ b c : Bool,
    (tArc (x,b) (y,c) ∨ tArc (y,c) (x,b)) ↔ x ≠ y := by decide
theorem tAsymm : ∀ x y : Fin 3, ∀ b c : Bool,
    ¬(tArc (x,b) (y,c) ∧ tArc (y,c) (x,b)) := by decide
theorem tLift : ∀ x y : Fin 3, x ≠ y →
    tArc (x,false) (y,false) ∨
    (tArc (x,false) (y,true) ∧ tArc (y,true) (x,true) ∧ tArc (x,true) (y,false)) := by decide
#print axioms deadlock_table
#print axioms local_deadlock
#print axioms liftAB
#print axioms liftBA
#print axioms tOrientation
#print axioms tAsymm
#print axioms tLift
end Hoang20
