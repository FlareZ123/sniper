import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace FortGap94

abbrev V := Fin 17
abbrev J := Fin 10

def neighbors : V → List V
  | 0 => [1,4,5,8,9,12,13,16]
  | 1 => [0,2,3,5]
  | 2 => [1]
  | 3 => [1,4]
  | 4 => [0,3]
  | 5 => [0,1,6,7]
  | 6 => [5]
  | 7 => [5,8]
  | 8 => [0,7]
  | 9 => [0,10,11,13]
  | 10 => [9]
  | 11 => [9,12]
  | 12 => [0,11]
  | 13 => [0,9,14,15]
  | 14 => [13]
  | 15 => [13,16]
  | _ => [0,15]

def Adj (v w : V) : Prop := w ∈ neighbors v
instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ neighbors v))

def witness : J → List V
  | 0 => [1,2,4,6]
  | 1 => [5,6,8,2]
  | 2 => [3,4,5,6,8]
  | 3 => [7,8,1,2,4]
  | 4 => [9,10,12,14]
  | 5 => [13,14,16,10]
  | 6 => [11,12,13,14,16]
  | 7 => [15,16,9,10,12]
  | 8 => [0,3,7,11,15]
  | 9 => [0,3,7,11,15]

def F (j : J) (v : V) : Prop := v ∈ witness j
instance (j : J) (v : V) : Decidable (F j v) := inferInstanceAs (Decidable (v ∈ witness j))

def Fort {W : Type} (E : W → W → Prop) (P : W → Prop) : Prop :=
  (∃ x, P x) ∧ ∀ x y, ¬ P x → P y → E x y → ∃ z, z ≠ y ∧ P z ∧ E x z

theorem simple : (∀ v, ¬ Adj v v) ∧ (∀ v w, Adj v w ↔ Adj w v) := by decide

theorem local_fort : ∀ j, Fort Adj (F j) := by
  unfold Fort
  decide

theorem no_singleton : ∀ j y, F j y → ∃ z, z ≠ y ∧ F j z := by decide

def Port (v : V) : Prop := v ∈ ([2,4,6] : List V)
instance (v : V) : Decidable (Port v) := inferInstanceAs (Decidable (v ∈ ([2,4,6] : List V)))

theorem port_safe : ∀ j y, F j y → Port y → ∃ z, z ≠ y ∧ F j z ∧ Port z := by decide

theorem load_bound : ∀ v, ((List.finRange 10).filter (fun j => decide (F j v))).length ≤ 3 := by decide

-- A graph with arbitrary links between hubs; hub h either attaches to
-- the indicated block by its whole port or does not attach to it.
inductive Vertex (k r : Nat) where
  | block : Fin k → V → Vertex k r
  | hub : Fin r → Vertex k r

def joinedAdj {k r : Nat} (attach : Fin r → Fin k → Prop)
    (H : Fin r → Fin r → Prop) (P : V → Prop) : Vertex k r → Vertex k r → Prop
  | .block i v, .block j w => i = j ∧ Adj v w
  | .hub h, .block j w => attach h j ∧ P w
  | .block i v, .hub h => attach h i ∧ P v
  | .hub h, .hub g => H h g

def Lift {k r : Nat} (i : Fin k) (j : J) : Vertex k r → Prop
  | .block i' v => i' = i ∧ F j v
  | .hub _ => False

theorem lift_fort {k r : Nat} (i : Fin k) (j : J)
    (attach : Fin r → Fin k → Prop) (H : Fin r → Fin r → Prop) (P : V → Prop)
    (safe : ∀ y, F j y → P y → ∃ z, z ≠ y ∧ F j z ∧ P z) :
    Fort (joinedAdj attach H P) (Lift i j) := by
  have hf := local_fort j
  refine ⟨?_, ?_⟩
  · obtain ⟨v,hv⟩ := hf.1
    exact ⟨.block i v, rfl, hv⟩
  · intro x y hx hy he
    cases y with
    | hub h => exact False.elim hy
    | block l v =>
      obtain ⟨rfl,hv⟩ := hy
      cases x with
      | block l w =>
        obtain ⟨rfl,hwv⟩ := he
        have hw : ¬ F j w := fun hw => hx ⟨rfl,hw⟩
        obtain ⟨z,hne,hz,hez⟩ := hf.2 w v hw hv hwv
        exact ⟨.block l z, fun heq => hne (by cases heq; rfl), ⟨rfl,hz⟩, ⟨rfl,hez⟩⟩
      | hub h =>
        obtain ⟨ha,hp⟩ := he
        obtain ⟨z,hne,hz,hpz⟩ := safe v hv hp
        exact ⟨.block l z, fun heq => hne (by cases heq; rfl), ⟨rfl,hz⟩, ⟨ha,hpz⟩⟩

theorem port_lift {k r : Nat} (i : Fin k) (j : J)
    (attach : Fin r → Fin k → Prop) (H : Fin r → Fin r → Prop) :
    Fort (joinedAdj attach H Port) (Lift i j) :=
  lift_fort i j attach H Port (port_safe j)

theorem universal_lift {k r : Nat} (i : Fin k) (j : J)
    (attach : Fin r → Fin k → Prop) (H : Fin r → Fin r → Prop) :
    Fort (joinedAdj attach H (fun _ => True)) (Lift i j) := by
  apply lift_fort
  intro y hy _
  obtain ⟨z,hne,hz⟩ := no_singleton j y hy
  exact ⟨z,hne,hz,trivial⟩

-- Every scaled nonnegative rational cover of the 10 listed forts
-- has total weight at least 10/3 times its denominator.
theorem cover_bound (w : V → Nat) (d : Nat)
    (h : ∀ j : J, d ≤ ((witness j).map w).sum) :
    10*d ≤ 3*((List.finRange 17).map w).sum := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have h4 := h 4; have h5 := h 5; have h6 := h 6; have h7 := h 7
  have h8 := h 8; have h9 := h 9
  simp [witness, List.finRange] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 ⊢
  -- Expand the finite list via its definitional equality.
  omega

theorem amplify (k r : Nat) (z m : Nat) (hz : 10*k ≤ z) (hm : m ≤ 3*k+r) :
    k ≤ z - 3*m + 3*r := by omega

theorem bounded_degree_gap (s z m : Nat) (hz : 40*s ≤ z) (hm : m ≤ 13*s) :
    s ≤ z-3*m := by omega

#print axioms simple
#print axioms local_fort
#print axioms no_singleton
#print axioms port_safe
#print axioms load_bound
#print axioms lift_fort
#print axioms port_lift
#print axioms universal_lift
#print axioms cover_bound
#print axioms amplify
#print axioms bounded_degree_gap

end FortGap94
