import Lean

set_option warningAsError true

namespace FishboneFixedPoint119

abbrev Pred (X : Type) := X → Prop

def Included {X : Type} (A B : Pred X) : Prop := ∀ x, A x → B x

def Monotone {X : Type} (F : Pred X → Pred X) : Prop :=
  ∀ A B, Included A B → Included (F A) (F B)

def Antitone {X Y : Type} (F : Pred X → Pred Y) : Prop :=
  ∀ A B, Included A B → Included (F B) (F A)

/-- The union of post-fixed predicates of a monotone endomorphism is fixed. -/
theorem fixedPoint {X : Type} (F : Pred X → Pred X) (hF : Monotone F) :
    ∃ A : Pred X, ∀ x, A x ↔ F A x := by
  let A : Pred X := fun x => ∃ B : Pred X, Included B (F B) ∧ B x
  have hA : Included A (F A) := by
    intro x hx
    obtain ⟨B, hB, hBx⟩ := hx
    have hBA : Included B A := by
      intro y hy
      exact ⟨B, hB, hy⟩
    exact hF B A hBA x (hB x hBx)
  have hFA : Included (F A) A := by
    intro x hx
    exact ⟨F A, hF A (F A) hA, hx⟩
  exact ⟨A, fun x => ⟨hA x, hFA x⟩⟩

/-- Two mutually antitone response maps have a simultaneous fixed point. -/
theorem mutualAntitone {X Y : Type}
    (F : Pred Y → Pred X) (G : Pred X → Pred Y)
    (hF : Antitone F) (hG : Antitone G) :
    ∃ A : Pred X, ∃ B : Pred Y,
      (∀ x, A x ↔ F B x) ∧ (∀ y, B y ↔ G A y) := by
  have h : Monotone (fun A => F (G A)) := by
    intro A B hAB
    exact hF (G B) (G A) (hG A B hAB)
  obtain ⟨A, hA⟩ := fixedPoint (fun A => F (G A)) h
  exact ⟨A, G A, hA, fun _ => Iff.rfl⟩

/-- Abstract graph-neighborhood ideal interface. The predicates `smallX` and
`smallY` need only be downward closed. Their argument includes the selected
vertices on the opposite side; internal and external finite offsets may be
absorbed into these predicates. -/
theorem neighborhoodFixedPoint {X Y : Type}
    (smallX : X → Pred Y → Prop) (smallY : Y → Pred X → Prop)
    (hX : ∀ x A B, Included A B → smallX x B → smallX x A)
    (hY : ∀ y A B, Included A B → smallY y B → smallY y A) :
    ∃ A : Pred X, ∃ B : Pred Y,
      (∀ x, A x ↔ smallX x B) ∧ (∀ y, B y ↔ smallY y A) := by
  apply mutualAntitone (fun B x => smallX x B) (fun A y => smallY y A)
  · intro A B hAB x hx
    exact hX x A B hAB hx
  · intro A B hAB y hy
    exact hY y A B hAB hy

/-- A finite predicate is contained in the membership predicate of a finite list. -/
def ListFinite {X : Type} (A : Pred X) : Prop :=
  ∃ l : List X, ∀ x, A x → x ∈ l

theorem listFinite_mono {X : Type} {A B : Pred X} (h : Included A B)
    (hB : ListFinite B) : ListFinite A := by
  obtain ⟨l, hl⟩ := hB
  exact ⟨l, fun x hx => hl x (h x hx)⟩

theorem listFinite_sum {X Y : Type} (A : Pred (Sum X Y)) :
    ListFinite A ↔ ListFinite (fun x => A (Sum.inl x)) ∧
      ListFinite (fun y => A (Sum.inr y)) := by
  constructor
  · rintro ⟨l, hl⟩
    let left : Sum X Y → Option X := fun s => match s with
      | .inl x => some x
      | .inr _ => none
    let right : Sum X Y → Option Y := fun s => match s with
      | .inl _ => none
      | .inr y => some y
    constructor
    · refine ⟨l.filterMap left, ?_⟩
      intro x hx
      exact List.mem_filterMap.mpr ⟨Sum.inl x, hl _ hx, rfl⟩
    · refine ⟨l.filterMap right, ?_⟩
      intro y hy
      exact List.mem_filterMap.mpr ⟨Sum.inr y, hl _ hy, rfl⟩
  · rintro ⟨⟨l, hl⟩, ⟨r, hr⟩⟩
    refine ⟨l.map Sum.inl ++ r.map Sum.inr, ?_⟩
    intro z hz
    cases z with
    | inl x => exact List.mem_append_left _ (List.mem_map.mpr ⟨x, hl x hz, rfl⟩)
    | inr y => exact List.mem_append_right _ (List.mem_map.mpr ⟨y, hr y hz, rfl⟩)

/-- The selected vertices are exactly those with finitely many selected
neighbors, for every graph partitioned into two internally locally finite
subgraphs. Symmetry and irreflexivity are unnecessary for this equation. -/
theorem twoTubes {X Y : Type} (adj : Sum X Y → Sum X Y → Prop)
    (hX : ∀ x : X, ListFinite (fun z : X => adj (.inl x) (.inl z)))
    (hY : ∀ y : Y, ListFinite (fun z : Y => adj (.inr y) (.inr z))) :
    ∃ T : Pred (Sum X Y), ∀ v, T v ↔
      ListFinite (fun w => T w ∧ adj v w) := by
  let smallX := fun (x : X) (B : Pred Y) =>
    ListFinite (fun y => B y ∧ adj (.inl x) (.inr y))
  let smallY := fun (y : Y) (A : Pred X) =>
    ListFinite (fun x => A x ∧ adj (.inr y) (.inl x))
  have mx : ∀ x A B, Included A B → smallX x B → smallX x A := by
    intro x A B hAB hB
    exact listFinite_mono (fun y hy => ⟨hAB y hy.1, hy.2⟩) hB
  have my : ∀ y A B, Included A B → smallY y B → smallY y A := by
    intro y A B hAB hB
    exact listFinite_mono (fun x hx => ⟨hAB x hx.1, hx.2⟩) hB
  obtain ⟨A, B, hA, hB⟩ := neighborhoodFixedPoint smallX smallY mx my
  let T : Pred (Sum X Y) := fun v => match v with
    | .inl x => A x
    | .inr y => B y
  refine ⟨T, ?_⟩
  intro v
  cases v with
  | inl x =>
    have hfin : ListFinite (fun z : X => T (.inl z) ∧ adj (.inl x) (.inl z)) :=
      listFinite_mono (fun _ hz => hz.2) (hX x)
    rw [listFinite_sum]
    exact ⟨fun hx => ⟨hfin, (hA x).mp hx⟩, fun h => (hA x).mpr h.2⟩
  | inr y =>
    have hfin : ListFinite (fun z : Y => T (.inr z) ∧ adj (.inr y) (.inr z)) :=
      listFinite_mono (fun _ hz => hz.2) (hY y)
    rw [listFinite_sum]
    exact ⟨fun hy => ⟨(hB y).mp hy, hfin⟩, fun h => (hB y).mpr h.1⟩

#print axioms fixedPoint
#print axioms mutualAntitone
#print axioms neighborhoodFixedPoint
#print axioms listFinite_sum
#print axioms twoTubes

end FishboneFixedPoint119
