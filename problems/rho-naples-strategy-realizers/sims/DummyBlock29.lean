import Std

namespace DummyBlock29

/-- A real site has copy = 0. Distinct nonzero copies are dummy requests at
    the same original preference coordinate. -/
structure Site where
  loc : Nat
  copy : Nat
  deriving DecidableEq, Repr

def real (p : Nat) : Site := ⟨p, 0⟩

def before (a b : Site) : Prop :=
  a.loc < b.loc ∨ (a.loc = b.loc ∧ a.copy < b.copy)

def vacantSite (V : Nat → Prop) (s : Site) : Prop := s.copy = 0 ∧ V s.loc

def nearest {α : Type} (lt : α → α → Prop) (V : α → Prop) (p d : α) : Prop :=
  V d ∧ ((lt d p ∧ ∀ z, V z → lt z p → ¬ lt d z) ∨
    (lt p d ∧ ∀ z, V z → lt p z → ¬ lt z d))

theorem real_before_real (x y : Nat) : before (real x) (real y) ↔ x < y := by
  simp [before, real]

theorem real_before_site (z : Nat) (e : Site) (h : z ≠ e.loc) :
    before (real z) e ↔ z < e.loc := by
  simp [before, real, h]

theorem site_before_real (e : Site) (z : Nat) (_h : z ≠ e.loc) :
    before e (real z) ↔ e.loc < z := by
  simp [before, real]

theorem vacant_is_real {V : Nat → Prop} {z : Site} (h : vacantSite V z) :
    z = real z.loc := by
  cases z with
  | mk loc copy =>
    have hc : copy = 0 := h.1
    subst copy
    rfl

/-- No vacancy at the common anchor: ordered tie-breaking among occupied dummy
    copies is irrelevant to every literal nearest-vacancy choice. -/
theorem nearest_equiv (V : Nat → Prop) (e : Site) (d : Nat)
    (h : ¬ V e.loc) :
    nearest before (vacantSite V) e (real d) ↔ nearest Nat.lt V e.loc d := by
  have hne (z : Nat) (hz : V z) : z ≠ e.loc := by
    intro he
    exact h (he ▸ hz)
  constructor
  · intro hn
    rcases hn with ⟨hd, hs⟩
    have hv : V d := hd.2
    refine ⟨hv, ?_⟩
    rcases hs with ⟨hl, hm⟩ | ⟨hr, hm⟩
    · left
      refine ⟨(real_before_site d e (hne d hv)).1 hl, ?_⟩
      intro z hz hzp hdz
      exact hm (real z) ⟨rfl, hz⟩ ((real_before_site z e (hne z hz)).2 hzp)
        ((real_before_real d z).2 hdz)
    · right
      refine ⟨(site_before_real e d (hne d hv)).1 hr, ?_⟩
      intro z hz hpz hzd
      exact hm (real z) ⟨rfl, hz⟩ ((site_before_real e z (hne z hz)).2 hpz)
        ((real_before_real z d).2 hzd)
  · intro hn
    rcases hn with ⟨hd, hs⟩
    refine ⟨⟨rfl, hd⟩, ?_⟩
    rcases hs with ⟨hl, hm⟩ | ⟨hr, hm⟩
    · left
      refine ⟨(real_before_site d e (hne d hd)).2 hl, ?_⟩
      intro z hz hzp hdz
      have hzv : V z.loc := hz.2
      have hzr := vacant_is_real hz
      rw [hzr] at hzp hdz
      exact hm z.loc hzv ((real_before_site z.loc e (hne z.loc hzv)).1 hzp)
        ((real_before_real d z.loc).1 hdz)
    · right
      refine ⟨(site_before_real e d (hne d hd)).2 hr, ?_⟩
      intro z hz hpz hzd
      have hzv : V z.loc := hz.2
      have hzr := vacant_is_real hz
      rw [hzr] at hpz hzd
      exact hm z.loc hzv ((site_before_real e z.loc (hne z.loc hzv)).1 hpz)
        ((real_before_real z.loc d).1 hzd)

/-- The nonlucky phase after moving all lucky arrivals to the front. -/
def originalStep (V : Nat → Prop) (e : Site) (d : Nat) : Prop :=
  ¬ V e.loc ∧ nearest Nat.lt V e.loc d

/-- The constant-token first-request block: all dummies are initially occupied,
    and remain so until their unique request. Real vacancies are the only
    possible destinations. The distinct-request condition is imposed below. -/
def expandedStep (V : Nat → Prop) (e : Site) (d : Nat) : Prop :=
  ¬ vacantSite V e ∧ nearest before (vacantSite V) e (real d)

def fill (V : Nat → Prop) (d : Nat) : Nat → Prop := fun z => V z ∧ z ≠ d

