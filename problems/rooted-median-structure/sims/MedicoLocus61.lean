import Std

namespace MedicoLocus61

/- The following Boolean identity is pointwise on any cube, finite or not. -/
def bm (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def cm {I : Type} (a b c : I → Bool) : I → Bool := fun i => bm (a i) (b i) (c i)

def Root {I : Type} (F : (I → Bool) → Prop) (r : I → Bool) : Prop :=
  F r ∧ ∀ x y, F x → F y → F (cm r x y)

theorem absorption (p q r x y : Bool) :
    bm (bm p q r) x y = bm p (bm q x y) (bm r x y) := by
  cases p <;> cases q <;> cases r <;> cases x <;> cases y <;> rfl

theorem root_majority_closed {I : Type} {F : (I → Bool) → Prop}
    {p q r : I → Bool} (hp : Root F p) (hq : Root F q) (hr : Root F r) :
    Root F (cm p q r) := by
  constructor
  · exact hp.2 q r hq.1 hr.1
  · intro x y hx hy
    have H := hp.2 (cm q x y) (cm r x y) (hq.2 x y hx hy) (hr.2 x y hx hy)
    have he : cm (cm p q r) x y = cm p (cm q x y) (cm r x y) := by
      funext i
      exact absorption (p i) (q i) (r i) (x i) (y i)
    rw [he]
    exact H

/- Integer metric interface: the proof uses actual interval equations. -/
def Median {V : Type} (d : V → V → Nat) (o x y m : V) : Prop :=
  d o m + d m x = d o x ∧ d o m + d m y = d o y ∧ d x m + d m y = d x y

structure RootMetric (V : Type) where
  d : V → V → Nat
  o : V
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  medico : ∀ x y, ∃ m, Median d o x y m ∧ ∀ z, Median d o x y z → z = m

namespace RootMetric
variable {V : Type} (G : RootMetric V)

def h (x : V) : Nat := G.d G.o x

def Lower (u v : V) : Prop := G.d u v = 1 ∧ G.h u + 1 = G.h v

def Convex (S : V → Prop) : Prop := ∀ x y z, S x → S y → G.d x z + G.d z y = G.d x y → S z

def MedianClosed (S : V → Prop) : Prop :=
  ∀ x y m, S x → S y → Median G.d G.o x y m → S m

theorem median_unique {x y u v : V} (hu : Median G.d G.o x y u)
    (hv : Median G.d G.o x y v) : u = v := by
  obtain ⟨m, _, hm⟩ := G.medico x y
  exact (hm u hu).trans (hm v hv).symm

theorem lower_unique {x y u v : V} (hne : x ≠ y)
    (hux : G.Lower u x) (huy : G.Lower u y)
    (hvx : G.Lower v x) (hvy : G.Lower v y) : u = v := by
  unfold Lower h at hux huy hvx hvy
  have hu := G.symm x u
  have hv := G.symm x v
  have htu := G.tri x u y
  have hn0 : G.d x y ≠ 0 := fun h0 => hne (G.zero x y h0)
  have hn1 : G.d x y ≠ 1 := by
    intro h1
    obtain ⟨m, hm, _⟩ := G.medico x y
    unfold Median at hm
    rcases (by omega : G.d x m = 0 ∨ G.d m y = 0) with h0 | h0
    · have e := G.zero x m h0
      subst m
      have hx := G.self x
      omega
    · have e := G.zero m y h0
      subst m
      have hy := G.self y
      have hxy := G.symm y x
      omega
  have hd : G.d x y = 2 := by omega
  apply G.median_unique (x:=x) (y:=y)
  · unfold Median; omega
  · unfold Median; omega

theorem upper_unique {x y u v : V} (hne : x ≠ y)
    (hxu : G.Lower x u) (hyu : G.Lower y u)
    (hxv : G.Lower x v) (hyv : G.Lower y v) : u = v := by
  classical
  by_cases h : u = v
  · exact h
  · exact False.elim (hne (G.lower_unique h hxu hxv hyu hyv))

theorem edge_levels {x y : V} (he : G.d x y = 1) : G.Lower x y ∨ G.Lower y x := by
  obtain ⟨m, hm, _⟩ := G.medico x y
  unfold Median at hm
  rcases (by omega : G.d x m = 0 ∨ G.d m y = 0) with h0 | h0
  · have e := G.zero x m h0
    subst m
    left
    unfold Lower h
    omega
  · have e := G.zero m y h0
    subst m
    right
    unfold Lower h
    have hs := G.symm x y
    omega

/- A pair of middle vertices between fixed poles has exactly those common
   neighbors. No finite cardinality or K2,4-freeness hypothesis occurs. -/
theorem middle_common_only {u v x y z : V} (hne : x ≠ y)
    (hux : G.Lower u x) (huy : G.Lower u y)
    (hxv : G.Lower x v) (hyv : G.Lower y v)
    (hxz : G.d x z = 1) (hyz : G.d y z = 1) : z = u ∨ z = v := by
  rcases G.edge_levels hxz with hx | hx <;> rcases G.edge_levels hyz with hy | hy
  · exact Or.inr (G.upper_unique hne hxv hyv hx hy).symm
  · unfold Lower h at hx hy hux huy; omega
  · unfold Lower h at hx hy hux huy; omega
  · exact Or.inl (G.lower_unique hne hux huy hx hy).symm

/- The actual convex-closure conclusion for two poles at distance two. -/
def PoleInterval (u v : V) (w : V) : Prop := w = u ∨ w = v ∨ (G.d u w = 1 ∧ G.d w v = 1)

theorem pole_interval_convex {u v : V} (hd : G.d u v = 2)
    (hh : G.h u + 2 = G.h v) : G.Convex (G.PoleInterval u v) := by
  intro x y z hx hy hz
  classical
  have midlevels : ∀ w, G.d u w = 1 → G.d w v = 1 → G.Lower u w ∧ G.Lower w v := by
    intro w hu hv
    rcases G.edge_levels hu with hu' | hu' <;> rcases G.edge_levels hv with hv' | hv'
    · exact ⟨hu',hv'⟩
    · unfold Lower h at hu' hv'; unfold h at hh; omega
    · unfold Lower h at hu' hv'; unfold h at hh; omega
    · unfold Lower h at hu' hv'; unfold h at hh; omega
  by_cases ex : z = x
  · exact ex.symm ▸ hx
  by_cases ey : z = y
  · exact ey.symm ▸ hy
  have hxz : 0 < G.d x z := by
    apply Nat.pos_of_ne_zero
    intro e
    exact ex (G.zero x z e).symm
  have hzy : 0 < G.d z y := by
    apply Nat.pos_of_ne_zero
    intro e
    exact ey (G.zero z y e)
  unfold PoleInterval at hx hy ⊢
  rcases hx with hx | hx | hx <;> rcases hy with hy | hy | hy
  · subst x; subst y; have := G.self u; omega
  · subst x; subst y; exact Or.inr (Or.inr ⟨by omega,by omega⟩)
  · subst x; omega
  · subst x; subst y
    have hs := G.symm v u
    have h1 := G.symm u z
    have h2 := G.symm z v
    exact Or.inr (Or.inr ⟨by omega,by omega⟩)
  · subst x; subst y; have := G.self v; omega
  · subst x; have := G.symm v y; omega
  · subst y; have := G.symm x u; omega
  · subst y; omega
  · have hnx : x ≠ y := by
      intro e; subst y; have := G.self x; omega
    have hs := G.symm u x
    have ht := G.tri x u y
    have hsym := G.symm y z
    have ⟨hux,hxv⟩ := midlevels x hx.1 hx.2
    have ⟨huy,hyv⟩ := midlevels y hy.1 hy.2
    exact (G.middle_common_only hnx hux huy hxv hyv (by omega) (by omega)).elim Or.inl (fun h => Or.inr (Or.inl h))

/- Convexity is stronger than needed: closure under the distinguished
   rooted median alone implies inheritance for a restricted metric. -/
theorem nearest_of_closed {S : V → Prop} (hc : G.MedianClosed S)
    {p : V} (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) :
    ∀ x, S x → G.d G.o p + G.d p x = G.d G.o x := by
  intro x hx
  obtain ⟨m,hm,_⟩ := G.medico p x
  have hmS := hc p x m hp hx hm
  have hmin' := hmin m hmS
  unfold h at hmin'
  have e : m = p := G.zero m p (by have := hm.1; omega)
  subst m
  exact hm.2.1

theorem transfer_of_closed {S : V → Prop} (hc : G.MedianClosed S)
    {p : V} (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) :
    ∀ x y, S x → S y → ∃ m, S m ∧ Median G.d p x y m ∧
      ∀ z, S z → Median G.d p x y z → z = m := by
  intro x y hx hy
  obtain ⟨m,hm,hu⟩ := G.medico x y
  have hmS := hc x y m hx hy hm
  have hpx := G.nearest_of_closed hc hp hmin x hx
  have hpy := G.nearest_of_closed hc hp hmin y hy
  have hpm := G.nearest_of_closed hc hp hmin m hmS
  refine ⟨m,hmS,⟨by have := hm.1; omega, by have := hm.2.1; omega, hm.2.2⟩, ?_⟩
  intro z hz hzm
  have hpz := G.nearest_of_closed hc hp hmin z hz
  apply hu
  exact ⟨by have := hzm.1; omega, by have := hzm.2.1; omega,hzm.2.2⟩

end RootMetric

#print axioms absorption
#print axioms root_majority_closed
#print axioms RootMetric.pole_interval_convex
#print axioms RootMetric.transfer_of_closed
end MedicoLocus61
