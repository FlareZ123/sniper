import Std

namespace TwoClique86

variable {L R : Type}

/-- The actual simple graph with two complete sides and an arbitrary cross-edge relation. -/
def adj (C : L → R → Prop) : Sum L R → Sum L R → Prop
  | .inl x, .inl y => x ≠ y
  | .inr x, .inr y => x ≠ y
  | .inl x, .inr y => C x y
  | .inr y, .inl x => C x y

/-- Walks have their literal number of edges. No assumed metric. -/
inductive Walk (C : L → R → Prop) : Nat → Sum L R → Sum L R → Prop
  | nil (x) : Walk C 0 x x
  | cons {n x y z} : adj C x y → Walk C n y z → Walk C (n+1) x z

def Within (C : L → R → Prop) (n : Nat) (x y : Sum L R) : Prop :=
  ∃ k, k ≤ n ∧ Walk C k x y

def Ecc (C : L → R → Prop) (x : Sum L R) (n : Nat) : Prop :=
  (∀ y, Within C n x y) ∧ (∀ k < n, ∃ y, ¬ Within C k x y)

theorem walk0 {C : L → R → Prop} {x y : Sum L R} (h : Walk C 0 x y) : x = y := by
  cases h
  rfl

theorem walk1 {C : L → R → Prop} {x y : Sum L R} (h : Walk C 1 x y) : adj C x y := by
  cases h with
  | cons hxy hw =>
    have he := walk0 hw
    simpa [he] using hxy

theorem mk1 {C : L → R → Prop} {x y : Sum L R} (h : adj C x y) : Walk C 1 x y :=
  .cons h (.nil y)

theorem within_mono {C : L → R → Prop} {a b : Nat} {x y : Sum L R}
    (hab : a ≤ b) (h : Within C a x y) : Within C b x y := by
  obtain ⟨k,hk,hw⟩ := h
  exact ⟨k, Nat.le_trans hk hab, hw⟩

theorem cross_within_one (C : L → R → Prop) (x : L) (y : R) :
    Within C 1 (.inl x) (.inr y) ↔ C x y := by
  constructor
  · rintro ⟨k,hk,hw⟩
    have h : k = 0 ∨ k = 1 := by omega
    rcases h with rfl | rfl
    · have h0 := walk0 hw
      cases h0
    · exact walk1 hw
  · intro h
    exact ⟨1,by omega,mk1 h⟩

/-- Exact two-edge reachability between the two sides. -/
theorem cross_within_two (C : L → R → Prop) (x : L) (y : R) :
    Within C 2 (.inl x) (.inr y) ↔ (∃ v, C x v) ∨ (∃ u, C u y) := by
  classical
  constructor
  · rintro ⟨k,hk,hw⟩
    have h : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases h with rfl | rfl | rfl
    · cases (walk0 hw)
    · exact Or.inl ⟨y,walk1 hw⟩
    · cases hw with
      | cons h1 hrest =>
        have h2 := walk1 hrest
        rename_i z
        cases z with
        | inl u => exact Or.inr ⟨u,h2⟩
        | inr v => exact Or.inl ⟨v,h1⟩
  · intro h
    by_cases hxy : C x y
    · exact ⟨1,by omega,mk1 hxy⟩
    · rcases h with ⟨v,hv⟩ | ⟨u,hu⟩
      · have hvy : v ≠ y := by intro e; exact hxy (e ▸ hv)
        exact ⟨2,by omega,.cons (y := Sum.inr v) hv (mk1 hvy)⟩
      · have hxu : x ≠ u := by intro e; exact hxy (e.symm ▸ hu)
        exact ⟨2,by omega,.cons (y := Sum.inl u) hxu (mk1 hu)⟩

/-- A nonempty cross relation gives diameter at most three. -/
theorem all_within_three (C : L → R → Prop) (hex : ∃ u v, C u v)
    (x : L) (y : Sum L R) : Within C 3 (.inl x) y := by
  classical
  cases y with
  | inl y =>
    by_cases he : x = y
    · subst y; exact ⟨0,by omega,.nil _⟩
    · exact ⟨1,by omega,mk1 he⟩
  | inr y =>
    by_cases hx : ∃ v, C x v
    · exact within_mono (by omega : 2 ≤ 3) ((cross_within_two C x y).mpr (.inl hx))
    by_cases hy : ∃ u, C u y
    · exact within_mono (by omega : 2 ≤ 3) ((cross_within_two C x y).mpr (.inr hy))
    obtain ⟨u,v,huv⟩ := hex
    have hxu : x ≠ u := by intro e; subst u; exact hx ⟨v,huv⟩
    have hvy : v ≠ y := by intro e; subst v; exact hy ⟨u,huv⟩
    exact ⟨3,by omega,.cons (y := Sum.inl u) hxu (.cons (y := Sum.inr v) huv (mk1 hvy))⟩

