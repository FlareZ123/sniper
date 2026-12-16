import Std

namespace RegionPi75

variable {V C D : Type} [DecidableEq V]

def Img (c : V → C) (A : V → Prop) (z : C) : Prop :=
  ∃ x, A x ∧ c x = z

def Good (adj : V → V → Prop) (N : V → V → Prop) (c : V → C) : Prop :=
  (∀ x y, adj x y → c x ≠ c y) ∧
  (∀ x y, N x ≠ N y → Img c (N x) ≠ Img c (N y))

def Merge (u v x : V) : V := if x = v then u else x

def SameOutside (u v : V) (A B : V → Prop) : Prop :=
  ∀ x, x ≠ u → x ≠ v → (A x ↔ B x)

def Meets (u v : V) (A : V → Prop) : Prop := A u ∨ A v

def Witness (u v : V) (A B : V → Prop) : Prop :=
  A ≠ B ∧ SameOutside u v A B ∧ Meets u v A ∧ Meets u v B

-- Exactly the fibers of one identification; no finite-cardinality hypothesis.
theorem merge_at_u {u v : V} (huv : u ≠ v) (A : V → Prop) :
    Img (Merge u v) A u ↔ Meets u v A := by
  constructor
  · rintro ⟨x, hx, he⟩
    by_cases h : x = v
    · exact Or.inr (h ▸ hx)
    · simp [Merge, h] at he
      exact Or.inl (he ▸ hx)
  · intro h
    rcases h with hu | hv
    · exact ⟨u, hu, by simp [Merge, huv]⟩
    · exact ⟨v, hv, by simp [Merge]⟩

theorem merge_at_v {u v : V} (huv : u ≠ v) (A : V → Prop) :
    ¬ Img (Merge u v) A v := by
  rintro ⟨x, _, he⟩
  by_cases h : x = v
  · exact huv (by simpa [Merge, h] using he)
  · simp [Merge, h] at he

theorem merge_at_other {u v z : V} (hzu : z ≠ u) (hzv : z ≠ v)
    (A : V → Prop) : Img (Merge u v) A z ↔ A z := by
  constructor
  · rintro ⟨x, hx, he⟩
    by_cases h : x = v
    · simp [Merge, h] at he
      exact False.elim (hzu he.symm)
    · simp [Merge, h] at he
      exact he ▸ hx
  · intro hz
    exact ⟨z, hz, by simp [Merge, hzv]⟩

theorem merge_images_iff {u v : V} (huv : u ≠ v) (A B : V → Prop) :
    Img (Merge u v) A = Img (Merge u v) B ↔
    SameOutside u v A B ∧ (Meets u v A ↔ Meets u v B) := by
  constructor
  · intro h
    constructor
    · intro z hzu hzv
      rw [← merge_at_other hzu hzv A, ← merge_at_other hzu hzv B, h]
    · rw [← merge_at_u huv A, ← merge_at_u huv B, h]
  · rintro ⟨hout, hm⟩
    funext z
    apply propext
    by_cases hzu : z = u
    · subst z
      simpa only [merge_at_u huv] using hm
    · by_cases hzv : z = v
      · subst z
        exact ⟨fun h => False.elim (merge_at_v huv A h),
          fun h => False.elim (merge_at_v huv B h)⟩
      · simpa only [merge_at_other hzu hzv] using hout z hzu hzv

theorem collision_iff {u v : V} (huv : u ≠ v) {A B : V → Prop}
    (hd : A ≠ B) :
    Img (Merge u v) A = Img (Merge u v) B ↔ Witness u v A B := by
  rw [merge_images_iff huv]
  constructor
  · rintro ⟨hout, hm⟩
    classical
    by_cases ha : Meets u v A
    · exact ⟨hd, hout, ha, hm.mp ha⟩
    · have hb : ¬ Meets u v B := fun h => ha (hm.mpr h)
      exfalso
      apply hd
      funext z
      apply propext
      by_cases hzu : z = u
      · subst z
        exact ⟨fun h => False.elim (ha (Or.inl h)),
          fun h => False.elim (hb (Or.inl h))⟩
      · by_cases hzv : z = v
        · subst z
          exact ⟨fun h => False.elim (ha (Or.inr h)),
            fun h => False.elim (hb (Or.inr h))⟩
        · exact hout z hzu hzv
  · rintro ⟨_, hout, ha, hb⟩
    exact ⟨hout, ⟨fun _ => hb, fun _ => ha⟩⟩

