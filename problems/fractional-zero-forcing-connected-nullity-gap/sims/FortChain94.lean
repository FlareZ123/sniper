import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace FortChain94

abbrev V := Fin 18
abbrev J := Fin 10

-- The two H roots are 0 and 17, linked by a bridge.
def neighbors : V → List V
  | 0 => [1,4,5,8,17]
  | 1 => [0,2,3,5]
  | 2 => [1]
  | 3 => [1,4]
  | 4 => [0,3]
  | 5 => [0,1,6,7]
  | 6 => [5]
  | 7 => [5,8]
  | 8 => [0,7]
  | 9 => [17,10,11,13]
  | 10 => [9]
  | 11 => [9,12]
  | 12 => [17,11]
  | 13 => [17,9,14,15]
  | 14 => [13]
  | 15 => [13,16]
  | 16 => [17,15]
  | _ => [0,9,12,13,16]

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
  | 8 => [0,17,3,7,11,15]
  | 9 => [0,17,3,7,11,15]

def F (j : J) (v : V) : Prop := v ∈ witness j
instance (j : J) (v : V) : Decidable (F j v) := inferInstanceAs (Decidable (v ∈ witness j))

def Safe {W : Type} (E : W → W → Prop) (P : W → Prop) : Prop :=
  ∀ x y, ¬ P x → P y → E x y → ∃ z, z ≠ y ∧ P z ∧ E x z

def Fort {W : Type} (E : W → W → Prop) (P : W → Prop) : Prop := (∃ x, P x) ∧ Safe E P

theorem simple : (∀ v, ¬ Adj v v) ∧ (∀ v w, Adj v w ↔ Adj w v) := by decide

theorem local_fort : ∀ j, Fort Adj (F j) := by
  unfold Fort Safe
  decide

theorem degree_bound : ∀ v, (neighbors v).length ≤ 5 := by decide

theorem load_bound : ∀ v, ((List.finRange 10).filter (fun j => decide (F j v))).length ≤ 3 := by decide

theorem leaf_load : ((List.finRange 10).filter (fun j => decide (F j 2))).length = 3 ∧
    ((List.finRange 10).filter (fun j => decide (F j 10))).length = 3 := by decide

-- Abstract graph gluing: embeddings share just one vertex; the two
-- adjacencies agree on their induced images and every edge is from a side.
-- P is the joined predicate with exact restrictions P1 and P2.
theorem glue_fort {A B C : Type} {E1 : A → A → Prop} {E2 : B → B → Prop}
    {E : C → C → Prop} {P1 : A → Prop} {P2 : B → Prop} {P : C → Prop}
    (f : A → C) (g : B → C)
    (fi : ∀ a b, f a = f b → a = b) (gi : ∀ a b, g a = g b → a = b)
    (edge1 : ∀ a b, E1 a b → E (f a) (f b))
    (edge2 : ∀ a b, E2 a b → E (g a) (g b))
    (allEdges : ∀ x y, E x y →
       (∃ a b, x = f a ∧ y = f b ∧ E1 a b) ∨ (∃ a b, x = g a ∧ y = g b ∧ E2 a b))
    (mem1 : ∀ a, P (f a) ↔ P1 a) (mem2 : ∀ a, P (g a) ↔ P2 a)
    (h1 : Safe E1 P1) (h2 : Safe E2 P2)
    (nonempty : (∃ a, P1 a) ∨ (∃ b, P2 b)) : Fort E P := by
  refine ⟨?_, ?_⟩
  · rcases nonempty with ⟨a,ha⟩ | ⟨b,hb⟩
    · exact ⟨f a, (mem1 a).2 ha⟩
    · exact ⟨g b, (mem2 b).2 hb⟩
  · intro x y hx hy he
    rcases allEdges x y he with ⟨a,b,rfl,rfl,hab⟩ | ⟨a,b,rfl,rfl,hab⟩
    · obtain ⟨z,hne,hz,hez⟩ := h1 a b (fun h => hx ((mem1 a).2 h)) ((mem1 b).1 hy) hab
      exact ⟨f z, fun heq => hne (fi z b heq), (mem1 z).2 hz, edge1 a z hez⟩
    · obtain ⟨z,hne,hz,hez⟩ := h2 a b (fun h => hx ((mem2 a).2 h)) ((mem2 b).1 hy) hab
      exact ⟨g z, fun heq => hne (gi z b heq), (mem2 z).2 hz, edge2 a z hez⟩

theorem empty_safe {A : Type} (E : A → A → Prop) : Safe E (fun _ => False) := by
  intro x y hx hy he
  exact False.elim hy

theorem cover_bound (w : V → Nat) (d : Nat)
    (h : ∀ j : J, d ≤ ((witness j).map w).sum) :
    10*d ≤ 3*((List.finRange 18).map w).sum := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have h4 := h 4; have h5 := h 5; have h6 := h 6; have h7 := h 7
  have h8 := h 8; have h9 := h 9
  simp [witness, List.finRange] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 ⊢
  omega

theorem chain_arithmetic (k z m : Nat) (hz : 7*k+3 ≤ z) (hm : m ≤ 2*k+1) :
    k ≤ z-3*m := by omega

#print axioms simple
#print axioms local_fort
#print axioms degree_bound
#print axioms load_bound
#print axioms leaf_load
#print axioms glue_fort
#print axioms empty_safe
#print axioms cover_bound
#print axioms chain_arithmetic

end FortChain94
