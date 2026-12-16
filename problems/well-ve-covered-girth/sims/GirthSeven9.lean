import Std

namespace GirthSeven9

universe u
variable {V : Type u}

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {a b}, adj a b → adj b a
  loopless : ∀ a, ¬ adj a a

abbrev Sel (V : Type u) := V → Prop

def Covered (G : Graph V) (D : Sel V) (x : V) : Prop :=
  D x ∨ ∃ d, D d ∧ G.adj d x

def Indep (G : Graph V) (D : Sel V) : Prop :=
  ∀ ⦃a b⦄, D a → D b → ¬ G.adj a b

def Isolates (G : Graph V) (D : Sel V) : Prop :=
  ∀ ⦃a b⦄, G.adj a b → Covered G D a ∨ Covered G D b

def Private (G : Graph V) (D : Sel V) (r x : V) : Prop :=
  D r ∧ G.adj r x ∧ ∀ s, D s → G.adj s x → s = r

def Exchange (D R X : Sel V) : Sel V := fun x => (D x ∧ ¬ R x) ∨ X x

def NoSix (G : Graph V) : Prop :=
  ∀ a b c d e f, [a,b,c,d,e,f].Nodup →
    G.adj a b → G.adj b c → G.adj c d → G.adj d e →
    G.adj e f → G.adj f a → False

theorem no_edge_to_hole {G : Graph V} {D : Sel V} {a z : V}
    (ha : D a) (hz : ¬ Covered G D z) : ¬ G.adj a z := by
  intro h; exact hz (Or.inr ⟨a, ha, h⟩)

theorem private_not_selected {G : Graph V} {D : Sel V} {r p : V}
    (hi : Indep G D) (hp : Private G D r p) : ¬ D p := by
  intro h; exact hi hp.1 h hp.2.1

/-- Centers having distinct private contacts to the same hole have disjoint
    open neighborhoods. The only prohibited cycle needed is a simple 6-cycle. -/
