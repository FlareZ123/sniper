import Std

/-! Multiplicity-free row-type projection. The hypotheses are exactly the
local aligned losing-state support conditions, not full-game sufficiency.
A row is its actual neighborhood function on the target clique. -/
namespace MaskSupport38

abbrev Row (A : Type) := A → Bool
structure Local (A B C : Type) where
  U : B → Row A
  V : C → Row A
  X : B → C → A → Prop
  Y : A → B → Prop
  Z : A → C → Prop
  safeX : ∀ b c a, X b c a → U b a = false ∧ V c a = false
  safeY : ∀ x b, Y x b → U b x = false
  safeZ : ∀ x c, Z x c → V c x = false
  startsX : ∀ b c, ∃ a, X b c a
  startsY : ∀ x, ∃ b, Y x b
  startsZ : ∀ x, ∃ c, Z x c
  fullX : ∀ a, ∃ b c, X b c a
  fullY : ∀ b, ∃ x, Y x b
  fullZ : ∀ c, ∃ x, Z x c
  coverU : ∀ a, ∃ b, U b a = true
  coverV : ∀ a, ∃ c, V c a = true
  avoidU : ∀ a, ∃ b, U b a = false
  avoidV : ∀ a, ∃ c, V c a = false
  incomparable : ∀ b c,
    (∃ a, U b a = true ∧ V c a = false) ∧
    (∃ a, V c a = true ∧ U b a = false)
  arrivalY : ∀ x r w v, Y x r → U w x = true →
    ∃ a, U r a = true ∧ X w v a
  arrivalZ : ∀ x r w u, Z x r → V w x = true →
    ∃ a, V r a = true ∧ X u w a
  responseY : ∀ b c a x, X b c a → (U b x = true ∨ V c x = true) →
    ∃ r, Y x r ∧ U r a = true
  responseZ : ∀ b c a x, X b c a → (U b x = true ∨ V c x = true) →
    ∃ r, Z x r ∧ V r a = true

namespace Local

variable {A B C : Type} (L : Local A B C)
def UsedU (r : Row A) : Prop := ∃ b, L.U b = r
def UsedV (r : Row A) : Prop := ∃ c, L.V c = r
def XT (r v : Row A) (a : A) : Prop :=
  ∃ b c, L.U b = r ∧ L.V c = v ∧ L.X b c a
def YT (x : A) (r : Row A) : Prop := ∃ b, L.U b = r ∧ L.Y x b
def ZT (x : A) (r : Row A) : Prop := ∃ c, L.V c = r ∧ L.Z x c

theorem pair_start {r v : Row A} (hr : L.UsedU r) (hv : L.UsedV v) :
    ∃ a, L.XT r v a := by
  obtain ⟨b,hb⟩ := hr; obtain ⟨c,hc⟩ := hv
  obtain ⟨a,ha⟩ := L.startsX b c
  exact ⟨a,b,c,hb,hc,ha⟩

theorem xt_safe {r v : Row A} {a : A} (h : L.XT r v a) :
    L.UsedU r ∧ L.UsedV v ∧ r a = false ∧ v a = false := by
  obtain ⟨b,c,hb,hc,ha⟩ := h
  have hs := L.safeX b c a ha
  exact ⟨⟨b,hb⟩,⟨c,hc⟩,hb ▸ hs.1,hc ▸ hs.2⟩

theorem cross_compatible {r v : Row A} (hr : L.UsedU r) (hv : L.UsedV v) :
    (∃ a, r a = true ∧ v a = false) ∧
    (∃ a, v a = true ∧ r a = false) ∧
    (∃ a, r a = false ∧ v a = false) := by
  obtain ⟨b,rfl⟩ := hr; obtain ⟨c,rfl⟩ := hv
  obtain ⟨a,h⟩ := L.startsX b c
  exact ⟨(L.incomparable b c).1,(L.incomparable b c).2,⟨a,L.safeX b c a h⟩⟩

theorem full_typeY {r : Row A} (h : L.UsedU r) : ∃ x, L.YT x r := by
  obtain ⟨b,hb⟩ := h; obtain ⟨x,hx⟩ := L.fullY b
  exact ⟨x,b,hb,hx⟩

theorem full_typeZ {r : Row A} (h : L.UsedV r) : ∃ x, L.ZT x r := by
  obtain ⟨c,hc⟩ := h; obtain ⟨x,hx⟩ := L.fullZ c
  exact ⟨x,c,hc,hx⟩

theorem yt_safe {x : A} {r : Row A} (h : L.YT x r) : L.UsedU r ∧ r x = false := by
  obtain ⟨b,hb,hy⟩ := h
  exact ⟨⟨b,hb⟩,hb ▸ L.safeY x b hy⟩

theorem zt_safe {x : A} {r : Row A} (h : L.ZT x r) : L.UsedV r ∧ r x = false := by
  obtain ⟨c,hc,hz⟩ := h
  exact ⟨⟨c,hc⟩,hc ▸ L.safeZ x c hz⟩

-- This is the universal residual gate T[w,S] with S = r\w; it
-- quantifies over each selected *type*, with no multiplicity premise.
theorem arrival_typeY {x : A} {r w v : Row A}
    (hy : L.YT x r) (hw : L.UsedU w) (hv : L.UsedV v) (hx : w x = true) :
    ∃ a, r a = true ∧ w a = false ∧ v a = false ∧ L.XT w v a := by
  obtain ⟨b,hb,hy⟩ := hy; obtain ⟨b',hb'⟩ := hw; obtain ⟨c,hc⟩ := hv
  have he : L.U b' x = true := by rw [hb']; exact hx
  obtain ⟨a,ha,hl⟩ := L.arrivalY x b b' c hy he
  have hs := L.safeX b' c a hl
  exact ⟨a,hb ▸ ha,hb' ▸ hs.1,hc ▸ hs.2,b',c,hb',hc,hl⟩

