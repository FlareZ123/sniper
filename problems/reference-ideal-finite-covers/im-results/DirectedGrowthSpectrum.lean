import Std

namespace DirectedGrowthSpectrum
universe u
variable {α : Type u}

def PosAllowed (E : α → α → Prop) (i j : α) : Prop := ∀ k, E j k → E i k
def NegAllowed (E : α → α → Prop) (i j : α) : Prop := ∀ k, E k i → E k j

def Compatible (E : α → α → Prop) (S T : α → Prop) : Prop :=
  ∀ i j, S i → T j → ¬ E i j

def PosClosure (E : α → α → Prop) (S : α → Prop) (j : α) : Prop :=
  ∃ i, S i ∧ PosAllowed E i j

def NegClosure (E : α → α → Prop) (T : α → Prop) (i : α) : Prop :=
  ∃ j, T j ∧ NegAllowed E i j

variable {E : α → α → Prop} {S T U D : α → Prop}

-- Saturating a compatible selection by all smaller closed neighborhoods on
-- either side does not introduce any conflicting arc.
theorem compatible_closures (h : Compatible E S T) :
    Compatible E (PosClosure E S) (NegClosure E T) := by
  intro j k hj hk hjk
  obtain ⟨i,hi,hij⟩ := hj
  obtain ⟨l,hl,hkl⟩ := hk
  exact h i l hi hl (hkl i (hij k hjk))

theorem pos_closure_closed {i j : α} (hi : PosClosure E S i)
    (hij : PosAllowed E i j) : PosClosure E S j := by
  obtain ⟨k,hk,hki⟩ := hi
  exact ⟨k,hk,fun l h => hki l (hij l h)⟩

theorem neg_closure_closed {i j : α} (hj : NegClosure E T j)
    (hij : NegAllowed E i j) : NegClosure E T i := by
  obtain ⟨k,hk,hjk⟩ := hj
  exact ⟨k,hk,fun l h => hjk l (hij l h)⟩

-- Closed-neighborhood classes give uniform conflicts, so compressing the
-- bipartite graph by these classes does not lose compatible selections.
theorem class_conflict_invariant {i i' j j' : α}
    (hp : ∀ k, E i k ↔ E i' k) (hn : ∀ k, E k j ↔ E k j') :
    E i j ↔ E i' j' :=
  Iff.trans (hp j) (hn i')

def PosSingletonMin (E : α → α → Prop) (U : α → Prop) (i : α) : Prop :=
  ∀ j, U j → PosAllowed E i j → j = i

def NegSingletonMin (E : α → α → Prop) (D : α → Prop) (j : α) : Prop :=
  ∀ i, D i → NegAllowed E i j → i = j

-- A full compatible sign assignment has no internal permitted positive or
-- negative tail iff all its signed labels are singleton-minimal classes.
theorem safe_full_sign_iff_minimal (hrefl : ∀ i, E i i)
    (hpart : ∀ i, S i ∨ T i)
    (hcomp : Compatible E S T)
    (hu : ∀ i, S i → U i) (hd : ∀ i, T i → D i) :
    ((∀ i j, S i → S j → PosAllowed E i j → j = i) ∧
     (∀ i j, T i → T j → NegAllowed E i j → i = j)) ↔
    ((∀ i, S i → PosSingletonMin E U i) ∧
     (∀ j, T j → NegSingletonMin E D j)) := by
  constructor
  · intro ⟨hp,hn⟩
    constructor
    · intro i hi j _ hij
      cases hpart j with
      | inl hj => exact hp i j hi hj hij
      | inr hj => exact False.elim (hcomp i j hi hj (hij j (hrefl j)))
    · intro j hj i _ hij
      cases hpart i with
      | inl hi => exact False.elim (hcomp i j hi hj (hij i (hrefl i)))
      | inr hi => exact hn i j hi hj hij
  · intro ⟨hp,hn⟩
    constructor
    · intro i j hi hj hij
      exact hp i hi j (hu j hj) hij
    · intro i j hi hj hij
      exact hn j hj i (hd i hi) hij

#print axioms compatible_closures
#print axioms pos_closure_closed
#print axioms neg_closure_closed
#print axioms class_conflict_invariant
#print axioms safe_full_sign_iff_minimal
end DirectedGrowthSpectrum
