/- Exact existential cut certificates for a seven-phase cyclic relation.
   No finiteness assumption in the logic. The CNF uses finite legal pair states. -/
import Std

namespace W7CutAgent31

variable {S : Type} (e0 e1 e2 e3 e4 e5 e6 : S → S → Prop)

def closedSeven : Prop :=
  ∃ s t1 t2 t3 t4 t5 t6,
    e0 s t1 ∧ e1 t1 t2 ∧ e2 t2 t3 ∧ e3 t3 t4 ∧
    e4 t4 t5 ∧ e5 t5 t6 ∧ e6 t6 s

def leftThree (s t : S) : Prop := ∃ a b, e0 s a ∧ e1 a b ∧ e2 b t

def rightFour (t s : S) : Prop := ∃ a b c, e3 t a ∧ e4 a b ∧ e5 b c ∧ e6 c s

def splitCertificate : Prop :=
  ∃ z : S → S → Prop,
    (∀ s t, z s t → ¬ leftThree e0 e1 e2 s t) ∧
    (∀ s t, ¬ z s t → ¬ rightFour e3 e4 e5 e6 t s)

theorem split_iff : splitCertificate e0 e1 e2 e3 e4 e5 e6 ↔
    ¬ closedSeven e0 e1 e2 e3 e4 e5 e6 := by
  constructor
  · rintro ⟨z, hl, hr⟩ ⟨s,a,b,c,d,f,g,h0,h1,h2,h3,h4,h5,h6⟩
    by_cases hz : z s c
    · exact hl s c hz ⟨a,b,h0,h1,h2⟩
    · exact hr s c hz ⟨d,f,g,h3,h4,h5,h6⟩
  · intro hn
    refine ⟨fun s t => ¬ leftThree e0 e1 e2 s t, ?_, ?_⟩
    · intro _ _ h
      exact h
    · intro s t hnr ⟨d,f,g,h3,h4,h5,h6⟩
      apply hnr
      intro ⟨a,b,h0,h1,h2⟩
      exact hn ⟨s,a,b,t,d,f,g,h0,h1,h2,h3,h4,h5,h6⟩

def reachCertificate : Prop :=
  ∃ r2 r3 r4 r5 : S → S → Prop,
    (∀ s a b, e0 s a → e1 a b → r2 s b) ∧
    (∀ s a b, r2 s a → e2 a b → r3 s b) ∧
    (∀ s a b, r3 s a → e3 a b → r4 s b) ∧
    (∀ s a b, r4 s a → e4 a b → r5 s b) ∧
    (∀ s a b, r5 s a → e5 a b → e6 b s → False)

theorem reach_iff : reachCertificate e0 e1 e2 e3 e4 e5 e6 ↔
    ¬ closedSeven e0 e1 e2 e3 e4 e5 e6 := by
  constructor
  · rintro ⟨r2,r3,r4,r5,h2,h3,h4,h5,h6⟩ ⟨s,a,b,c,d,f,g,p0,p1,p2,p3,p4,p5,p6⟩
    exact h6 s f g (h5 s d f (h4 s c d (h3 s b c (h2 s a b p0 p1) p2) p3) p4) p5 p6
  · intro hn
    let r2 := fun s b => ∃ a, e0 s a ∧ e1 a b
    let r3 := fun s c => ∃ b, r2 s b ∧ e2 b c
    let r4 := fun s d => ∃ c, r3 s c ∧ e3 c d
    let r5 := fun s f => ∃ d, r4 s d ∧ e4 d f
    refine ⟨r2,r3,r4,r5, ?_, ?_, ?_, ?_, ?_⟩
    · intro s a b h0 h1
      exact ⟨a,h0,h1⟩
    · intro s b c h h2
      exact ⟨b,h,h2⟩
    · intro s c d h h3
      exact ⟨c,h,h3⟩
    · intro s d f h h4
      exact ⟨d,h,h4⟩
    · intro s f g ⟨d,⟨c,⟨b,⟨a,h0,h1⟩,h2⟩,h3⟩,h4⟩ h5 h6
      exact hn ⟨s,a,b,c,d,f,g,h0,h1,h2,h3,h4,h5,h6⟩

