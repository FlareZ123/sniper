import Std

namespace PlanarPosetCritic

universe u
variable {V : Type u} {arc : V → V → Prop}

/-- Directed reflexive transitive closure. The argument does not assume finiteness. -/
inductive Reach (arc : V → V → Prop) : V → V → Prop where
  | refl (v : V) : Reach arc v v
  | step {v w t : V} : arc v w → Reach arc w t → Reach arc v t

theorem reachTrans {a b c : V} (hab : Reach arc a b) (hbc : Reach arc b c) :
    Reach arc a c := by
  induction hab with
  | refl _ => exact hbc
  | step h _ ih => exact Reach.step h (ih hbc)

theorem reachEdge {a b : V} (h : arc a b) : Reach arc a b :=
  Reach.step h (Reach.refl b)

def SCC (arc : V → V → Prop) (a b : V) : Prop :=
  Reach arc a b ∧ Reach arc b a

def ForcedOne (arc : V → V → Prop) (seedOne : V → Prop) (a : V) : Prop :=
  ∃ s, seedOne s ∧ Reach arc s a

def ForcedZero (arc : V → V → Prop) (seedZero : V → Prop) (a : V) : Prop :=
  ∃ s, seedZero s ∧ Reach arc a s

def Free (arc : V → V → Prop) (seedOne seedZero : V → Prop) (a : V) : Prop :=
  ¬ ForcedOne arc seedOne a ∧ ¬ ForcedZero arc seedZero a

/-- A directed path between free SCCs cannot pass through a forced SCC. -/
theorem freeBetween {seedOne seedZero : V → Prop} {a b c : V}
    (ha : Free arc seedOne seedZero a) (hc : Free arc seedOne seedZero c)
    (hab : Reach arc a b) (hbc : Reach arc b c) :
    Free arc seedOne seedZero b := by
  constructor
  · rintro ⟨s, hs, hsb⟩
    exact hc.1 ⟨s, hs, reachTrans hsb hbc⟩
  · rintro ⟨s, hs, hbs⟩
    exact ha.2 ⟨s, hs, reachTrans hab hbs⟩

/-- On a path leaving a starting SCC there is an actual first crossing edge. -/
theorem leavesSCC {a b : V} (hab : Reach arc a b) (hba : ¬ Reach arc b a) :
    ∃ x y, SCC arc a x ∧ arc x y ∧ Reach arc y b ∧ ¬ Reach arc y a := by
  induction hab with
  | refl v => exact False.elim (hba (Reach.refl v))
  | @step v w t hvw hwt ih =>
    by_cases hwv : Reach arc w v
    · have htw : ¬ Reach arc t w := fun h => hba (reachTrans h hwv)
      obtain ⟨x, y, hx, hxy, hyt, hyw⟩ := ih htw
      exact ⟨x, y, ⟨reachTrans (reachEdge hvw) hx.1, reachTrans hx.2 hwv⟩,
        hxy, hyt, fun hyv => hyw (reachTrans hyv (reachEdge hvw))⟩
    · exact ⟨v, w, ⟨Reach.refl v, Reach.refl v⟩, hvw, hwt, hwv⟩

/-- Cover in the reachability order of free SCCs. The final disjunction says
that every intermediate free SCC is one of the endpoints. -/
def FreeCover (arc : V → V → Prop) (seedOne seedZero : V → Prop) (a b : V) : Prop :=
  Free arc seedOne seedZero a ∧ Free arc seedOne seedZero b ∧
  Reach arc a b ∧ ¬ Reach arc b a ∧
  ∀ c, Free arc seedOne seedZero c → Reach arc a c → Reach arc c b →
    (Reach arc c a ∨ Reach arc b c)

/-- Every cover edge in the extracted poset is a genuine edge between its SCCs.
Together with freeBetween, this is the combinatorial minor certificate.
Graph embedding preservation under contraction is used analytically. -/
theorem coverActualEdge {seedOne seedZero : V → Prop} {a b : V}
    (h : FreeCover arc seedOne seedZero a b) :
    ∃ x y, SCC arc a x ∧ SCC arc b y ∧ arc x y ∧
      Free arc seedOne seedZero x ∧ Free arc seedOne seedZero y := by
  obtain ⟨ha, hb, hab, hba, hc⟩ := h
  obtain ⟨x, y, hax, hxy, hyb, hya⟩ := leavesSCC hab hba
  have hay := reachTrans hax.1 (reachEdge hxy)
  have hfy := freeBetween ha hb hay hyb
  have hby : Reach arc b y := (hc y hfy hay hyb).resolve_left hya
  have hfx := freeBetween ha hb hax.1 (reachTrans (reachEdge hxy) hyb)
  exact ⟨x, y, hax, ⟨hby, hyb⟩, hxy, hfx, hfy⟩

/-- Boolean semantics of one A-side pad and its neutral two-pad switch.
U constraints are `or`; M constraints are `not both`; r0 is forced out.
The q-r1 edge remains, so crossing the two p-r1 edges is neutral. -/
def OldPad (p q r0 r1 r2 port : Bool) : Prop :=
  r0 = false ∧ (p || r0) = true ∧ (q || r0) = true ∧
  (p && r1) = false ∧ (p && r2) = false ∧
  (q && r1) = false ∧ (q && r2) = false ∧ (port && r0) = false

def SwitchedPair (p q r0 r1 r2 port p' q' r0' r1' r2' port' : Bool) : Prop :=
  r0 = false ∧ (p || r0) = true ∧ (q || r0) = true ∧
  (p && r1') = false ∧ (p && r2) = false ∧
  (q && r1) = false ∧ (q && r2) = false ∧ (port && r0) = false ∧
  r0' = false ∧ (p' || r0') = true ∧ (q' || r0') = true ∧
  (p' && r1) = false ∧ (p' && r2') = false ∧
  (q' && r1') = false ∧ (q' && r2') = false ∧ (port' && r0') = false

theorem oldPadForced (p q r0 r1 r2 port : Bool) :
    OldPad p q r0 r1 r2 port ↔
    p = true ∧ q = true ∧ r0 = false ∧ r1 = false ∧ r2 = false := by
  cases p <;> cases q <;> cases r0 <;> cases r1 <;> cases r2 <;> cases port <;> simp [OldPad]

theorem neutralSwitch (p q r0 r1 r2 port p' q' r0' r1' r2' port' : Bool) :
    SwitchedPair p q r0 r1 r2 port p' q' r0' r1' r2' port' ↔
    OldPad p q r0 r1 r2 port ∧ OldPad p' q' r0' r1' r2' port' := by
  rw [oldPadForced, oldPadForced]
  constructor
  · intro h
    rcases h with ⟨hr0, hp0, hq0, _, _, hq1, hq2, _, hr0', hp0', hq0', _, _, hq1', hq2', _⟩
    subst r0; subst r0'
    have hp : p = true := by simpa using hp0
    have hq : q = true := by simpa using hq0
    have hp' : p' = true := by simpa using hp0'
    have hq' : q' = true := by simpa using hq0'
    subst p; subst q; subst p'; subst q'
    simp_all
  · rintro ⟨⟨rfl,rfl,rfl,rfl,rfl⟩,⟨rfl,rfl,rfl,rfl,rfl⟩⟩
    simp [SwitchedPair]

#print axioms reachTrans
#print axioms reachEdge
#print axioms freeBetween
#print axioms leavesSCC
#print axioms coverActualEdge
#print axioms oldPadForced
#print axioms neutralSwitch

end PlanarPosetCritic
