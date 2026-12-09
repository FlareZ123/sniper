import Std

/-! Core graph-lattice identities for the polar SEP with a universal vertex.
    No Ehrhart or enriched-poset theorem is assumed here. The exact bijection
    is on integer potential/mask pairs, before finite counting. -/
namespace PolarApex101

variable {α β : Type}

def mag (x : Int) : Int := if 0 ≤ x then x else -x

def signed (b : Bool) (x : Int) : Int := if b then x else -x

def signBit (x : Int) : Bool := decide (0 ≤ x)

def swapOne (b : Bool) (x : Int) : Bool × Int :=
  if x = 0 then (b, 0) else (signBit x, signed b (mag x))

theorem mag_nonneg (x : Int) : 0 ≤ mag x := by
  unfold mag
  split <;> omega

theorem mag_signed (b : Bool) (x : Int) (hx : 0 ≤ x) : mag (signed b x) = x := by
  cases b <;> simp [signed, mag] <;> omega

theorem swapOne_value (b : Bool) (x : Int) : (swapOne b x).2 = signed b (mag x) := by
  by_cases hx : x = 0
  · subst x
    cases b <;> simp [swapOne, signed, mag]
  · simp [swapOne, hx]

theorem swapOne_involution (b : Bool) (x : Int) :
    swapOne (swapOne b x).1 (swapOne b x).2 = (b, x) := by
  by_cases hz : x = 0
  · subst x
    simp [swapOne]
  · by_cases hp : 0 ≤ x
    · have hpos : 0 < x := by omega
      have hn : ¬ 0 ≤ -x := by omega
      cases b <;> simp [swapOne, signBit, signed, mag, hz, hp] <;> omega
    · have hn : 0 ≤ -x := by omega
      have hneg : x < 0 := by omega
      cases b <;> simp [swapOne, signBit, signed, mag, hz, hp] <;> omega

-- The mathematical graph may be any relation; no simplicity hypothesis is
-- needed for these identities. The universal vertex is omitted and fixed at 0.
def Box (t : Int) (f : α → Int) : Prop := ∀ i, -t ≤ f i ∧ f i ≤ t

def Lip (t : Int) (adj : α → α → Prop) (f : α → Int) : Prop :=
  Box t f ∧ ∀ i j, adj i j → -t ≤ f i - f j ∧ f i - f j ≤ t

def Cut (t : Int) (adj : α → α → Prop) (b : α → Bool) (f : α → Int) : Prop :=
  (∀ i, mag (f i) ≤ t) ∧
  ∀ i j, adj i j → b i ≠ b j → mag (f i) + mag (f j) ≤ t

def swapAll (p : (α → Bool) × (α → Int)) : (α → Bool) × (α → Int) :=
  (fun i => (swapOne (p.1 i) (p.2 i)).1,
   fun i => (swapOne (p.1 i) (p.2 i)).2)

theorem swapAll_involution (p : (α → Bool) × (α → Int)) : swapAll (swapAll p) = p := by
  apply Prod.ext
  · funext i
    exact congrArg Prod.fst (swapOne_involution (p.1 i) (p.2 i))
  · funext i
    exact congrArg Prod.snd (swapOne_involution (p.1 i) (p.2 i))

theorem signed_box (b : Bool) (x t : Int) (hx : 0 ≤ x) :
    (-t ≤ signed b x ∧ signed b x ≤ t) ↔ x ≤ t := by
  cases b <;> simp [signed] <;> omega

theorem signed_edge (b c : Bool) (x y t : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hxt : x ≤ t) (hyt : y ≤ t) :
    (-t ≤ signed b x - signed c y ∧ signed b x - signed c y ≤ t) ↔
    (b ≠ c → x + y ≤ t) := by
  cases b <;> cases c <;> simp [signed] <;> omega

