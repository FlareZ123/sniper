import Std

namespace MPFPunctureCritic

variable {X Y V : Type}

-- Ordered witnesses, without an assumed product symmetry.
def Witness (B C : V → V → Prop) (x y w : V) : Prop := B x w ∧ C w y

def Horizontal (F : X → X → Prop) (x y : X × Y) : Prop :=
  F x.1 y.1 ∧ x.2 = y.2

def Vertical (G : Y → Y → Prop) (x y : X × Y) : Prop :=
  x.1 = y.1 ∧ G x.2 y.2

def Direct (F : X → X → Prop) (G : Y → Y → Prop) (x y : X × Y) : Prop :=
  F x.1 y.1 ∧ G x.2 y.2

theorem product_witness_iff (F : X → X → Prop) (G : Y → Y → Prop)
    (x y w : X × Y) :
    Witness (Horizontal F) (Vertical G) x y w ↔
      Direct F G x y ∧ w = (y.1, x.2) := by
  constructor
  · rintro ⟨⟨hf, hx⟩, hy, hg⟩
    have he : w = (y.1, x.2) := Prod.ext hy hx.symm
    subst w
    exact ⟨⟨hf, hg⟩, rfl⟩
  · rintro ⟨⟨hf, hg⟩, rfl⟩
    exact ⟨⟨hf, rfl⟩, rfl, hg⟩

theorem puncture_witness_iff (F : X → X → Prop) (G : Y → Y → Prop)
    (a a' : X) (b b' : Y)
    (leafF : ∀ t, F t a ↔ t = a')
    (leafG : ∀ t, G b t ↔ t = b')
    (x y : X × Y) :
    (∃ w, w ≠ (a,b) ∧ Witness (Horizontal F) (Vertical G) x y w) ↔
      Direct F G x y ∧ ¬ (x = (a',b) ∧ y = (a,b')) := by
  constructor
  · rintro ⟨w, hw, h⟩
    obtain ⟨hd, rfl⟩ := (product_witness_iff F G x y w).mp h
    refine ⟨hd, ?_⟩
    rintro ⟨rfl, rfl⟩
    exact hw rfl
  · rintro ⟨hd, he⟩
    refine ⟨(y.1,x.2), ?_, (product_witness_iff F G x y _).mpr ⟨hd,rfl⟩⟩
    intro hw
    have hy : y.1 = a := congrArg Prod.fst hw
    have hx : x.2 = b := congrArg Prod.snd hw
    have hf : F x.1 a := hy ▸ hd.1
    have hg : G b y.2 := hx ▸ hd.2
    exact he ⟨Prod.ext ((leafF _).mp hf) hx, Prod.ext hy ((leafG _).mp hg)⟩

theorem exceptional_edge (F : X → X → Prop) (G : Y → Y → Prop)
    (a a' : X) (b b' : Y) (ha : a' ≠ a) (hb : b' ≠ b)
    (leafF : ∀ t, F t a ↔ t = a')
    (leafG : ∀ t, G b t ↔ t = b') :
    (a',b) ≠ (a,b) ∧ (a,b') ≠ (a,b) ∧
      Direct F G (a',b) (a,b') ∧
      ¬ (∃ w, w ≠ (a,b) ∧ Witness (Horizontal F) (Vertical G) (a',b) (a,b') w) := by
  refine ⟨?_, ?_, ⟨(leafF _).mpr rfl,(leafG _).mpr rfl⟩, ?_⟩
  · exact fun h => ha (congrArg Prod.fst h)
  · exact fun h => hb (congrArg Prod.snd h)
  · intro h
    exact ((puncture_witness_iff F G a a' b b' leafF leafG _ _).mp h).2 ⟨rfl,rfl⟩

-- In any exact product, losing a witness is precisely an error on the
-- retained pair. This works for an arbitrary retained set of vertices.
theorem restriction_unique (B C : V → V → Prop) (keep : V → Prop)
    (x y w : V) (hw : Witness B C x y w)
    (unique : ∀ z, Witness B C x y z → z = w) :
    (∃ z, keep z ∧ Witness B C x y z) ↔ keep w := by
  constructor
  · rintro ⟨z,hk,hz⟩
    exact (unique z hz) ▸ hk
  · intro h
    exact ⟨w,h,hw⟩

-- Alternating-square partner: disjoint symmetric loopless factors make
-- all four vertices distinct, and the two reverse witnesses exist.
theorem square_partner (B C : V → V → Prop)
    (symB : ∀ x y, B x y → B y x) (symC : ∀ x y, C x y → C y x)
    (loopB : ∀ x, ¬ B x x) (loopC : ∀ x, ¬ C x x)
    (disj : ∀ x y, B x y → ¬ C x y)
    (x y u v : V) (hxy : Witness B C x y u) (hyx : Witness B C y x v) :
    x ≠ y ∧ u ≠ v ∧ x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v ∧
      Witness B C u v x ∧ Witness B C v u y := by
  obtain ⟨hxu,huy⟩ := hxy
  obtain ⟨hyv,hvx⟩ := hyx
  refine ⟨?_,?_,?_,?_,?_,?_,⟨symB _ _ hxu,symC _ _ hvx⟩,⟨symB _ _ hyv,symC _ _ huy⟩⟩
  · intro h; subst y; exact disj _ _ hxu (symC _ _ huy)
  · intro h; subst v; exact disj _ _ hyv (symC _ _ huy)
  · intro h; subst u; exact loopB _ hxu
  · intro h; subst v; exact loopC _ hvx
  · intro h; subst u; exact loopC _ huy
  · intro h; subst v; exact loopB _ hyv

#print axioms product_witness_iff
#print axioms puncture_witness_iff
#print axioms exceptional_edge
#print axioms restriction_unique
#print axioms square_partner

end MPFPunctureCritic
