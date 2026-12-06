import Std

namespace CycleObstruction85

-- Perrin count = trace of the cyclic distance automaton in the manuscript.
-- We kernel-check its entire arithmetic frontier, not a finite scan.
def perrin : Nat → Nat
  | 0 => 3
  | 1 => 0
  | 2 => 2
  | n+3 => perrin (n+1) + perrin n

 theorem perrin_step (n : Nat) : perrin (n+3) = perrin (n+1) + perrin n := rfl

-- Difference 2 P_n - P_(n+1) is positive from n=5.
 theorem perrin_growth_aux (n : Nat) : 5 ≤ n → perrin (n+1) < 2 * perrin n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases h : n < 8
    · have hcases : n = 5 ∨ n = 6 ∨ n = 7 := by omega
      rcases hcases with h5 | h6 | h7
      · subst n; decide
      · subst n; decide
      · subst n; decide
    · have h₂ : perrin ((n-2)+1) < 2 * perrin (n-2) := ih (n-2) (by omega) (by omega)
      have h₃ : perrin ((n-3)+1) < 2 * perrin (n-3) := ih (n-3) (by omega) (by omega)
      have e : perrin n = perrin (n-2) + perrin (n-3) := by
        have hstep := perrin_step (n-3)
        rw [show (n-3)+3 = n by omega, show (n-3)+1 = n-2 by omega] at hstep
        exact hstep
      have e' : perrin (n+1) = perrin ((n-2)+1) + perrin ((n-3)+1) := by
        have hstep := perrin_step (n-2)
        rw [show (n-2)+3 = n+1 by omega, show n-2 = (n-3)+1 by omega] at hstep
        simpa [show (n-3)+1 = n-2 by omega] using hstep
      omega

 theorem perrin_growth (n : Nat) (hn : 5 ≤ n) : perrin (n+3) < 3 * perrin n := by
  have h := perrin_growth_aux n hn
  rw [perrin_step]
  omega

 theorem residue_zero (k : Nat) : perrin (6+3*k) < 9 * 3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := perrin_growth (6+3*k) (by omega)
    have eq : 6+3*(k+1) = (6+3*k)+3 := by omega
    rw [eq, Nat.pow_succ]
    omega

 theorem residue_two (k : Nat) : perrin (8+3*k) < 12 * 3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := perrin_growth (8+3*k) (by omega)
    have eq : 8+3*(k+1) = (8+3*k)+3 := by omega
    rw [eq, Nat.pow_succ]
    omega

 theorem residue_one_large (k : Nat) : perrin (13+3*k) < 48 * 3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := perrin_growth (13+3*k) (by omega)
    have eq : 13+3*(k+1) = (13+3*k)+3 := by omega
    rw [eq, Nat.pow_succ]
    omega

-- At n=10 the two shared omissions improve the private-race bound.
 theorem ten_strict : 81 * perrin 10 < 1600 := by decide

-- A finite-state automaton for distance since last selected vertex.
-- Its transition matrix has integer entries and satisfies A^3=A+Id.
def step : Fin 3 → Fin 3 → Nat
  | 0, 1 => 1
  | 1, 0 => 1
  | 1, 2 => 1
  | 2, 0 => 1
  | _, _ => 0

def mul (A B : Fin 3 → Fin 3 → Nat) (i j : Fin 3) : Nat :=
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

def idMat (i j : Fin 3) : Nat := if i=j then 1 else 0

def addMat (A B : Fin 3 → Fin 3 → Nat) (i j : Fin 3) : Nat := A i j + B i j

theorem automaton_cubic : ∀ i j : Fin 3,
    mul (mul step step) step i j = addMat step idMat i j := by decide

def tr (A : Fin 3 → Fin 3 → Nat) : Nat := A 0 0 + A 1 1 + A 2 2

theorem trace_initial : tr idMat = 3 ∧ tr step = 0 ∧ tr (mul step step) = 2 := by decide

-- Literal closed walks encode cyclic binary words (selected=state 0).
-- An accepted output is independent and every omission has an earlier selected neighbour.
-- Private-neighbour race necessity is independent of the rate model.
def ValidOutcome {V : Type} (adj : V → V → Prop) (time : V → Nat) (S : V → Prop) : Prop :=
  (∀ a b, S a → S b → ¬ adj a b) ∧
  (∀ w, ¬ S w → ∃ v, S v ∧ adj w v ∧ time v < time w)

theorem private_race {V : Type} {adj : V → V → Prop} {time : V → Nat} {S : V → Prop}
    (h : ValidOutcome adj time S) {v w : V} (_hv : S v) (hw : ¬ S w)
    (unique : ∀ u, S u → adj w u → u = v) : time v < time w := by
  obtain ⟨u, hu, ha, ht⟩ := h.2 w hw
  rw [unique u hu ha] at ht
  exact ht

theorem shared_race {V : Type} {adj : V → V → Prop} {time : V → Nat} {S : V → Prop}
    (h : ValidOutcome adj time S) {v z w : V} (hw : ¬ S w)
    (pair : ∀ u, S u → adj w u → u = v ∨ u = z) :
    time v < time w ∨ time z < time w := by
  obtain ⟨u, hu, ha, ht⟩ := h.2 w hw
  rcases pair u hu ha with e | e
  · left; simpa [e] using ht
  · right; simpa [e] using ht

#print axioms perrin_growth
#print axioms residue_zero
#print axioms residue_two
#print axioms residue_one_large
#print axioms ten_strict
#print axioms automaton_cubic
#print axioms trace_initial
#print axioms private_race
#print axioms shared_race
end CycleObstruction85