-- If a map identifies u and v, it factors through their one-pair merge.
theorem factor_merge {u v : V} (c : V → C) (he : c u = c v) :
    ∀ x, c (Merge u v x) = c x := by
  intro x
  by_cases h : x = v
  · subst x
    simpa [Merge] using he
  · simp [Merge, h]

omit [DecidableEq V] in
theorem factor_image (f : V → D) (c : V → C) (g : D → C)
    (hfactor : ∀ x, g (f x) = c x) (A B : V → Prop)
    (he : Img f A = Img f B) : Img c A = Img c B := by
  funext z
  apply propext
  constructor
  · rintro ⟨x, hx, hcx⟩
    have hx' : Img f A (f x) := ⟨x, hx, rfl⟩
    rw [he] at hx'
    obtain ⟨y, hy, hfy⟩ := hx'
    exact ⟨y, hy, by rw [← hfactor y, hfy, hfactor x, hcx]⟩
  · rintro ⟨x, hx, hcx⟩
    have hx' : Img f B (f x) := ⟨x, hx, rfl⟩
    rw [← he] at hx'
    obtain ⟨y, hy, hfy⟩ := hx'
    exact ⟨y, hy, by rw [← hfactor y, hfy, hfactor x, hcx]⟩

-- Actual characterization: all good colorings injective iff every nonedge blocked.
theorem blocked_forces_different {u v : V} (huv : u ≠ v)
    (adj : V → V → Prop) (N : V → V → Prop) (c : V → C)
    (hc : Good adj N c)
    (hblock : ∃ x y, Witness u v (N x) (N y)) : c u ≠ c v := by
  intro he
  obtain ⟨x, y, hw⟩ := hblock
  have hm := (collision_iff huv hw.1).mpr hw
  exact hc.2 x y hw.1 (factor_image (Merge u v) c c (factor_merge c he) _ _ hm)

theorem merge_good {u v : V} (huv : u ≠ v)
    (adj : V → V → Prop) (N : V → V → Prop)
    (hirr : ∀ x, ¬ adj x x) (hnuv : ¬ adj u v) (hnvu : ¬ adj v u)
    (hblock : ¬ ∃ x y, Witness u v (N x) (N y)) : Good adj N (Merge u v) := by
  constructor
  · intro x y heq hmerge
    by_cases hx : x = v <;> by_cases hy : y = v
    · subst x; subst y; exact hirr v heq
    · subst x
      simp [Merge, hy] at hmerge
      subst y
      exact hnvu heq
    · subst y
      simp [Merge, hx] at hmerge
      subst x
      exact hnuv heq
    · simp [Merge, hx, hy] at hmerge
      subst y
      exact hirr x heq
  · intro x y hdiff he
    exact hblock ⟨x, y, (collision_iff huv hdiff).mp he⟩

theorem maximal_iff (adj : V → V → Prop) (N : V → V → Prop)
    (hirr : ∀ x, ¬ adj x x) (hsymm : ∀ x y, adj x y → adj y x) :
    (∀ c : V → V, Good adj N c → ∀ u v, c u = c v → u = v) ↔
    (∀ u v, u ≠ v → ¬ adj u v → ∃ x y, Witness u v (N x) (N y)) := by
  classical
  constructor
  · intro hall u v huv hn
    by_cases hb : ∃ x y, Witness u v (N x) (N y)
    · exact hb
    · have hg := merge_good huv adj N hirr hn (fun h => hn (hsymm v u h)) hb
      have he : Merge u v u = Merge u v v := by simp [Merge, huv]
      exact False.elim (huv (hall _ hg u v he))
  · intro h c hc u v he
    by_cases huv : u = v
    · exact huv
    · by_cases ha : adj u v
      · exact False.elim (hc.1 u v ha he)
      · exact False.elim (blocked_forces_different huv adj N c hc (h u v huv ha) he)

#print axioms merge_at_u
#print axioms merge_at_v
#print axioms merge_at_other
#print axioms merge_images_iff
#print axioms collision_iff
#print axioms factor_merge
#print axioms factor_image
#print axioms blocked_forces_different
#print axioms merge_good
#print axioms maximal_iff
end RegionPi75
