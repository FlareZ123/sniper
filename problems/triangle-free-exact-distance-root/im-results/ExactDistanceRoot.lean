import Std

namespace ExactDistanceRoot

variable {V : Type}

abbrev Graph (V : Type) := V → V → Prop

def Symmetric (H : Graph V) : Prop := ∀ ⦃x y⦄, H x y → H y x

def Loopless (H : Graph V) : Prop := ∀ x, ¬ H x x

def TriangleFree (H : Graph V) : Prop := ∀ ⦃x y z⦄, H x y → H y z → ¬ H x z

def ExactSq (H : Graph V) (x y : V) : Prop :=
  x ≠ y ∧ ¬ H x y ∧ ∃ z, H x z ∧ H z y

def HasCross (H : Graph V) (color : V → Bool) (x : V) : Prop :=
  ∃ y, H x y ∧ color x ≠ color y

theorem twoStepSame (H : Graph V) (color : V → Bool)
    (tf : TriangleFree H)
    (same : ∀ ⦃x y⦄, ExactSq H x y → color x = color y)
    {x y z : V} (hxy : H x y) (hyz : H y z) : color x = color z := by
  by_cases hxz : x = z
  · rw [hxz]
  · exact same ⟨hxz, tf hxy hyz, y, hxy, hyz⟩

theorem allCrossOfOne (H : Graph V) (color : V → Bool)
    (hs : Symmetric H) (tf : TriangleFree H)
    (same : ∀ ⦃x y⦄, ExactSq H x y → color x = color y)
    {x z : V} (hx : HasCross H color x) (hxz : H x z) : color x ≠ color z := by
  obtain ⟨y, hxy, hdiff⟩ := hx
  have hyz := twoStepSame H color tf same (hs hxy) hxz
  intro h
  exact hdiff (h.trans hyz.symm)

theorem crossPropagates (H : Graph V) (color : V → Bool)
    (hs : Symmetric H) (tf : TriangleFree H)
    (same : ∀ ⦃x y⦄, ExactSq H x y → color x = color y)
    {x z : V} (hx : HasCross H color x) (h : ExactSq H x z) :
    HasCross H color z := by
  have hxz := same h
  obtain ⟨_, _, y, hxy, hyz⟩ := h
  have hdiff := allCrossOfOne H color hs tf same hx hxy
  refine ⟨y, hs hyz, ?_⟩
  intro hz
  exact hdiff (hxz.trans hz)

/-- The extra observation that makes the bipartite hardness reduction work
    for triangle-free exact-distance roots. -/
theorem forcedBipartite (H : Graph V) (color : V → Bool) (u p q : V)
    (hs : Symmetric H) (hl : Loopless H) (tf : TriangleFree H)
    (same : ∀ ⦃x y⦄, ExactSq H x y → color x = color y)
    (_hu : color u = false) (hp : color p = true) (hq : color q = true) (hpq : p ≠ q)
    (univ : ∀ x, color x = false → x ≠ u → ExactSq H x u)
    (clique : ∀ x y, color x = true → color y = true → x ≠ y → ExactSq H x y) :
    ∀ ⦃x y⦄, H x y → color x ≠ color y := by
  obtain ⟨_, _, a, hpa, haq⟩ := clique p q hp hq hpq
  have hne : p ≠ a := by
    intro h
    subst a
    exact hl p hpa
  have hca : color a = false := by
    cases h : color a with
    | false => rfl
    | true => exact False.elim ((clique p a hp h hne).2.1 hpa)
  have hcp : HasCross H color p := ⟨a, hpa, by simp [hp, hca]⟩
  have hxa : HasCross H color a := ⟨p, hs hpa, by simp [hca, hp]⟩
  have hxu : HasCross H color u := by
    by_cases h : a = u
    · simpa [h] using hxa
    · exact crossPropagates H color hs tf same hxa (univ a hca h)
  have hall : ∀ x, HasCross H color x := by
    intro x
    cases hc : color x with
    | false =>
      by_cases h : x = u
      · simpa [h] using hxu
      · have ⟨hn, ha, z, hxz, hzu⟩ := univ x hc h
        have hsquare : ExactSq H u x := ⟨Ne.symm hn, fun hux => ha (hs hux), z, hs hzu, hs hxz⟩
        exact crossPropagates H color hs tf same hxu hsquare
    | true =>
      by_cases h : x = p
      · simpa [h] using hcp
      · exact crossPropagates H color hs tf same hcp (clique p x hp hc (Ne.symm h))
  intro x y hxy
  exact allCrossOfOne H color hs tf same (hall x) hxy

