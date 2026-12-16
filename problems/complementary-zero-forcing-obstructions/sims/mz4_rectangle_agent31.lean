import Std

namespace RectangleForcing

universe u
variable {V : Type u}

-- E is the original graph adjacency; Comp is its loopless complement.
def Comp (E : V → V → Prop) (a b : V) : Prop := a ≠ b ∧ ¬ E a b

def Twin (E : V → V → Prop) (a b : V) : Prop :=
  ∀ c, c ≠ a → c ≠ b → (E a c ↔ E b c)

-- Compressed triangular witness: each source is adjacent to its own
-- target and complementary-adjacent to every later target.
def Five (E : V → V → Prop) : Prop :=
  ∃ x z a b c y t w u v : V,
    E x y ∧ Comp E x t ∧ Comp E x w ∧ Comp E x u ∧ Comp E x v ∧
    E z t ∧ Comp E z w ∧ Comp E z u ∧ Comp E z v ∧
    E a w ∧ Comp E a u ∧ Comp E a v ∧
    E b u ∧ Comp E b v ∧ E c v

-- A bad complement rectangle with an actual original edge between
-- its two common-neighborhood sets (a 3-by-3 missing-cross-edge pattern).
def Extendible (E : V → V → Prop) : Prop :=
  ∃ x z u v a w : V,
    ¬ Twin E x z ∧ ¬ Twin E u v ∧
    Comp E x u ∧ Comp E x v ∧ Comp E z u ∧ Comp E z v ∧
    Comp E x w ∧ Comp E z w ∧ Comp E a u ∧ Comp E a v ∧ E a w

theorem notTwin_cases (E : V → V → Prop) {a b : V} (h : ¬ Twin E a b) :
    ∃ c, c ≠ a ∧ c ≠ b ∧ ((E a c ∧ ¬ E b c) ∨ (¬ E a c ∧ E b c)) := by
  classical
  apply Classical.byContradiction
  intro hno
  apply h
  intro c hca hcb
  constructor
  · intro hac
    apply Classical.byContradiction
    intro hbc
    exact hno ⟨c, hca, hcb, Or.inl ⟨hac, hbc⟩⟩
  · intro hbc
    apply Classical.byContradiction
    intro hac
    exact hno ⟨c, hca, hcb, Or.inr ⟨hac, hbc⟩⟩

theorem five_imp_extendible (E : V → V → Prop)
    (hirr : ∀ a, ¬ E a a) (hs : ∀ a b, E a b → E b a) : Five E → Extendible E := by
  rintro ⟨x,z,a,b,c,y,t,w,u,v,hxy,hxt,hxw,hxu,hxv,hzt,hzw,hzu,hzv,haw,hau,hav,hbu,hbv,hcv⟩
  have htz : t ≠ z := by intro h; exact hirr z (h ▸ hzt)
  have hbu' : b ≠ u := by intro h; exact hirr u (h ▸ hbu)
  have nxz : ¬ Twin E x z := by
    intro h
    exact hxt.2 ((h t hxt.1.symm htz).mpr hzt)
  have nuv : ¬ Twin E u v := by
    intro h
    exact hbv.2 (hs v b ((h b hbu' hbv.1).mp (hs b u hbu)))
  exact ⟨x,z,u,v,a,w,nxz,nuv,hxu,hxv,hzu,hzv,hxw,hzw,hau,hav,haw⟩

-- Once the two opposite pairs are oriented by their distinguishing
-- vertices, the first and last targets are supplied by non-isolation.
theorem oriented_extendible_imp_five (E : V → V → Prop)
    (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b)
    {x z u v a w t b : V}
    (hxu : Comp E x u) (hxv : Comp E x v)
    (hzu : Comp E z u) (hzv : Comp E z v)
    (hxw : Comp E x w) (hzw : Comp E z w)
    (hau : Comp E a u) (hav : Comp E a v) (haw : E a w)
    (htx : t ≠ x) (hxt : ¬ E x t) (hzt : E z t)
    (hbv : b ≠ v) (hub : E u b) (hvb : ¬ E v b) : Five E := by
  obtain ⟨y,hxy⟩ := hnoniso x
  obtain ⟨c,hvc⟩ := hnoniso v
  exact ⟨x,z,a,b,c,y,t,w,u,v,hxy,⟨htx.symm,hxt⟩,hxw,hxu,hxv,
    hzt,hzw,hzu,hzv,haw,hau,hav,hs u b hub,⟨hbv,fun h => hvb (hs b v h)⟩,hs v c hvc⟩

theorem extendible_imp_five (E : V → V → Prop)
    (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b) : Extendible E → Five E := by
  rintro ⟨x,z,u,v,a,w,htxz,htuv,hxu,hxv,hzu,hzv,hxw,hzw,hau,hav,haw⟩
  obtain ⟨t,htx,htz,ht⟩ := notTwin_cases E htxz
  obtain ⟨b,hbu,hbv,hb⟩ := notTwin_cases E htuv
  rcases ht with ⟨hxt,hzt⟩ | ⟨hxt,hzt⟩ <;> rcases hb with ⟨hub,hvb⟩ | ⟨hub,hvb⟩
  · exact oriented_extendible_imp_five E hs hnoniso hzu hzv hxu hxv hzw hxw hau hav haw htz hzt hxt hbv hub hvb
  · exact oriented_extendible_imp_five E hs hnoniso hzv hzu hxv hxu hzw hxw hav hau haw htz hzt hxt hbu hvb hub
  · exact oriented_extendible_imp_five E hs hnoniso hxu hxv hzu hzv hxw hzw hau hav haw htx hxt hzt hbv hub hvb
  · exact oriented_extendible_imp_five E hs hnoniso hxv hxu hzv hzu hxw hzw hav hau haw htx hxt hzt hbu hvb hub

theorem five_iff_extendible (E : V → V → Prop)
    (hirr : ∀ a, ¬ E a a) (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b) : Five E ↔ Extendible E :=
  ⟨five_imp_extendible E hirr hs, extendible_imp_five E hs hnoniso⟩

#print axioms five_iff_extendible
end RectangleForcing
