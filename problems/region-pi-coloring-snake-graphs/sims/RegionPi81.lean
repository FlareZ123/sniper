import Std

namespace RegionPi81

universe u v
variable {V : Type u} [DecidableEq V]

def SetsEq (A B : V → Prop) : Prop := ∀ x, A x ↔ B x

def Image {C : Type v} (c : V → C) (A : V → Prop) (a : C) : Prop :=
  ∃ x, A x ∧ c x = a

def Merge (u v : V) (x : V) : V := if x = v then u else x

def OutsideEq (u v : V) (A B : V → Prop) : Prop :=
  ∀ x, x ≠ u → x ≠ v → (A x ↔ B x)

def Meets (u v : V) (A : V → Prop) : Prop := A u ∨ A v

def Swap (u v : V) (A B : V → Prop) : Prop :=
  (A u ∧ ¬ A v ∧ ¬ B u ∧ B v) ∨ (B u ∧ ¬ B v ∧ ¬ A u ∧ A v)

def Contain (u v : V) (A B : V → Prop) : Prop :=
  (A u ∧ A v ∧ B u ∧ ¬ B v) ∨ (A u ∧ A v ∧ ¬ B u ∧ B v) ∨
  (B u ∧ B v ∧ A u ∧ ¬ A v) ∨ (B u ∧ B v ∧ ¬ A u ∧ A v)

theorem merge_preimage_u {u v : V} (_huv : u ≠ v) (x : V) :
    Merge u v x = u ↔ x = u ∨ x = v := by
  by_cases hx : x = v
  · simp [Merge, hx]
  · simp [Merge, hx]

theorem merge_preimage_outside {u v x y : V} (hyu : y ≠ u) (hyv : y ≠ v) :
    Merge u v x = y ↔ x = y := by
  by_cases hx : x = v
  · simp [Merge, hx, Ne.symm hyu, Ne.symm hyv]
  · simp [Merge, hx]

theorem merge_ne_v {u v : V} (huv : u ≠ v) (x : V) : Merge u v x ≠ v := by
  by_cases hx : x = v <;> simp [Merge, hx, huv]

theorem image_merge_u {u v : V} (huv : u ≠ v) (A : V → Prop) :
    Image (Merge u v) A u ↔ Meets u v A := by
  constructor
  · rintro ⟨x, hx, he⟩
    rcases (merge_preimage_u huv x).mp he with he | he
    · exact Or.inl (he ▸ hx)
    · exact Or.inr (he ▸ hx)
  · rintro (hu | hv)
    · exact ⟨u, hu, by simp [Merge, huv]⟩
    · exact ⟨v, hv, by simp [Merge]⟩

theorem image_merge_outside {u v y : V} (hyu : y ≠ u) (hyv : y ≠ v) (A : V → Prop) :
    Image (Merge u v) A y ↔ A y := by
  constructor
  · rintro ⟨x, hx, he⟩
    exact ((merge_preimage_outside hyu hyv).mp he) ▸ hx
  · intro h
    exact ⟨y, h, by simp [Merge, hyv]⟩

theorem merge_image_iff {u v : V} (huv : u ≠ v) (A B : V → Prop) :
    SetsEq (Image (Merge u v) A) (Image (Merge u v) B) ↔
      OutsideEq u v A B ∧ (Meets u v A ↔ Meets u v B) := by
  constructor
  · intro h
    exact ⟨fun x hxu hxv => (image_merge_outside hxu hxv A).symm.trans
      ((h x).trans (image_merge_outside hxu hxv B)),
      (image_merge_u huv A).symm.trans ((h u).trans (image_merge_u huv B))⟩
  · rintro ⟨ho, hm⟩ y
    by_cases hyu : y = u
    · subst y
      exact (image_merge_u huv A).trans (hm.trans (image_merge_u huv B).symm)
    · by_cases hyv : y = v
      · subst y
        constructor <;> rintro ⟨x, _, he⟩ <;> exact False.elim (merge_ne_v huv x he)
      · exact (image_merge_outside hyu hyv A).trans
          ((ho y hyu hyv).trans (image_merge_outside hyu hyv B).symm)

theorem outside_eq_sets {u v : V} {A B : V → Prop} (ho : OutsideEq u v A B)
    (hu : A u ↔ B u) (hv : A v ↔ B v) : SetsEq A B := by
  intro x
  by_cases hxu : x = u
  · simpa [hxu] using hu
  · by_cases hxv : x = v
    · simpa [hxv] using hv
    · exact ho x hxu hxv

theorem literal_collision_iff {u v : V} (huv : u ≠ v) (A B : V → Prop)
    (hne : ¬ SetsEq A B) :
    SetsEq (Image (Merge u v) A) (Image (Merge u v) B) ↔
      OutsideEq u v A B ∧ (Swap u v A B ∨ Contain u v A B) := by
  classical
  rw [merge_image_iff huv]
  constructor
  · rintro ⟨ho, hm⟩
    refine ⟨ho, ?_⟩
    unfold Meets at hm
    unfold Swap Contain
    by_cases au : A u <;> by_cases av : A v <;> by_cases bu : B u <;> by_cases bv : B v <;>
      simp_all only [or_true, or_false, and_true, and_false,
        not_true_eq_false, not_false_eq_true, iff_true, iff_false] <;>
      first | exact False.elim (hne (outside_eq_sets ho (by simp [au,bu]) (by simp [av,bv]))) | contradiction
  · rintro ⟨ho, hs⟩
    refine ⟨ho, ?_⟩
    unfold Meets Swap Contain at *
    by_cases au : A u <;> by_cases av : A v <;> by_cases bu : B u <;> by_cases bv : B v <;> simp_all

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