variable {A C : Type}

abbrev Vertex (A C : Type) := Sum (Option A) C

def side : Vertex A C → Bool
  | .inl _ => false
  | .inr _ => true

def target (F : Graph A) : Graph (Vertex A C)
  | .inl none, .inl (some _) => True
  | .inl (some _), .inl none => True
  | .inl (some a), .inl (some b) => F a b
  | .inr c, .inr d => c ≠ d
  | _, _ => False

/-- Each c indexes a clique, and the cliques cover every edge and vertex. -/
def Cover (F : Graph A) (R : C → A → Prop) : Prop :=
  (∀ a, ∃ c, R c a) ∧
  (∀ a b, a ≠ b → (F a b ↔ ∃ c, R c a ∧ R c b))

def rootOfCover (R : C → A → Prop) : Graph (Vertex A C)
  | .inl none, .inr _ => True
  | .inr _, .inl none => True
  | .inl (some a), .inr c => R c a
  | .inr c, .inl (some a) => R c a
  | _, _ => False

theorem rootOfCover_sym (R : C → A → Prop) : Symmetric (rootOfCover R) := by
  intro x y h
  cases x <;> cases y <;> simp_all [rootOfCover]
  all_goals split at h <;> simp_all

theorem rootOfCover_loopless (R : C → A → Prop) : Loopless (rootOfCover R) := by
  intro x
  cases x <;> simp [rootOfCover]

theorem rootOfCover_cross (R : C → A → Prop) {x y : Vertex A C}
    (h : rootOfCover R x y) : side x ≠ side y := by
  cases x <;> cases y <;> simp_all [rootOfCover, side]
  all_goals rename_i a b; cases a <;> cases b <;> simp_all [rootOfCover, side]

theorem rootOfCover_triangleFree (R : C → A → Prop) : TriangleFree (rootOfCover R) := by
  intro x y z hxy hyz hxz
  have h1 := rootOfCover_cross R hxy
  have h2 := rootOfCover_cross R hyz
  have h3 := rootOfCover_cross R hxz
  cases hx : side x <;> cases hy : side y <;> cases hz : side z <;> simp_all

-- The exact-distance square of the constructed root is exactly the target.
theorem coverToRoot (F : Graph A) (fl : Loopless F) (R : C → A → Prop) (hR : Cover F R) :
    ∀ x y, ExactSq (rootOfCover R) x y ↔ target F x y := by
  intro x y
  cases x with
  | inl a =>
    cases y with
    | inl b =>
      cases a with
      | none =>
        cases b with
        | none => simp [ExactSq, target]
        | some b =>
          simp only [target, iff_true]
          obtain ⟨c, hc⟩ := hR.1 b
          exact ⟨by simp, by simp [rootOfCover], .inr c, trivial, hc⟩
      | some a =>
        cases b with
        | none =>
          simp only [target, iff_true]
          obtain ⟨c, hc⟩ := hR.1 a
          exact ⟨by simp, by simp [rootOfCover], .inr c, hc, trivial⟩
        | some b =>
          by_cases h : a = b
          · subst b; simp [ExactSq, target, fl a]
          · have hc := hR.2 a b h
            constructor
            · rintro ⟨_, _, z, ha, hb⟩
              cases z with
              | inl z => cases z <;> simp [rootOfCover] at ha
              | inr c => exact hc.mpr ⟨c, ha, hb⟩
            · intro hab
              obtain ⟨c, ha, hb⟩ := hc.mp hab
              exact ⟨by simpa using h, by simp [rootOfCover], .inr c, ha, hb⟩
    | inr c =>
      constructor
      · rintro ⟨_, _, z, ha, hb⟩
        have h1 := rootOfCover_cross R ha
        have h2 := rootOfCover_cross R hb
        cases hz : side z <;> simp_all [side]
      · intro h; cases a <;> simp [target] at h
  | inr c =>
    cases y with
    | inl a =>
      constructor
      · rintro ⟨_, _, z, ha, hb⟩
        have h1 := rootOfCover_cross R ha
        have h2 := rootOfCover_cross R hb
        cases hz : side z <;> simp_all [side]
      · intro h; cases a <;> simp [target] at h
    | inr d =>
      constructor
      · intro h
        exact fun e => h.1 (congrArg Sum.inr e)
      · intro h
        exact ⟨by simpa [target] using h, by simp [rootOfCover], .inl none, trivial, trivial⟩

