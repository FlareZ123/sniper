import Std

namespace ThinRigidity46

universe u
variable {A : Type u} (le : A → A → Prop)

def IsMin (a : A) : Prop := ∀ x, le x a → x = a

def IsMax (a : A) : Prop := ∀ x, le a x → x = a

def Ideal (s : A → Prop) : Prop := ∀ x y, le x y → s y → s x

def Incomp (a b : A) : Prop := ¬ le a b ∧ ¬ le b a

def WidthTwo : Prop := ∀ a b c, le a b ∨ le b a ∨ le a c ∨ le c a ∨ le b c ∨ le c b

/-- The actual ideal-clamp constraints of two span-two chains: only empty and
full ideals satisfy both added implications. -/
def OnlyTrivial (a b c d : A) : Prop :=
  ∀ s : A → Prop, Ideal le s → (s b → s a) → (s d → s c) →
    (∀ x, ¬ s x) ∨ (∀ x, s x)

/-- Every old minimum must be the target of an added implication. -/
theorem minima_are_targets (a b c d m m0 m1 : A)
    (hm : IsMin le m) (hne : m0 ≠ m1)
    (ht : OnlyTrivial le a b c d) : m = b ∨ m = d := by
  classical
  apply Classical.byContradiction
  intro h
  have hb : m ≠ b := fun e => h (Or.inl e)
  have hd : m ≠ d := fun e => h (Or.inr e)
  let s : A → Prop := fun x => x = m
  have hi : Ideal le s := by
    intro x y hxy hy
    change y = m at hy
    subst y
    exact hm x hxy
  have hba : s b → s a := fun e => False.elim (hb e.symm)
  have hdc : s d → s c := fun e => False.elim (hd e.symm)
  rcases ht s hi hba hdc with he | hf
  · exact he m rfl
  · exact hne ((hf m0).trans (hf m1).symm)

/-- Every old maximum must be the source of an added implication, by the
complement-singleton ideal. -/
theorem maxima_are_sources (a b c d m m0 m1 : A)
    (hm : IsMax le m) (hne : m0 ≠ m1)
    (ht : OnlyTrivial le a b c d) : m = a ∨ m = c := by
  classical
  apply Classical.byContradiction
  intro h
  have ha : m ≠ a := fun e => h (Or.inl e)
  have hc : m ≠ c := fun e => h (Or.inr e)
  let s : A → Prop := fun x => x ≠ m
  have hi : Ideal le s := by
    intro x y hxy hy hx
    subst x
    exact hy (hm y hxy)
  have hba : s b → s a := fun _ e => ha e.symm
  have hdc : s d → s c := fun _ e => hc e.symm
  rcases ht s hi hba hdc with he | hf
  · have e0 : m0 = m := Classical.byContradiction (he m0)
    have e1 : m1 = m := Classical.byContradiction (he m1)
    exact hne (e0.trans e1.symm)
  · exact hf m rfl

/-- If two distinct old minima are covered by two target bits, both bits are
minima and distinct. The same abstract statement also applies to maxima. -/
theorem targets_exhaust {P : A → Prop} (b d m0 m1 : A)
    (hm0 : P m0) (hm1 : P m1) (hne : m0 ≠ m1)
    (cover : ∀ x, P x → x = b ∨ x = d) : P b ∧ P d ∧ b ≠ d := by
  rcases cover m0 hm0 with e0 | e0 <;> rcases cover m1 hm1 with e1 | e1
  · exact False.elim (hne (e0.trans e1.symm))
  · refine ⟨e0 ▸ hm0, e1 ▸ hm1, ?_⟩
    intro h; exact hne (e0.trans (h.trans e1.symm))
  · refine ⟨e1 ▸ hm1, e0 ▸ hm0, ?_⟩
    intro h; exact hne (e0.trans (h.symm.trans e1.symm))
  · exact False.elim (hne (e0.trans e1.symm))