theorem hole_centers_no_common {G : Graph V} {D : Sel V} {z r s p q : V}
    (hg : NoSix G) (hi : Indep G D) (hz : ¬ Covered G D z)
    (hrs : r ≠ s) (hp : Private G D r p) (hq : Private G D s q)
    (hpz : G.adj p z) (hqz : G.adj q z) :
    ∀ w, ¬ (G.adj r w ∧ G.adj s w) := by
  intro w hw
  have hr := hp.1
  have hs := hq.1
  have hnp := private_not_selected hi hp
  have hnq := private_not_selected hi hq
  have hnz : ¬ D z := fun h => hz (Or.inl h)
  have hnw : ¬ D w := fun h => hi hr h hw.1
  have hpq : p ≠ q := by
    intro h; subst q; exact hrs (hq.2.2 r hr hp.2.1)
  have hpz' : p ≠ z := by intro h; subst p; exact G.loopless z hpz
  have hqz' : q ≠ z := by intro h; subst q; exact G.loopless z hqz
  have hpw : p ≠ w := by
    intro h; subst w; exact hrs (hp.2.2 s hs hw.2).symm
  have hqw : q ≠ w := by
    intro h; subst w; exact hrs (hq.2.2 r hr hw.1)
  have hzw : z ≠ w := by
    intro h; subst w; exact no_edge_to_hole hr hz hw.1
  have hrd : r ≠ p := fun h => hnp (h ▸ hr)
  have hrz : r ≠ z := fun h => hnz (h ▸ hr)
  have hrq : r ≠ q := fun h => hnq (h ▸ hr)
  have hrw : r ≠ w := fun h => hnw (h ▸ hr)
  have hsp : s ≠ p := fun h => hnp (h ▸ hs)
  have hsz : s ≠ z := fun h => hnz (h ▸ hs)
  have hsq : s ≠ q := fun h => hnq (h ▸ hs)
  have hsw : s ≠ w := fun h => hnw (h ▸ hs)
  have hnd : [r,p,z,q,s,w].Nodup := by
    simp [List.nodup_cons, hrd, hrz, hrq, hrs, hrw, hpz', hpq, Ne.symm hsp,
      hpw, Ne.symm hqz', Ne.symm hsz, hzw, Ne.symm hsq, hqw, hsw]
  exact hg r p z q s w hnd hp.2.1 hpz (G.symm hqz) (G.symm hq.2.1) hw.2 (G.symm hw.1)

/-- Exact general deletion-and-insertion bridge. No new uncovered edge
    can appear when all private leaves of removed centers remain covered
    and two removed centers never shared a neighbor. -/
theorem exchange_isolating {G : Graph V} {D R X : Sel V}
    (hi : Indep G D) (hd : Isolates G D)
    (hRD : ∀ r, R r → D r)
    (hx : Indep G X)
    (hcross : ∀ a b, X a → D b → ¬ R b → ¬ G.adj a b)
    (hdisj : ∀ a b w, R a → R b → a ≠ b → ¬ (G.adj a w ∧ G.adj b w))
    (hpriv : ∀ r w, R r → Private G D r w → Covered G X w) :
    Indep G (Exchange D R X) ∧ Isolates G (Exchange D R X) := by
  classical
  have subX : ∀ w, Covered G X w → Covered G (Exchange D R X) w := by
    intro w h; rcases h with h | ⟨x,hx',ha⟩
    · exact Or.inl (Or.inr h)
    · exact Or.inr ⟨x,Or.inr hx',ha⟩
  have keep : ∀ w, Covered G D w → ¬ R w → Covered G (Exchange D R X) w := by
    intro w hw hnr
    rcases hw with hw | ⟨r,hr,ha⟩
    · exact Or.inl (Or.inl ⟨hw,hnr⟩)
    · by_cases hrr : R r
      · by_cases hother : ∃ s, D s ∧ G.adj s w ∧ s ≠ r
        · obtain ⟨s,hs,hsw,hsr⟩ := hother
          have hns : ¬ R s := by
            intro h; exact hdisj r s w hrr h (Ne.symm hsr) ⟨ha,hsw⟩
          exact Or.inr ⟨s,Or.inl ⟨hs,hns⟩,hsw⟩
        · have hp : Private G D r w := by
            refine ⟨hr,ha,?_⟩
            intro s hs hsw
            by_cases hn : s = r
            · exact hn
            · exact False.elim (hother ⟨s,hs,hsw,hn⟩)
          exact subX w (hpriv r w hrr hp)
      · exact Or.inr ⟨r,Or.inl ⟨hr,hrr⟩,ha⟩
  constructor
  · intro a b ha hb hab
    rcases ha with ⟨ha,har⟩ | ha <;> rcases hb with ⟨hb,hbr⟩ | hb
    · exact hi ha hb hab
    · exact hcross b a hb ha har (G.symm hab)
    · exact hcross a b ha hb hbr hab
    · exact hx ha hb hab
  · intro a b hab
    rcases hd hab with ha | hb
    · by_cases har : R a
      · have hbD : Covered G D b := Or.inr ⟨a,hRD a har,hab⟩
        have hbr : ¬ R b := fun h => hi (hRD a har) (hRD b h) hab
        exact Or.inr (keep b hbD hbr)
      · exact Or.inl (keep a ha har)
    · by_cases hbr : R b
      · have haD : Covered G D a := Or.inr ⟨b,hRD b hbr,G.symm hab⟩
        have har : ¬ R a := fun h => hi (hRD a h) (hRD b hbr) hab
        exact Or.inl (keep a haD har)
      · exact Or.inr (keep b hb hbr)

/-- Same bridge specialized to centers with private contacts at one hole. -/
theorem hole_exchange {G : Graph V} {D R X : Sel V} {z : V}
    (hg : NoSix G) (hi : Indep G D) (hd : Isolates G D)
    (hz : ¬ Covered G D z)
    (hcontact : ∀ r, R r → ∃ p, Private G D r p ∧ G.adj p z)
    (hx : Indep G X)
    (hcross : ∀ a b, X a → D b → ¬ R b → ¬ G.adj a b)
    (hpriv : ∀ r w, R r → Private G D r w → Covered G X w) :
    Indep G (Exchange D R X) ∧ Isolates G (Exchange D R X) := by
  apply exchange_isolating hi hd (fun r hr => (hcontact r hr).choose_spec.1.1) hx hcross
  · intro a b w ha hb hab
    obtain ⟨p,hp,hpz⟩ := hcontact a ha
    obtain ⟨q,hq,hqz⟩ := hcontact b hb
    exact hole_centers_no_common hg hi hz hab hp hq hpz hqz w
  · exact hpriv

structure TightAt (G : Graph V) (D : Sel V) (z r p q : V) : Prop where
  active : Private G D r p
  inactive : Private G D r q
  only : ∀ w, Private G D r w → w = p ∨ w = q
  contact : G.adj p z
  quiet : ¬ G.adj q z

/-- Three tight centers at the same hole whose inactive leaves form a
    two-edge star can be replaced by the hole and the middle inactive leaf. -/
theorem tight_star_collapse {G : Graph V} {D : Sel V}
    {z r₁ r₂ r₃ p₁ p₂ p₃ q₁ q₂ q₃ : V}
    (hg : NoSix G) (hi : Indep G D) (hd : Isolates G D)
    (hz : ¬ Covered G D z)
    (h₁ : TightAt G D z r₁ p₁ q₁)
    (h₂ : TightAt G D z r₂ p₂ q₂)
    (h₃ : TightAt G D z r₃ p₃ q₃)
    (e₁ : G.adj q₂ q₁) (e₃ : G.adj q₂ q₃) :
    let R : Sel V := fun r => r = r₁ ∨ r = r₂ ∨ r = r₃
    let X : Sel V := fun x => x = z ∨ x = q₂
    Indep G (Exchange D R X) ∧ Isolates G (Exchange D R X) := by
  dsimp
  apply hole_exchange hg hi hd hz
  · intro r hr
    rcases hr with rfl | rfl | rfl
    · exact ⟨p₁,h₁.active,h₁.contact⟩
    · exact ⟨p₂,h₂.active,h₂.contact⟩
    · exact ⟨p₃,h₃.active,h₃.contact⟩
  · intro a b ha hb hab
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact G.loopless _ hab
    · exact h₂.quiet (G.symm hab)
    · exact h₂.quiet hab
    · exact G.loopless _ hab
  · intro a b ha hb hbr hab
    rcases ha with rfl | rfl
    · exact no_edge_to_hole hb hz (G.symm hab)
    · exact hbr (Or.inr (Or.inl (h₂.inactive.2.2 b hb (G.symm hab))))
  · intro r w hr hp
    rcases hr with rfl | rfl | rfl
    · rcases h₁.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₁.contact⟩
      · exact Or.inr ⟨q₂,Or.inr rfl,e₁⟩
    · rcases h₂.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₂.contact⟩
      · exact Or.inl (Or.inr rfl)
    · rcases h₃.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₃.contact⟩
      · exact Or.inr ⟨q₂,Or.inr rfl,e₃⟩

/-- Four tight centers forming two disjoint matched pairs can be replaced
    by the hole and one inactive leaf from each pair. -/
theorem tight_matching_collapse {G : Graph V} {D : Sel V}
    {z r₁ r₂ r₃ r₄ p₁ p₂ p₃ p₄ q₁ q₂ q₃ q₄ : V}
    (hg : NoSix G) (hi : Indep G D) (hd : Isolates G D)
    (hz : ¬ Covered G D z)
    (h₁ : TightAt G D z r₁ p₁ q₁)
    (h₂ : TightAt G D z r₂ p₂ q₂)
    (h₃ : TightAt G D z r₃ p₃ q₃)
    (h₄ : TightAt G D z r₄ p₄ q₄)
    (e₁ : G.adj q₁ q₂) (e₃ : G.adj q₃ q₄) (en : ¬ G.adj q₁ q₃) :
    let R : Sel V := fun r => r = r₁ ∨ r = r₂ ∨ r = r₃ ∨ r = r₄
    let X : Sel V := fun x => x = z ∨ x = q₁ ∨ x = q₃
    Indep G (Exchange D R X) ∧ Isolates G (Exchange D R X) := by
  dsimp
  apply hole_exchange hg hi hd hz
  · intro r hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact ⟨p₁,h₁.active,h₁.contact⟩
    · exact ⟨p₂,h₂.active,h₂.contact⟩
    · exact ⟨p₃,h₃.active,h₃.contact⟩
    · exact ⟨p₄,h₄.active,h₄.contact⟩
  · intro a b ha hb hab
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
    · exact G.loopless _ hab
    · exact h₁.quiet (G.symm hab)
    · exact h₃.quiet (G.symm hab)
    · exact h₁.quiet hab
    · exact G.loopless _ hab
    · exact en hab
    · exact h₃.quiet hab
    · exact en (G.symm hab)
    · exact G.loopless _ hab
  · intro a b ha hb hbr hab
    rcases ha with rfl | rfl | rfl
    · exact no_edge_to_hole hb hz (G.symm hab)
    · exact hbr (Or.inl (h₁.inactive.2.2 b hb (G.symm hab)))
    · exact hbr (Or.inr (Or.inr (Or.inl (h₃.inactive.2.2 b hb (G.symm hab)))))
  · intro r w hr hp
    rcases hr with rfl | rfl | rfl | rfl
    · rcases h₁.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₁.contact⟩
      · exact Or.inl (Or.inr (Or.inl rfl))
    · rcases h₂.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₂.contact⟩
      · exact Or.inr ⟨q₁,Or.inr (Or.inl rfl),e₁⟩
    · rcases h₃.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₃.contact⟩
      · exact Or.inl (Or.inr (Or.inr rfl))
    · rcases h₄.only w hp with rfl | rfl
      · exact Or.inr ⟨z,Or.inl rfl,G.symm h₄.contact⟩
      · exact Or.inr ⟨q₃,Or.inr (Or.inr rfl),e₃⟩

/-- The two remaining leaves in each cubic block are binary choices.
    If the two valid selector pairs have complementary coordinates,
    the opposite-block incidence labels are forced to be constant. -/
theorem binary_selector_constant (U W : Fin 2 → Fin 2)
    (alpha beta : Fin 2 → Fin 2 → Fin 2)
    (ha : ∀ i j, U i ≠ alpha i (1-j))
    (hb : ∀ i j, W j ≠ beta (1-i) j) :
    (∀ i, alpha i 0 = alpha i 1) ∧ (∀ j, beta 0 j = beta 1 j) := by
  constructor
  · intro i
    have h0 := ha i 0
    have h1 := ha i 1
    have h0' : U i ≠ alpha i 1 := h0
    have h1' : U i ≠ alpha i 0 := h1
    omega
  · intro j
    have h0 := hb 0 j
    have h1 := hb 1 j
    have h0' : W j ≠ beta 1 j := h0
    have h1' : W j ≠ beta 0 j := h1
    omega

#print axioms binary_selector_constant
#print axioms hole_centers_no_common
#print axioms exchange_isolating
#print axioms hole_exchange
#print axioms tight_star_collapse
#print axioms tight_matching_collapse

end GirthSeven9
