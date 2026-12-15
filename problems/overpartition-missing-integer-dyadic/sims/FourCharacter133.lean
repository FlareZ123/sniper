import Std
namespace FourCharacter133

abbrev Bit := Fin 2
abbrev Triple := Bit × Bit × Bit

def g (j : Fin 6) : Bit := if j.val = 3 ∨ j.val = 4 then 0 else 1

def delta6 (k : Fin 6) (f : Fin 6 → Bit) (j : Fin 6) : Bit := f j + f (j+k)

theorem mixed_grid : ∀ j : Fin 6,
    delta6 1 (delta6 5 g) j = (if j.val = 0 ∨ j.val = 1 then 0 else 1) := by decide

theorem fold_seed : (g 0 + g 3, g 1 + g 4, g 2 + g 5) = ((1,1,0) : Triple) := by decide

def good (a : Triple) : Prop := a.1 + a.2.1 + a.2.2 = 0 ∧ a ≠ (0,0,0)

def delta3 (k : Fin 3) (a : Triple) : Triple :=
  if k.val = 1 then (a.1 + a.2.1, a.2.1 + a.2.2, a.2.2 + a.1)
  else if k.val = 2 then (a.1 + a.2.2, a.2.1 + a.1, a.2.2 + a.2.1)
  else (0,0,0)

theorem delta_preserves : ∀ (k : Fin 3) (a b c : Bit),
    k ≠ 0 → good (a,b,c) → good (delta3 k (a,b,c)) := by unfold good; decide

theorem delta_good (k : Fin 3) (a : Triple) (hk : k ≠ 0) (ha : good a) :
    good (delta3 k a) := by
  rcases a with ⟨u,v,w⟩
  exact delta_preserves k u v w hk ha

def allDiff : List (Fin 3) → Triple → Triple
  | [], a => a
  | k::ks, a => allDiff ks (delta3 k a)

theorem nonzero_arbitrary_support (ks : List (Fin 3)) (a : Triple)
    (hk : ∀ k ∈ ks, k ≠ 0) (ha : good a) : good (allDiff ks a) := by
  induction ks generalizing a with
  | nil => exact ha
  | cons k ks ih =>
    have hk0 := hk k (by simp)
    have hks : ∀ l ∈ ks, l ≠ 0 := by
      intro l hl
      exact hk l (by simp [hl])
    exact ih (delta3 k a) hks (delta_good k a hk0 ha)

theorem seed_arbitrary_support (ks : List (Fin 3)) (hk : ∀ k ∈ ks, k ≠ 0) :
    good (allDiff ks (1,1,0)) :=
  nonzero_arbitrary_support ks (1,1,0) hk (by unfold good; decide)

-- Deterministic recurrence: a block of d equality checks propagates forever.
def window (a : Nat → Nat) (i d : Nat) : List Nat :=
  (List.range d).map (fun j => a (i+j))

theorem period_from_window (a : Nat → Nat) (F : List Nat → Nat)
    (d start P : Nat) (_hd : d > 0)
    (hrec : ∀ i, a (i+d) = F (window a i d))
    (hseed : ∀ n, start ≤ n → n < start+d → a (n+P) = a n) :
    ∀ n, start ≤ n → a (n+P) = a n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hlt : n < start+d
    · exact hseed n hn hlt
    · have h1 : n = (n-d)+d := by omega
      have h2 : n+P = (n-d+P)+d := by omega
      have hwin : window a (n-d+P) d = window a (n-d) d := by
        unfold window
        apply List.map_congr_left
        intro j hj
        have hj' : j < d := List.mem_range.mp hj
        have hidx : (n-d+P)+j = (n-d+j)+P := by omega
        rw [hidx]
        exact ih (n-d+j) (by omega) (by omega)
      calc
        a (n+P) = a ((n-d+P)+d) := congrArg a h2
        _ = F (window a (n-d+P) d) := hrec (n-d+P)
        _ = F (window a (n-d) d) := congrArg F hwin
        _ = a ((n-d)+d) := (hrec (n-d)).symm
        _ = a n := congrArg a h1.symm

#print axioms mixed_grid
#print axioms fold_seed
#print axioms delta_preserves
#print axioms seed_arbitrary_support
#print axioms period_from_window
end FourCharacter133