theorem cut_iff_lip (t : Int) (adj : α → α → Prop) (p : (α → Bool) × (α → Int)) :
    Cut t adj p.1 p.2 ↔ Lip t adj (swapAll p).2 := by
  constructor
  · rintro ⟨hb, he⟩
    constructor
    · intro i
      change -t ≤ (swapOne (p.1 i) (p.2 i)).2 ∧ (swapOne (p.1 i) (p.2 i)).2 ≤ t
      rw [swapOne_value]
      exact (signed_box _ _ _ (mag_nonneg _)).mpr (hb i)
    · intro i j hij
      change -t ≤ (swapOne (p.1 i) (p.2 i)).2 - (swapOne (p.1 j) (p.2 j)).2 ∧ _
      simp only [swapAll, swapOne_value]
      exact (signed_edge _ _ _ _ _ (mag_nonneg _) (mag_nonneg _) (hb i) (hb j)).mpr (he i j hij)
  · rintro ⟨hb, he⟩
    have hm : ∀ i, mag (p.2 i) ≤ t := by
      intro i
      have h := hb i
      change -t ≤ (swapOne (p.1 i) (p.2 i)).2 ∧ (swapOne (p.1 i) (p.2 i)).2 ≤ t at h
      rw [swapOne_value] at h
      exact (signed_box _ _ _ (mag_nonneg _)).mp h
    refine ⟨hm, ?_⟩
    intro i j hij
    have h := he i j hij
    simp only [swapAll, swapOne_value] at h
    exact (signed_edge _ _ _ _ _ (mag_nonneg _) (mag_nonneg _) (hm i) (hm j)).mp h

-- All-domain inverse witnesses including zero coordinates. Restricting this
-- involution to the predicates is a literal bijection, not merely a count test.
theorem exact_bijection (t : Int) (adj : α → α → Prop) :
    ∃ F : (α → Bool) × (α → Int) → (α → Bool) × (α → Int),
      (∀ p, F (F p) = p) ∧
      (∀ p, Cut t adj p.1 p.2 ↔ Lip t adj (F p).2) :=
  ⟨swapAll, swapAll_involution, cut_iff_lip t adj⟩

-- Root-identified gluing: deleting the common root coordinate identifies the
-- combined integer lattice with the direct product. These are inverse maps on
-- all potential functions, and graph Lipschitz constraints factor exactly.
def combine (p : (α → Int) × (β → Int)) : Sum α β → Int :=
  Sum.elim p.1 p.2

def restrict (f : Sum α β → Int) : (α → Int) × (β → Int) :=
  (fun i => f (.inl i), fun j => f (.inr j))

theorem restrict_combine (p : (α → Int) × (β → Int)) : restrict (combine p) = p := by
  cases p
  rfl

theorem combine_restrict (f : Sum α β → Int) : combine (restrict f) = f := by
  funext i
  cases i <;> rfl

def RootLip (t : Int) (adj : α → α → Prop) (rootAdj : α → Prop) (f : α → Int) : Prop :=
  (∀ i, rootAdj i → -t ≤ f i ∧ f i ≤ t) ∧
  (∀ i j, adj i j → -t ≤ f i - f j ∧ f i - f j ≤ t)

def glAdj (a : α → α → Prop) (b : β → β → Prop) : Sum α β → Sum α β → Prop
  | .inl i, .inl j => a i j
  | .inr i, .inr j => b i j
  | _, _ => False

def glRoot (a : α → Prop) (b : β → Prop) : Sum α β → Prop := Sum.elim a b

theorem glued_iff (t : Int) (a : α → α → Prop) (b : β → β → Prop)
    (ra : α → Prop) (rb : β → Prop) (p : (α → Int) × (β → Int)) :
    RootLip t (glAdj a b) (glRoot ra rb) (combine p) ↔
    RootLip t a ra p.1 ∧ RootLip t b rb p.2 := by
  constructor
  · rintro ⟨hr, he⟩
    exact ⟨⟨fun i h => hr (.inl i) h, fun i j h => he (.inl i) (.inl j) h⟩,
           ⟨fun i h => hr (.inr i) h, fun i j h => he (.inr i) (.inr j) h⟩⟩
  · rintro ⟨⟨ar, ae⟩, ⟨br, be⟩⟩
    constructor
    · intro i h
      cases i with
      | inl i => exact ar i h
      | inr i => exact br i h
    · intro i j h
      cases i <;> cases j
      · exact ae _ _ h
      · exact False.elim h
      · exact False.elim h
      · exact be _ _ h

#print axioms swapOne_involution
#print axioms swapAll_involution
#print axioms cut_iff_lip
#print axioms exact_bijection
#print axioms restrict_combine
#print axioms combine_restrict
#print axioms glued_iff
end PolarApex101