/-- Exact eccentricity-three characterization, quantified over all cross graphs. -/
theorem ecc_three_iff (C : L → R → Prop) (hex : ∃ u v, C u v) (x : L) :
    Ecc C (.inl x) 3 ↔ (∀ v, ¬ C x v) ∧ (∃ y, ∀ u, ¬ C u y) := by
  classical
  constructor
  · intro h
    obtain ⟨y,hy⟩ := h.2 2 (by omega)
    cases y with
    | inl y =>
      exfalso
      apply hy
      by_cases he : x = y
      · subst y; exact ⟨0,by omega,.nil _⟩
      · exact ⟨1,by omega,mk1 he⟩
    | inr y =>
      have hn : ¬ ((∃ v, C x v) ∨ (∃ u, C u y)) := fun h' => hy ((cross_within_two C x y).mpr h')
      exact ⟨fun v hv => hn (.inl ⟨v,hv⟩),y,fun u hu => hn (.inr ⟨u,hu⟩)⟩
  · rintro ⟨hx,y,hy⟩
    refine ⟨all_within_three C hex x, ?_⟩
    intro k hk
    refine ⟨.inr y, ?_⟩
    intro h
    have h2 := within_mono (by omega : k ≤ 2) h
    rcases (cross_within_two C x y).mp h2 with ⟨v,hv⟩ | ⟨u,hu⟩
    · exact hx v hv
    · exact hy u hu

/-- Exact eccentricity-one characterization (the opposite side is nonempty). -/
theorem ecc_one_iff (C : L → R → Prop) (hex : ∃ u v, C u v) (x : L) :
    Ecc C (.inl x) 1 ↔ ∀ y, C x y := by
  classical
  constructor
  · intro h y
    exact (cross_within_one C x y).mp (h.1 (.inr y))
  · intro h
    refine ⟨?_,?_⟩
    · intro y
      cases y with
      | inl y =>
        by_cases he : x = y
        · subst y; exact ⟨0,by omega,.nil _⟩
        · exact ⟨1,by omega,mk1 he⟩
      | inr y => exact (cross_within_one C x y).mpr (h y)
    · intro k hk
      obtain ⟨u,v,huv⟩ := hex
      refine ⟨.inr v,?_⟩
      rintro ⟨j,hj,hw⟩
      have h0 : j = 0 := by omega
      subst j
      cases (walk0 hw)

/-- Exact eccentricity-two characterization, with both boundary cases excluded. -/
theorem ecc_two_iff (C : L → R → Prop) (hex : ∃ u v, C u v) (x : L) :
    Ecc C (.inl x) 2 ↔
      (∃ y, ¬ C x y) ∧ ((∃ v, C x v) ∨ (∀ y, ∃ u, C u y)) := by
  classical
  constructor
  · intro h
    have hn : ¬ (∀ y, C x y) := by
      intro hu
      have he := (ecc_one_iff C hex x).mpr hu
      obtain ⟨y,hy⟩ := h.2 1 (by omega)
      exact hy (he.1 y)
    have hmiss : ∃ y, ¬ C x y := by
      exact Classical.not_forall.mp hn
    refine ⟨hmiss,?_⟩
    by_cases hx : ∃ v, C x v
    · exact Or.inl hx
    · right
      intro y
      rcases (cross_within_two C x y).mp (h.1 (.inr y)) with h' | h'
      · exact False.elim (hx h')
      · exact h'
  · rintro ⟨⟨y,hy⟩,hh⟩
    refine ⟨?_,?_⟩
    · intro z
      cases z with
      | inl z =>
        by_cases he : x = z
        · subst z; exact ⟨0,by omega,.nil _⟩
        · exact ⟨1,by omega,mk1 he⟩
      | inr z =>
        apply (cross_within_two C x z).mpr
        rcases hh with h | h
        · exact Or.inl h
        · exact Or.inr (h z)
    · intro k hk
      refine ⟨.inr y,?_⟩
      intro h
      exact hy ((cross_within_one C x y).mp (within_mono (by omega : k ≤ 1) h))

end TwoClique86

#print axioms TwoClique86.cross_within_one
#print axioms TwoClique86.cross_within_two
#print axioms TwoClique86.all_within_three
#print axioms TwoClique86.ecc_one_iff
#print axioms TwoClique86.ecc_two_iff
#print axioms TwoClique86.ecc_three_iff
