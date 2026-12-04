import Std
namespace TriangularForce
universe u
variable {V : Type u}
variable {n : Nat}
variable (E : V → V → Prop)
def H (a b : V) : Prop := a ≠ b ∧ ¬ E a b
-- Chronological forcing on the suffix of distinct white targets.
def Chron (s t : Fin n → V) : Prop :=
  Function.Injective t ∧ ∀ i,
    (∀ j, i ≤ j → s i ≠ t j) ∧
    E (s i) (t i) ∧
    (∀ j, i ≤ j → E (s i) (t j) → j = i)
def Tri (s t : Fin n → V) : Prop :=
  (∀ i, E (s i) (t i)) ∧ ∀ i j, i < j → H E (s i) (t j)

theorem tri_iff_chron (irr : ∀ a, ¬ E a a) (s t : Fin n → V) : Tri E s t ↔ Chron E s t := by
  constructor
  · rintro ⟨hd,hu⟩
    refine ⟨?_,?_⟩
    · intro i j he
      by_cases h : i = j
      · exact h
      · by_cases hlt : i < j
        · have hb := (hu i j hlt).2
          exact False.elim (hb (he ▸ hd i))
        · have hgt : j < i := by omega
          have hb := (hu j i hgt).2
          exact False.elim (hb (he.symm ▸ hd j))
    · intro i
      refine ⟨?_,hd i,?_⟩
      · intro j hij
        by_cases h : i = j
        · subst j
          intro he
          exact irr (s i) (he.symm ▸ hd i)
        · exact (hu i j (by omega)).1
      · intro j hij he
        by_cases hn : j = i
        · exact hn
        · exact False.elim ((hu i j (by omega)).2 he)
  · rintro ⟨hi,h⟩
    refine ⟨fun i => (h i).2.1,?_⟩
    intro i j hij
    refine ⟨(h i).1 j (by omega),?_⟩
    intro he
    have hj := (h i).2.2 j (by omega) he
    omega
#print axioms tri_iff_chron
end TriangularForce

namespace Mz5
universe u
variable {V : Type u}
variable (E : V → V → Prop)
def H (a b : V) : Prop := a ≠ b ∧ ¬ E a b
-- A witness distinguishing two vertices outside the pair (irreflexive E).
def NT (a b : V) : Prop := ∃ w, H E a w ∧ E b w ∨ H E b w ∧ E a w
-- First four steps of a compressed five-target chronology.
-- Distinctness of the targets follows from the diagonal E and upper H entries.
-- The fifth target is forced using the no-isolates assumption.
def FivePrefix : Prop :=
  ∃ x z a b y w t u v : V,
    E x y ∧ E z w ∧ E a t ∧ E b u ∧
    H E x w ∧ H E x t ∧ H E x u ∧ H E x v ∧
    H E z t ∧ H E z u ∧ H E z v ∧
    H E a u ∧ H E a v ∧ H E b v
-- All eight indicated cross-complement edges and one G edge.
def BadFive : Prop :=
  ∃ u v x z a t : V,
    NT E u v ∧ NT E x z ∧
    H E x u ∧ H E x v ∧ H E z u ∧ H E z v ∧
    H E a u ∧ H E a v ∧ H E x t ∧ H E z t ∧ E a t

theorem five_imp_bad (hs : ∀ a b, E a b → E b a) : FivePrefix E → BadFive E := by
  rintro ⟨x,z,a,b,y,w,t,u,v,hxy,hzw,hat,hbu,hxw,hxt,hxu,hxv,hzt,hzu,hzv,hau,hav,hbv⟩
  have huv : NT E u v := by
    exact ⟨b,Or.inr ⟨⟨hbv.1.symm,fun h => hbv.2 (hs v b h)⟩,hs b u hbu⟩⟩
  have hxz : NT E x z := ⟨w,Or.inl ⟨hxw,hzw⟩⟩
  exact ⟨u,v,x,z,a,t,huv,hxz,hxu,hxv,hzu,hzv,hau,hav,hxt,hzt,hat⟩

theorem oriented (hnoniso : ∀ a, ∃ b, E a b)
    {u v x z a t w b : V}
    (hxw : H E x w) (hzw : E z w) (hbu : E b u) (hbv : H E b v)
    (hxu : H E x u) (hxv : H E x v) (hzu : H E z u) (hzv : H E z v)
    (hau : H E a u) (hav : H E a v) (hxt : H E x t) (hzt : H E z t) (hat : E a t) : FivePrefix E := by
  obtain ⟨y,hxy⟩ := hnoniso x
  exact ⟨x,z,a,b,y,w,t,u,v,hxy,hzw,hat,hbu,hxw,hxt,hxu,hxv,hzt,hzu,hzv,hau,hav,hbv⟩

theorem bad_imp_five (hs : ∀ a b, E a b → E b a) (hnoniso : ∀ a, ∃ b, E a b) : BadFive E → FivePrefix E := by
  rintro ⟨u,v,x,z,a,t,huv,hxz,hxu,hxv,hzu,hzv,hau,hav,hxt,hzt,hat⟩
  obtain ⟨w,hw⟩ := hxz
  obtain ⟨b,hb⟩ := huv
  rcases hw with ⟨hxw,hzw⟩ | ⟨hzw,hxw⟩ <;> rcases hb with ⟨hub,hvb⟩ | ⟨hvb,hub⟩
  · exact oriented E hnoniso hxw hzw (hs v b hvb) ⟨hub.1.symm,fun h => hub.2 (hs b u h)⟩ hxv hxu hzv hzu hav hau hxt hzt hat
  · exact oriented E hnoniso hxw hzw (hs u b hub) ⟨hvb.1.symm,fun h => hvb.2 (hs b v h)⟩ hxu hxv hzu hzv hau hav hxt hzt hat
  · exact oriented E hnoniso hzw hxw (hs v b hvb) ⟨hub.1.symm,fun h => hub.2 (hs b u h)⟩ hzv hzu hxv hxu hav hau hzt hxt hat
  · exact oriented E hnoniso hzw hxw (hs u b hub) ⟨hvb.1.symm,fun h => hvb.2 (hs b v h)⟩ hzu hzv hxu hxv hau hav hzt hxt hat

theorem five_iff_bad (hs : ∀ a b, E a b → E b a) (hnoniso : ∀ a, ∃ b, E a b) :
    FivePrefix E ↔ BadFive E := ⟨five_imp_bad E hs,bad_imp_five E hs hnoniso⟩
#print axioms five_iff_bad
end Mz5