def valid (step : (Nat → Prop) → Site → Nat → Prop) (V : Nat → Prop) :
    List Site → List Nat → Prop
  | [], [] => True
  | e :: es, d :: ds => step V e d ∧ valid step (fill V d) es ds
  | _, _ => False

/-- Every dummy's original preference has already been requested, or is one of
    the initially occupied lucky sites. -/
def anchored (K : List Nat) : List Site → Prop
  | [] => True
  | e :: es => (e.copy = 0 ∨ e.loc ∈ K) ∧ anchored (e.loc :: K) es

def disjointKnown (K : List Nat) (V : Nat → Prop) : Prop :=
  ∀ p ∈ K, ¬ V p

theorem known_after_step (K : List Nat) (V : Nat → Prop) (e : Site) (d : Nat)
    (hK : disjointKnown K V) (he : ¬ V e.loc) :
    disjointKnown (e.loc :: K) (fill V d) := by
  intro p hp hv
  rcases List.mem_cons.mp hp with heq | hp
  · exact he (heq ▸ hv.1)
  · exact hK p hp hv.1

theorem expanded_anchor_occupied {K : List Nat} {V : Nat → Prop} {e : Site} {d : Nat}
    (hK : disjointKnown K V) (ha : e.copy = 0 ∨ e.loc ∈ K)
    (hs : expandedStep V e d) : ¬ V e.loc := by
  rcases ha with hc | hm
  · intro hv
    exact hs.1 ⟨hc, hv⟩
  · exact hK e.loc hm

theorem step_equiv (V : Nat → Prop) (e : Site) (d : Nat) (h : ¬ V e.loc) :
    originalStep V e d ↔ expandedStep V e d := by
  constructor
  · intro hs
    exact ⟨fun hv => h hv.2, (nearest_equiv V e d h).2 hs.2⟩
  · intro hs
    exact ⟨h, (nearest_equiv V e d h).1 hs.2⟩

/-- Full literal destination-sequence equivalence, not merely a bound on the
    number of one-step choices. This holds for every finite list of events and
    every list of destinations, including invalid lengths. -/
theorem trace_equiv (es : List Site) (ds : List Nat) (K : List Nat) (V : Nat → Prop)
    (hK : disjointKnown K V) (ha : anchored K es) :
    valid originalStep V es ds ↔ valid expandedStep V es ds := by
  induction es generalizing ds K V with
  | nil => cases ds <;> simp [valid]
  | cons e es ih =>
    cases ds with
    | nil => simp [valid]
    | cons d ds =>
      rcases ha with ⟨he, ht⟩
      change (originalStep V e d ∧ valid originalStep (fill V d) es ds) ↔
        (expandedStep V e d ∧ valid expandedStep (fill V d) es ds)
      constructor
      · rintro ⟨hs, hr⟩
        have h := hs.1
        exact ⟨(step_equiv V e d h).1 hs,
          (ih ds (e.loc :: K) (fill V d) (known_after_step K V e d hK h) ht).1 hr⟩
      · rintro ⟨hs, hr⟩
        have h := expanded_anchor_occupied hK he hs
        exact ⟨(step_equiv V e d h).2 hs,
          (ih ds (e.loc :: K) (fill V d) (known_after_step K V e d hK h) ht).2 hr⟩

/-- Exact finite counting equality on any enumeration of candidate destination
    lists. In particular use all length-m lists over the real street. -/
noncomputable def validLists (step : (Nat → Prop) → Site → Nat → Prop)
    (V : Nat → Prop) (es : List Site) (candidates : List (List Nat)) : List (List Nat) := by
  classical
  exact candidates.filter (fun ds => decide (valid step V es ds))

theorem count_equiv (es : List Site) (K : List Nat) (V : Nat → Prop)
    (hK : disjointKnown K V) (ha : anchored K es) (candidates : List (List Nat)) :
    (validLists originalStep V es candidates).length =
      (validLists expandedStep V es candidates).length := by
  classical
  have hF : (fun ds : List Nat => decide (valid originalStep V es ds)) =
      (fun ds : List Nat => decide (valid expandedStep V es ds)) := by
    funext ds
    have h := trace_equiv es ds K V hK ha
    by_cases hv : valid originalStep V es ds
    · simp [hv, h.mp hv]
    · have hnot : ¬ valid expandedStep V es ds := fun hx => hv (h.mpr hx)
      simp [hv, hnot]
  unfold validLists
  rw [hF]

/-- Occupying forbidden lucky sites earlier cannot invalidate a chosen
    nearest vacancy which survives that restriction. -/
theorem nearest_restrict {α : Type} (lt : α → α → Prop)
    (V W : α → Prop) (p d : α)
    (hsub : ∀ z, W z → V z) (hd : W d) (hn : nearest lt V p d) :
    nearest lt W p d := by
  refine ⟨hd, ?_⟩
  rcases hn.2 with ⟨hl, hm⟩ | ⟨hr, hm⟩
  · exact Or.inl ⟨hl, fun z hz => hm z (hsub z hz)⟩
  · exact Or.inr ⟨hr, fun z hz => hm z (hsub z hz)⟩