/-- Actual structural rigidity, not a numeric span proxy. Given the two
incomparable ordered bit pairs from failing span-two clamps, the ideal
condition forces the original poset to be a disjoint union of two chains.
The two supplied distinct minima/maxima and existence of bounding extrema
are exactly the elementary finite-poset facts used by the manuscript. -/
theorem two_clamp_poset (a b c d m0 m1 M0 M1 : A)
    (refl : ∀ x, le x x)
    (trans : ∀ x y z, le x y → le y z → le x z)
    (hmin0 : IsMin le m0) (hmin1 : IsMin le m1) (hmne : m0 ≠ m1)
    (hmax0 : IsMax le M0) (hmax1 : IsMax le M1) (hMne : M0 ≠ M1)
    (below : ∀ x, ∃ m, IsMin le m ∧ le m x)
    (above : ∀ x, ∃ M, IsMax le M ∧ le x M)
    (width : WidthTwo le)
    (hab : Incomp le a b) (hcd : Incomp le c d)
    (ht : OnlyTrivial le a b c d) :
    IsMin le b ∧ IsMin le d ∧ b ≠ d ∧
    IsMax le a ∧ IsMax le c ∧ a ≠ c ∧
    le d a ∧ le b c ∧
    (∀ x, (le b x ∧ ¬ le d x) ∨ (le d x ∧ ¬ le b x)) ∧
    (∀ x y, le b x → le d y → Incomp le x y) ∧
    (∀ x y, le b x → le b y → le x y ∨ le y x) ∧
    (∀ x y, le d x → le d y → le x y ∨ le y x) := by
  have mins : ∀ x, IsMin le x → x = b ∨ x = d :=
    fun x hx => minima_are_targets le a b c d x m0 m1 hx hmne ht
  have maxs : ∀ x, IsMax le x → x = a ∨ x = c :=
    fun x hx => maxima_are_sources le a b c d x M0 M1 hx hMne ht
  obtain ⟨hb, hd, hbd⟩ := targets_exhaust b d m0 m1 hmin0 hmin1 hmne mins
  obtain ⟨ha, hc, hac⟩ := targets_exhaust a c M0 M1 hmax0 hmax1 hMne maxs
  have hda : le d a := by
    obtain ⟨m, hm, hma⟩ := below a
    rcases mins m hm with e | e
    · subst m; exact False.elim (hab.2 hma)
    · subst m; exact hma
  have hbc : le b c := by
    obtain ⟨m, hm, hmc⟩ := below c
    rcases mins m hm with e | e
    · subst m; exact hmc
    · subst m; exact False.elim (hcd.2 hmc)
  have notBoth : ∀ x, le b x → le d x → False := by
    intro x hbx hdx
    obtain ⟨M, hM, hxM⟩ := above x
    rcases maxs M hM with e | e
    · subst M; exact hab.2 (trans b x a hbx hxM)
    · subst M; exact hcd.2 (trans d x c hdx hxM)
  have partition : ∀ x, (le b x ∧ ¬ le d x) ∨ (le d x ∧ ¬ le b x) := by
    intro x
    obtain ⟨m, hm, hmx⟩ := below x
    rcases mins m hm with e | e
    · subst m; exact Or.inl ⟨hmx, notBoth x hmx⟩
    · subst m; exact Or.inr ⟨hmx, fun hx => notBoth x hx hmx⟩
  have cross : ∀ x y, le b x → le d y → Incomp le x y := by
    intro x y hbx hdy
    exact ⟨fun hxy => notBoth y (trans b x y hbx hxy) hdy,
      fun hyx => notBoth x hbx (trans d y x hdy hyx)⟩
  have chainB : ∀ x y, le b x → le b y → le x y ∨ le y x := by
    intro x y hx hy
    have hxd := cross x d hx (refl d)
    have hyd := cross y d hy (refl d)
    rcases width x y d with h | h | h | h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exact False.elim (hxd.1 h)
    · exact False.elim (hxd.2 h)
    · exact False.elim (hyd.1 h)
    · exact False.elim (hyd.2 h)
  have chainD : ∀ x y, le d x → le d y → le x y ∨ le y x := by
    intro x y hx hy
    have hbx := cross b x (refl b) hx
    have hby := cross b y (refl b) hy
    rcases width x y b with h | h | h | h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exact False.elim (hbx.2 h)
    · exact False.elim (hbx.1 h)
    · exact False.elim (hby.2 h)
    · exact False.elim (hby.1 h)
  exact ⟨hb, hd, hbd, ha, hc, hac, hda, hbc, partition, cross, chainB, chainD⟩

