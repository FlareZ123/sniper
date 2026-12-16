import Std

namespace OverlapAutomaton

structure State where
  a : Nat
  b : Nat
  deriving Repr

def potential (s : State) : Nat :=
  if s.b >= 2 then 2
  else if s.b = 1 then 1
  else if s.a >= 2 then 1
  else 0

def next (s : State) (u : Nat) : State :=
  ⟨s.b + u, min (s.a - u) u⟩

def admissible (s : State) (u : Nat) : Prop :=
  u ≤ s.a ∧ (u = 0 → s.b > 0)

theorem next_order (s : State) (u : Nat) : (next s u).b ≤ (next s u).a := by
  simp [next]
  omega

theorem step_potential (s : State) (u : Nat) (hs : s.b ≤ s.a)
    (hu : admissible s u) :
    1 + potential (next s u) ≤ u + potential s := by
  rcases s with ⟨a,b⟩
  simp [admissible] at hu
  simp [potential, next] at *
  repeat' first | omega | split

theorem terminal_potential (s : State) (u : Nat) (hu : u ≤ s.a)
    (hb : 2 ≤ u) : 3 ≤ u + potential s := by
  rcases s with ⟨a,b⟩
  simp [potential] at *
  repeat' first | omega | split

inductive Valid : State → List Nat → Prop where
  | nil (s : State) : Valid s []
  | cons (s : State) (u : Nat) (us : List Nat) :
      admissible s u → Valid (next s u) us → Valid s (u :: us)

inductive ValidBig : State → List Nat → Prop where
  | last (s : State) (u : Nat) :
      u ≤ s.a → 2 ≤ u → ValidBig s [u]
  | cons (s : State) (u : Nat) (us : List Nat) :
      admissible s u → ValidBig (next s u) us → ValidBig s (u :: us)

theorem deficit_bound (s : State) (us : List Nat) (hv : Valid s us)
    (hs : s.b ≤ s.a) : us.length ≤ us.sum + potential s := by
  induction hv with
  | nil s => simp
  | cons s u us hu hv ih =>
    have h1 := step_potential s u hs hu
    have h2 := ih (next_order s u)
    simp at *
    omega

theorem big_terminal_bound (s : State) (us : List Nat) (hv : ValidBig s us)
    (hs : s.b ≤ s.a) : us.length + 2 ≤ us.sum + potential s := by
  induction hv with
  | last s u hu hb =>
    have h := terminal_potential s u hu hb
    simpa using h
  | cons s u us hu hv ih =>
    have h1 := step_potential s u hs hu
    have h2 := ih (next_order s u)
    simp at *
    omega

def initial (x y : Nat) : State := ⟨x+y,y⟩

theorem initial_order (x y : Nat) : (initial x y).b ≤ (initial x y).a := by
  simp [initial]

theorem initial_potential (x y : Nat) : potential (initial x y) ≤ x+y := by
  simp [initial, potential]
  repeat' first | omega | split

theorem initial_equality (x y : Nat) (h : 0 < x+y)
    (he : potential (initial x y) = x+y) : x = 0 ∧ (y=1 ∨ y=2) := by
  simp [initial, potential] at he
  repeat' first | omega | split at he

theorem total_deficit_bound (x y : Nat) (us : List Nat)
    (hv : Valid (initial x y) us) :
    (x :: y :: us).length ≤ (x :: y :: us).sum + 2 := by
  have h1 := deficit_bound (initial x y) us hv (initial_order x y)
  have h2 := initial_potential x y
  simp at *
  omega

theorem total_big_terminal_bound (x y : Nat) (us : List Nat)
    (hv : ValidBig (initial x y) us) :
    (x :: y :: us).length ≤ (x :: y :: us).sum := by
  have h1 := big_terminal_bound (initial x y) us hv (initial_order x y)
  have h2 := initial_potential x y
  simp at *
  omega

-- Tight transitions reachable from the only nonzero tight initial states.
theorem tight_11 (u : Nat) (hu : admissible ⟨1,1⟩ u) :
    u = 0 ∨ u = 1 := by
  simp [admissible] at hu
  omega

theorem tight_20 (u : Nat) (hu : admissible ⟨2,0⟩ u)
    (ht : 1 + potential (next ⟨2,0⟩ u) = u + potential ⟨2,0⟩) : u=1 := by
  simp [admissible] at hu
  have h : u=1 ∨ u=2 := by omega
  rcases h with h | h
  · exact h
  · subst u; simp [potential, next] at ht

theorem tight_10 (u : Nat) (hu : admissible ⟨1,0⟩ u) : u=1 := by
  simp [admissible] at hu
  omega

theorem tight_22 (u : Nat) (hu : admissible ⟨2,2⟩ u)
    (ht : 1 + potential (next ⟨2,2⟩ u) = u + potential ⟨2,2⟩) : u=0 := by
  simp [admissible] at hu
  have h : u=0 ∨ u=1 ∨ u=2 := by omega
  rcases h with h | h | h
  · exact h
  · subst u; simp [potential, next] at ht
  · subst u; simp [potential, next] at ht

#print axioms total_deficit_bound
#print axioms total_big_terminal_bound
#print axioms initial_equality
#print axioms tight_20
#print axioms tight_22

end OverlapAutomaton