def Closed (G : Graph V) (x : V) (w : V) : Prop := w = x ∨ G.adj x w

def Good {C : Type v} (G : Graph V) (c : V → C) : Prop :=
  (∀ x y, G.adj x y → c x ≠ c y) ∧
  (∀ x y, ¬ SetsEq (Closed G x) (Closed G y) →
    ¬ SetsEq (Image c (Closed G x)) (Image c (Closed G y)))

def Blocked (G : Graph V) (u v : V) : Prop :=
  G.adj u v ∨ ∃ x y,
    ¬ SetsEq (Closed G x) (Closed G y) ∧
    OutsideEq u v (Closed G x) (Closed G y) ∧
      (Swap u v (Closed G x) (Closed G y) ∨ Contain u v (Closed G x) (Closed G y))

theorem merge_eq_iff {u v : V} (huv : u ≠ v) {a b : V} :
    Merge u v a = Merge u v b ↔ a = b ∨ (a = u ∧ b = v) ∨ (a = v ∧ b = u) := by
  by_cases ha : a = v <;> by_cases hb : b = v <;> simp_all [Merge, eq_comm]

theorem proper_merge_iff {G : Graph V} {u v : V} (huv : u ≠ v) :
    (∀ x y, G.adj x y → Merge u v x ≠ Merge u v y) ↔ ¬ G.adj u v := by
  constructor
  · intro h ha
    exact h u v ha (by simp [Merge, huv])
  · intro h x y ha he
    rcases (merge_eq_iff huv).mp he with rfl | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact G.loopless x ha
    · exact h ha
    · exact h (G.symm ha)

theorem good_merge_iff {G : Graph V} {u v : V} (huv : u ≠ v) :
    Good G (Merge u v) ↔ ¬ Blocked G u v := by
  classical
  constructor
  · rintro ⟨hp, hd⟩ (ha | ⟨x,y,hne,ho,hs⟩)
    · exact (proper_merge_iff huv).mp hp ha
    · exact hd x y hne ((literal_collision_iff huv _ _ hne).mpr ⟨ho,hs⟩)
  · intro hn
    refine ⟨(proper_merge_iff huv).mpr (fun ha => hn (Or.inl ha)), ?_⟩
    intro x y hne he
    exact hn (Or.inr ⟨x,y,hne,(literal_collision_iff huv _ _ hne).mp he⟩)

theorem merge_factors {C : Type v} {u v : V} {c : V → C} (h : c u = c v) (x : V) :
    c (Merge u v x) = c x := by
  by_cases hx : x = v <;> simp [Merge, hx, h]

theorem image_collision_survives {C : Type v} {u v : V} {c : V → C}
    (h : c u = c v) {A B : V → Prop}
    (he : SetsEq (Image (Merge u v) A) (Image (Merge u v) B)) :
    ∀ z, Image c A z ↔ Image c B z := by
  intro z
  constructor
  · rintro ⟨a,ha,hza⟩
    obtain ⟨b,hb,hba⟩ := (he (Merge u v a)).mp ⟨a,ha,rfl⟩
    exact ⟨b,hb,calc c b = c (Merge u v b) := (merge_factors h b).symm
      _ = c (Merge u v a) := congrArg c hba
      _ = c a := merge_factors h a
      _ = z := hza⟩
  · rintro ⟨b,hb,hzb⟩
    obtain ⟨a,ha,hab⟩ := (he (Merge u v b)).mpr ⟨b,hb,rfl⟩
    exact ⟨a,ha,calc c a = c (Merge u v a) := (merge_factors h a).symm
      _ = c (Merge u v b) := congrArg c hab
      _ = c b := merge_factors h b
      _ = z := hzb⟩

theorem blocked_forces_distinct {C : Type v} {G : Graph V} {u v : V}
    (huv : u ≠ v) {c : V → C} (hg : Good G c) (hb : Blocked G u v) : c u ≠ c v := by
  intro hc
  rcases hb with ha | ⟨x,y,hne,ho,hs⟩
  · exact hg.1 u v ha hc
  · exact hg.2 x y hne (image_collision_survives hc ((literal_collision_iff huv _ _ hne).mpr ⟨ho,hs⟩))

-- All good colorings injective iff the explicitly uncolored obstruction graph is complete.
-- On a finite vertex set the good merge has exactly n-1 nonempty color classes.
theorem maximal_iff_complete (G : Graph V) :
    (∀ c : V → V, Good G c → ∀ u v, c u = c v → u = v) ↔
    (∀ u v, u ≠ v → Blocked G u v) := by
  classical
  constructor
  · intro h u v huv
    by_cases hb : Blocked G u v
    · exact hb
    · have hg := (good_merge_iff huv).mpr hb
      exact False.elim (huv (h (Merge u v) hg u v (by simp [Merge, huv])))
  · intro h c hg u v hc
    by_cases huv : u = v
    · exact huv
    · exact False.elim (blocked_forces_distinct huv hg (h u v huv) hc)

#print axioms merge_preimage_u
#print axioms merge_image_iff
#print axioms literal_collision_iff
#print axioms proper_merge_iff
#print axioms good_merge_iff
#print axioms image_collision_survives
#print axioms blocked_forces_distinct
#print axioms maximal_iff_complete
end RegionPi81