/-- The state invariant for the literal expanded block: a deleted request is
    occupied, so no remaining vacancy is removed except the destination. -/
theorem vacancy_after_delete (U : Site → Prop) (V : Nat → Prop) (e : Site) (d : Nat)
    (hU : ∀ z, vacantSite V z → U z) (hs : expandedStep V e d) :
    ∀ z, vacantSite (fill V d) z → U z ∧ z ≠ e := by
  intro z hz
  have hv : vacantSite V z := ⟨hz.1, hz.2.1⟩
  refine ⟨hU z hv, ?_⟩
  intro he
  exact hs.1 (he ▸ hv)

/-- Each deletion and fill reduces both street order and vacancy count by one;
    their difference, the number of unprocessed occupied tokens, is fixed. -/
theorem token_count_preserved (u v r : Nat) (hv : 0 < v) (he : u = v + r) :
    u - 1 = (v - 1) + r := by omega

/-- Every event has a distinct site in a fixed complete street. Thus no event
    can be a previously deleted site. The trace recurrence above does not
    need a second check of site presence. -/
theorem event_present (pre post : List Site) (e : Site) (street : List Site)
    (hn : (pre ++ e :: post).Nodup) (hs : ∀ x ∈ pre ++ e :: post, x ∈ street) :
    e ∈ street ∧ e ∉ pre := by
  constructor
  · apply hs
    simp
  · have h := List.nodup_append.mp hn
    exact fun hm => h.2.2 e hm e (by simp) rfl

/-- Reversing a first request at p: post-state tokens T; the removed token d
    is the nearest vacancy after removing it from T, exactly when there is no
    non-token site between d and the insertion point p. -/
def between (p z d : Nat) : Prop := (p < z ∧ z < d) ∨ (d < z ∧ z < p)

def reverseVacancy (U T : Nat → Prop) (d : Nat) : Nat → Prop :=
  fun z => U z ∧ (¬ T z ∨ z = d)

theorem reverse_nearest (U T : Nat → Prop) (p d : Nat)
    (hp : ¬ U p) (hd : U d) (_ht : T d) :
    nearest Nat.lt (reverseVacancy U T d) p d ↔
      ∀ z, U z → between p z d → T z := by
  classical
  change (reverseVacancy U T d d ∧
      ((d < p ∧ ∀ z, reverseVacancy U T d z → z < p → ¬ d < z) ∨
       (p < d ∧ ∀ z, reverseVacancy U T d z → p < z → ¬ z < d))) ↔ _
  have hne : p ≠ d := by intro h; exact hp (h ▸ hd)
  constructor
  · intro h z hz hb
    by_cases hn : T z
    · exact hn
    · exfalso
      have hv : reverseVacancy U T d z := ⟨hz, Or.inl hn⟩
      rcases h.2 with ⟨hl, hm⟩ | ⟨hr, hm⟩ <;>
        rcases hb with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · omega
      · exact hm z hv h2 h1
      · exact hm z hv h1 h2
      · omega
  · intro h
    refine ⟨⟨hd, Or.inr rfl⟩, ?_⟩
    by_cases hdp : d < p
    · left
      refine ⟨hdp, ?_⟩
      intro z hz hzp hdz
      have htz : T z := h z hz.1 (Or.inr ⟨hdz,hzp⟩)
      rcases hz.2 with hn | he
      · exact hn htz
      · omega
    · right
      refine ⟨by omega, ?_⟩
      intro z hz hpz hzd
      have htz : T z := h z hz.1 (Or.inl ⟨hpz,hzd⟩)
      rcases hz.2 with hn | he
      · exact hn htz
      · omega

/-- If every dummy in one consecutive run can be anchored to either of its
    two adjacent real sites, the earlier of those sites anchors all dummies.
    Here times are forward deletion indices, so smaller is earlier. -/
theorem common_cluster_anchor (D : Nat → Prop) (l r : Nat)
    (h : ∀ t, D t → l < t ∨ r < t) :
    (∀ t, D t → l < t) ∨ (∀ t, D t → r < t) := by
  by_cases hl : l ≤ r
  · left
    intro t ht
    have hh := h t ht
    omega
  · right
    intro t ht
    have hh := h t ht
    omega

#print axioms nearest_equiv
#print axioms known_after_step
#print axioms expanded_anchor_occupied
#print axioms step_equiv
#print axioms trace_equiv
#print axioms count_equiv
#print axioms nearest_restrict
#print axioms vacancy_after_delete
#print axioms token_count_preserved
#print axioms event_present
#print axioms reverse_nearest
#print axioms common_cluster_anchor

end DummyBlock29
