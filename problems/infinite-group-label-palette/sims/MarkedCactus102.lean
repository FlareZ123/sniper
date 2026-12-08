import Std

namespace MarkedCactus102
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Color := Fin 3
abbrev Vertex := Fin 6
abbrev Edge := Fin 7

-- Literal simple cactus: square 1-2-3-4-1, triangle 0-1-5-0.
def endpoints : Edge → Vertex × Vertex
  | 0 => (1,2)
  | 1 => (2,3)
  | 2 => (3,4)
  | 3 => (4,1)
  | 4 => (0,1)
  | 5 => (1,5)
  | 6 => (5,0)

def edges : List Edge := [0,1,2,3,4,5,6]
def marks : List (Edge × Edge) := [(3,0),(1,2),(6,4),(5,6)]

def incident (v : Vertex) (e : Edge) : Bool :=
  decide ((endpoints e).1 = v ∨ (endpoints e).2 = v)

def count (f : Edge → Color) (v : Vertex) (c : Color) : Nat :=
  (edges.filter fun e => incident v e && decide (f e = c)).length

def parity (f : Edge → Color) (v : Vertex) : Nat × Nat × Nat :=
  (count f v 0 % 2, count f v 1 % 2, count f v 2 % 2)

def mixed (f : Edge → Color) : Bool := marks.all fun (a,b) => decide (f a ≠ f b)

def parityGood (f : Edge → Color) : Bool := edges.all fun e =>
  decide (parity f (endpoints e).1 ≠ parity f (endpoints e).2)

def robustEdge (f : Edge → Color) (e : Edge) : Bool :=
  let (u,v) := endpoints e
  let d (c : Color) := ((count f u c : Int) - count f v c).natAbs
  decide (Nat.gcd (d 0) (Nat.gcd (d 1) (d 2)) = 1)

def robust (f : Edge → Color) : Bool := edges.all (robustEdge f)

def label (a b c d e f g : Color) : Edge → Color
  | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | 5 => f | 6 => g

-- Finite literal graph theorem, with ordinary kernel reduction, not native_decide.
theorem noMarkedParity : ∀ a b c d e f g : Color,
    mixed (label a b c d e f g) = true → parityGood (label a b c d e f g) = false := by decide

theorem noMarkedRobust : ∀ a b c d e f g : Color,
    mixed (label a b c d e f g) = true → robust (label a b c d e f g) = false := by decide

theorem label_ext (f : Edge → Color) : label (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) (f 6) = f := by
  funext e
  have h : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 := by decide +revert
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl

theorem noRobustColoring : ¬ ∃ f : Edge → Color, mixed f = true ∧ robust f = true := by
  rintro ⟨f,hm,hr⟩
  have h := noMarkedRobust (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) (f 6)
  rw [label_ext] at h
  have H := h hm
  rw [hr] at H
  contradiction

theorem noParityColoring : ¬ ∃ f : Edge → Color, mixed f = true ∧ parityGood f = true := by
  rintro ⟨f,hm,hr⟩
  have h := noMarkedParity (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) (f 6)
  rw [label_ext] at h
  have H := h hm
  rw [hr] at H
  contradiction

theorem simpleEndpoints : (∀ e : Edge, (endpoints e).1 ≠ (endpoints e).2) ∧
  (∀ e f : Edge, e ≠ f → endpoints e ≠ endpoints f ∧ endpoints e ≠ ((endpoints f).2,(endpoints f).1)) := by decide

#print axioms noMarkedParity
#print axioms noMarkedRobust
#print axioms label_ext
#print axioms noRobustColoring
#print axioms noParityColoring
#print axioms simpleEndpoints
end MarkedCactus102