-- A structural legality relation D contains all seven miss relations.
-- The layer-2 states may be pruned to legal two-step forward states,
-- and layer 5 to states with a legal two-step continuation back to s.
variable (D : S → S → Prop)

def twoStep (s t : S) : Prop := ∃ a, D s a ∧ D a t

def prunedCertificate : Prop :=
  ∃ r2 r3 r4 r5 : S → S → Prop,
    (∀ s t, r2 s t → twoStep D s t) ∧
    (∀ s t, r5 s t → twoStep D t s) ∧
    (∀ s a b, e0 s a → e1 a b → r2 s b) ∧
    (∀ s a b, r2 s a → e2 a b → r3 s b) ∧
    (∀ s a b, r3 s a → e3 a b → r4 s b) ∧
    (∀ s a b, r4 s a → e4 a b → twoStep D b s → r5 s b) ∧
    (∀ s a b, r5 s a → e5 a b → e6 b s → False)

theorem pruned_iff (d0 : ∀ a b, e0 a b → D a b)
    (d1 : ∀ a b, e1 a b → D a b)
    (d5 : ∀ a b, e5 a b → D a b)
    (d6 : ∀ a b, e6 a b → D a b) :
    prunedCertificate e0 e1 e2 e3 e4 e5 e6 D ↔
      ¬ closedSeven e0 e1 e2 e3 e4 e5 e6 := by
  constructor
  · rintro ⟨r2,r3,r4,r5,_,_,h2,h3,h4,h5,h6⟩ ⟨s,a,b,c,d,f,g,p0,p1,p2,p3,p4,p5,p6⟩
    have hb : twoStep D f s := ⟨g,d5 f g p5,d6 g s p6⟩
    exact h6 s f g (h5 s d f (h4 s c d (h3 s b c (h2 s a b p0 p1) p2) p3) p4 hb) p5 p6
  · intro hn
    obtain ⟨r2,r3,r4,r5,h2,h3,h4,h5,h6⟩ :=
      (reach_iff e0 e1 e2 e3 e4 e5 e6).2 hn
    refine ⟨fun s t => r2 s t ∧ twoStep D s t,r3,r4,
      fun s t => r5 s t ∧ twoStep D t s, ?_, ?_, ?_, ?_, h4, ?_, ?_⟩
    · intro _ _ h
      exact h.2
    · intro _ _ h
      exact h.2
    · intro s a b p0 p1
      exact ⟨h2 s a b p0 p1,⟨a,d0 s a p0,d1 a b p1⟩⟩
    · intro s a b h p2
      exact h3 s a b h.1 p2
    · intro s a b h p4 hd
      exact ⟨h5 s a b h p4,hd⟩
    · intro s a b h p5 p6
      exact h6 s a b h.1 p5 p6

-- A shared blocker can be weaker than the disjunction of the two actual
-- hits. Existentially this is exact: choose the full disjunction for the
-- converse. This is the one-way gate used by reachhit.
theorem oneWayBlocker (hitA hitB : Prop) :
    (∃ h : Prop, (h → hitA ∨ hitB) ∧ h) ↔ hitA ∨ hitB := by
  constructor
  · rintro ⟨h,hh,ht⟩
    exact hh ht
  · intro ht
    exact ⟨hitA ∨ hitB,id,ht⟩

-- A proper colour-pair state is an unequal ordered pair from a palette.
-- In the actual generator the six available colours exclude both hubs.
structure PairState (C : Type) where
  a : C
  b : C
  distinct : a ≠ b

def shift {C : Type} (s t : PairState C) : Prop := s.b = t.a

theorem twoStep_shift {C : Type} (s t : PairState C) :
    twoStep (shift (C := C)) s t ↔ s.b ≠ t.a := by
  constructor
  · rintro ⟨m,hm,hn⟩
    intro h
    apply m.distinct
    exact hm.symm.trans (h.trans hn.symm)
  · intro h
    exact ⟨⟨s.b,t.a,h⟩,rfl,rfl⟩

#print axioms split_iff
#print axioms reach_iff
#print axioms pruned_iff
#print axioms oneWayBlocker
#print axioms twoStep_shift
end W7CutAgent31