/-- Converse: in the two-component structure the two added implications
force the empty or full ideal. This checks sufficiency of the short chains. -/
theorem two_clamp_converse (a b c d : A)
    (hda : le d a) (hbc : le b c)
    (habove : ∀ x, le b x ∧ le x c ∨ le d x ∧ le x a) :
    OnlyTrivial le a b c d := by
  classical
  intro s hi hba hdc
  by_cases hb : s b
  · have ha : s a := hba hb
    have hd : s d := hi d a hda ha
    have hc : s c := hdc hd
    exact Or.inr (fun x => (habove x).elim (fun h => hi x c h.2 hc) (fun h => hi x a h.2 ha))
  · have hd : ¬ s d := fun h => hb (hi b c hbc (hdc h))
    exact Or.inl (fun x hx => (habove x).elim (fun h => hb (hi b x h.1 hx)) (fun h => hd (hi d x h.1 hx)))


/-- Literal clamp membership for a three-vertex ideal chain. The clamp
is l ∪ (p ∩ (l ∪ {a,b})); the chain adds a before b. -/
theorem short_clamp_iff (p l : A → Prop) (a b : A)
    (hne : a ≠ b) (ha : ¬ l a) (hb : ¬ l b) :
    let c := fun x => l x ∨ (p x ∧ (l x ∨ x = a ∨ x = b))
    ((c = l) ∨ (c = fun x => l x ∨ x = a) ∨
      (c = fun x => l x ∨ x = a ∨ x = b)) ↔ (p b → p a) := by
  classical
  dsimp
  constructor
  · intro h hpb
    have cb : l b ∨ p b ∧ (l b ∨ b = a ∨ b = b) :=
      Or.inr ⟨hpb, Or.inr (Or.inr rfl)⟩
    rcases h with h | h | h
    · have h' := congrFun h b
      exact False.elim (hb (h' ▸ cb))
    · have h' := congrFun h b
      have hb' : l b ∨ b = a := h' ▸ cb
      exact False.elim (hb'.elim hb (fun e => hne e.symm))
    · have h' := congrFun h a
      have ca : l a ∨ p a ∧ (l a ∨ a = a ∨ a = b) :=
        h'.symm ▸ (Or.inr (Or.inl rfl) : l a ∨ a = a ∨ a = b)
      exact ca.elim (fun h => False.elim (ha h)) And.left
  · intro h
    by_cases hpa : p a <;> by_cases hpb : p b
    · right; right
      funext x; apply propext
      constructor
      · intro hx; exact hx.elim Or.inl (fun h => h.2)
      · intro hx
        rcases hx with hx | hx | hx
        · exact Or.inl hx
        · subst x; exact Or.inr ⟨hpa, Or.inr (Or.inl rfl)⟩
        · subst x; exact Or.inr ⟨hpb, Or.inr (Or.inr rfl)⟩
    · right; left
      funext x; apply propext
      constructor
      · intro hx
        rcases hx with hx | ⟨hp, hl | hea | heb⟩
        · exact Or.inl hx
        · exact Or.inl hl
        · exact Or.inr hea
        · subst x; exact False.elim (hpb hp)
      · intro hx
        rcases hx with hx | hx
        · exact Or.inl hx
        · subst x; exact Or.inr ⟨hpa, Or.inr (Or.inl rfl)⟩
    · exact False.elim (hpa (h hpb))
    · left
      funext x; apply propext
      constructor
      · intro hx
        rcases hx with hx | ⟨hp, hl | hea | heb⟩
        · exact hx
        · exact hl
        · subst x; exact False.elim (hpa hp)
        · subst x; exact False.elim (hpb hp)
      · exact Or.inl

end ThinRigidity46

#print axioms ThinRigidity46.minima_are_targets
#print axioms ThinRigidity46.maxima_are_sources
#print axioms ThinRigidity46.targets_exhaust
#print axioms ThinRigidity46.two_clamp_poset
#print axioms ThinRigidity46.two_clamp_converse

#print axioms ThinRigidity46.short_clamp_iff