theorem arrival_typeZ {x : A} {r w u : Row A}
    (hz : L.ZT x r) (hw : L.UsedV w) (hu : L.UsedU u) (hx : w x = true) :
    ∃ a, r a = true ∧ w a = false ∧ u a = false ∧ L.XT u w a := by
  obtain ⟨c,hc,hz⟩ := hz; obtain ⟨c',hc'⟩ := hw; obtain ⟨b,hb⟩ := hu
  have he : L.V c' x = true := by rw [hc']; exact hx
  obtain ⟨a,ha,hl⟩ := L.arrivalZ x c c' b hz he
  have hs := L.safeX b c' a hl
  exact ⟨a,hc ▸ ha,hc' ▸ hs.2,hb ▸ hs.1,b,c',hb,hc',hl⟩

-- Two distinct residual TARGET points, not two distinct row types.
theorem residual_twoY {x : A} {r w : Row A}
    (hy : L.YT x r) (hw : L.UsedU w) (hx : w x = true) :
    ∃ a b, a ≠ b ∧ r a = true ∧ w a = false ∧ r b = true ∧ w b = false := by
  obtain ⟨c,_⟩ := L.coverV x
  obtain ⟨a,ha,haw,_,_⟩ := L.arrival_typeY hy hw (v:=L.V c) ⟨c,rfl⟩ hx
  obtain ⟨c',hc'⟩ := L.coverV a
  obtain ⟨b,hb,hbw,hbv,_⟩ := L.arrival_typeY hy hw (v:=L.V c') ⟨c',rfl⟩ hx
  refine ⟨a,b,?_,ha,haw,hb,hbw⟩
  intro h; rw [← h,hc'] at hbv; contradiction

theorem residual_twoZ {x : A} {r w : Row A}
    (hz : L.ZT x r) (hw : L.UsedV w) (hx : w x = true) :
    ∃ a b, a ≠ b ∧ r a = true ∧ w a = false ∧ r b = true ∧ w b = false := by
  obtain ⟨c,_⟩ := L.coverU x
  obtain ⟨a,ha,haw,_,_⟩ := L.arrival_typeZ hz hw (u:=L.U c) ⟨c,rfl⟩ hx
  obtain ⟨c',hc'⟩ := L.coverU a
  obtain ⟨b,hb,hbw,hbv,_⟩ := L.arrival_typeZ hz hw (u:=L.U c') ⟨c',rfl⟩ hx
  refine ⟨a,b,?_,ha,haw,hb,hbw⟩
  intro h; rw [← h,hc'] at hbv; contradiction

theorem response_types {r v : Row A} {a x : A} (h : L.XT r v a)
    (hx : r x = true ∨ v x = true) :
    (∃ s, L.YT x s ∧ s a = true) ∧ (∃ s, L.ZT x s ∧ s a = true) := by
  obtain ⟨b,c,hb,hc,hl⟩ := h
  have h' : L.U b x = true ∨ L.V c x = true := by rw [hb,hc]; exact hx
  obtain ⟨u,hu,hua⟩ := L.responseY b c a x hl h'
  obtain ⟨w,hw,hwa⟩ := L.responseZ b c a x hl h'
  exact ⟨⟨L.U u,⟨u,rfl,hu⟩,hua⟩,⟨L.V w,⟨w,rfl,hw⟩,hwa⟩⟩

theorem target_witnesses (a : A) :
    (∃ r v, L.XT r v a) ∧ (∃ r, L.YT a r) ∧ (∃ r, L.ZT a r) ∧
    (∃ r, L.UsedU r ∧ r a = true) ∧ (∃ r, L.UsedU r ∧ r a = false) ∧
    (∃ r, L.UsedV r ∧ r a = true) ∧ (∃ r, L.UsedV r ∧ r a = false) := by
  obtain ⟨b,c,h⟩ := L.fullX a
  obtain ⟨b',hy⟩ := L.startsY a
  obtain ⟨c',hz⟩ := L.startsZ a
  obtain ⟨u,hu⟩ := L.coverU a; obtain ⟨u',hu'⟩ := L.avoidU a
  obtain ⟨v,hv⟩ := L.coverV a; obtain ⟨v',hv'⟩ := L.avoidV a
  exact ⟨⟨L.U b,L.V c,b,c,rfl,rfl,h⟩,⟨L.U b',b',rfl,hy⟩,⟨L.V c',c',rfl,hz⟩,
    ⟨L.U u,⟨u,rfl⟩,hu⟩,⟨L.U u',⟨u',rfl⟩,hu'⟩,
    ⟨L.V v,⟨v,rfl⟩,hv⟩,⟨L.V v',⟨v',rfl⟩,hv'⟩⟩

#print axioms pair_start
#print axioms xt_safe
#print axioms cross_compatible
#print axioms full_typeY
#print axioms full_typeZ
#print axioms yt_safe
#print axioms zt_safe
#print axioms arrival_typeY
#print axioms arrival_typeZ
#print axioms residual_twoY
#print axioms residual_twoZ
#print axioms response_types
#print axioms target_witnesses
end Local
end MaskSupport38
