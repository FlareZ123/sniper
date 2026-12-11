import Std
namespace CrossCost26

def walkCost {S : Type} (edge : S → S → Nat) (s : S) : List S → Nat
  | [] => 0
  | t :: ts => edge s t + walkCost edge t ts

def lastState {S : Type} (s : S) : List S → S
  | [] => s
  | t :: ts => lastState t ts

theorem potential_walk {S : Type} (phi : S → Nat) (edge : S → S → Nat)
    (step : ∀ s t, phi t ≤ phi s + edge s t) (s : S) (ts : List S) :
    phi (lastState s ts) ≤ phi s + walkCost edge s ts := by
  induction ts generalizing s with
  | nil => simp [lastState, walkCost]
  | cons t ts ih =>
    simp only [lastState, walkCost]
    have h := ih t
    have h' := step s t
    omega

theorem all_lengths_bound {S : Type} (phi start finish : S → Nat)
    (edge : S → S → Nat) (B : Nat)
    (initial : ∀ s, phi s ≤ start s)
    (step : ∀ s t, phi t ≤ phi s + edge s t)
    (terminal : ∀ s, B ≤ phi s + finish s)
    (s : S) (ts : List S) :
    B ≤ start s + walkCost edge s ts + finish (lastState s ts) := by
  have hw := potential_walk phi edge step s ts
  have hs := initial s
  have ht := terminal (lastState s ts)
  omega

theorem density_three (blocked : Nat) (h : 3 * blocked ≤ 4) :
    3 ≤ 4 - blocked := by omega
theorem density_after_double (blocked : Nat) (h : 3 * blocked ≤ 8) :
    2 ≤ 4 - blocked := by omega
theorem density_two (blocked : Nat) (h : 2 * blocked ≤ 4) :
    2 ≤ 4 - blocked := by omega

#print axioms potential_walk
#print axioms all_lengths_bound
#print axioms density_three
#print axioms density_after_double
#print axioms density_two
end CrossCost26