-- Conversely, any triangle-free root yields the indexed cover, because its
-- edges are forced to join the two components of the target.
theorem rootToCover (F : Graph A) (H : Graph (Vertex A C)) (p q : C) (hpq : p ≠ q)
    (hs : Symmetric H) (hl : Loopless H) (tf : TriangleFree H)
    (hex : ∀ x y, ExactSq H x y ↔ target F x y) :
    Cover F (fun c a => H (.inr c) (.inl (some a))) := by
  have same : ∀ ⦃x y : Vertex A C⦄, ExactSq H x y → side x = side y := by
    intro x y h
    have ht := (hex x y).mp h
    cases x <;> cases y <;> simp_all [target, side]
  have cross := forcedBipartite H side (.inl none) (.inr p) (.inr q) hs hl tf same
    rfl rfl rfl (by simpa using hpq)
    (by
      intro x hx hn
      cases x with
      | inr c => simp [side] at hx
      | inl a =>
        cases a with
        | none => exact False.elim (hn rfl)
        | some a => exact (hex _ _).mpr trivial)
    (by
      intro x y hx hy hn
      cases x with
      | inl a => simp [side] at hx
      | inr c =>
        cases y with
        | inl a => simp [side] at hy
        | inr d => exact (hex _ _).mpr (by simpa [target] using hn))
  constructor
  · intro a
    obtain ⟨_, _, z, h1, h2⟩ := (hex (.inl none) (.inl (some a))).mpr trivial
    have hz := cross h1
    cases z with
    | inl b => simp [side] at hz
    | inr c => exact ⟨c, h2⟩
  · intro a b hab
    constructor
    · intro h
      obtain ⟨_, _, z, h1, h2⟩ := (hex (.inl (some a)) (.inl (some b))).mpr h
      have hz := cross h1
      cases z with
      | inl d => simp [side] at hz
      | inr c => exact ⟨c, hs h1, h2⟩
    · rintro ⟨c, ha, hb⟩
      exact (hex (.inl (some a)) (.inl (some b))).mp ⟨by simpa using hab, tf (hs ha) hb, .inr c, hs ha, hb⟩

/-- Machine-checked combinatorial equivalence, valid on arbitrary vertex types.
    Finiteness and polynomial reduction size are established in the manuscript. -/
theorem reduction_equiv (F : Graph A) (fl : Loopless F) (p q : C) (hpq : p ≠ q) :
    (∃ R : C → A → Prop, Cover F R) ↔
    (∃ H : Graph (Vertex A C), Symmetric H ∧ Loopless H ∧ TriangleFree H ∧
      ∀ x y, ExactSq H x y ↔ target F x y) := by
  constructor
  · rintro ⟨R, hR⟩
    exact ⟨rootOfCover R, rootOfCover_sym R, rootOfCover_loopless R, rootOfCover_triangleFree R, coverToRoot F fl R hR⟩
  · rintro ⟨H, hs, hl, tf, hx⟩
    exact ⟨_, rootToCover F H p q hpq hs hl tf hx⟩

/-- Edge clique cover alone suffices when F has no isolated vertices. -/
def EdgeCover (F : Graph A) (R : C → A → Prop) : Prop :=
  ∀ a b, a ≠ b → (F a b ↔ ∃ c, R c a ∧ R c b)

theorem edgeCoverToCover (F : Graph A) (fl : Loopless F)
    (noIso : ∀ a, ∃ b, F a b) (R : C → A → Prop) (hR : EdgeCover F R) : Cover F R := by
  refine ⟨?_, hR⟩
  intro a
  obtain ⟨b, hab⟩ := noIso a
  have hn : a ≠ b := by
    intro h
    subst b
    exact fl a hab
  obtain ⟨c, hca, _⟩ := (hR a b hn).mp hab
  exact ⟨c, hca⟩

theorem edge_cover_reduction_equiv (F : Graph A) (fl : Loopless F)
    (noIso : ∀ a, ∃ b, F a b) (p q : C) (hpq : p ≠ q) :
    (∃ R : C → A → Prop, EdgeCover F R) ↔
    (∃ H : Graph (Vertex A C), Symmetric H ∧ Loopless H ∧ TriangleFree H ∧
      ∀ x y, ExactSq H x y ↔ target F x y) := by
  rw [← reduction_equiv F fl p q hpq]
  constructor
  · rintro ⟨R, hR⟩
    exact ⟨R, edgeCoverToCover F fl noIso R hR⟩
  · rintro ⟨R, hR⟩
    exact ⟨R, hR.2⟩

#print axioms forcedBipartite
#print axioms reduction_equiv
#print axioms edge_cover_reduction_equiv

end ExactDistanceRoot
