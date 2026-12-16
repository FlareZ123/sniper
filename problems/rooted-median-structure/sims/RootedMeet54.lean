import Std

/-! Independent natural-metric proof.  The segment axiom is supplied by
shortest paths in connected graphs; no graph-library assumption is hidden. -/
namespace RootedMeet54

abbrev Median {V : Type} (d : V → V → Nat) (o x y m : V) : Prop :=
  d o m + d m x = d o x ∧ d o m + d m y = d o y ∧
  d x m + d m y = d x y

structure Rooted (V : Type) where
  d : V → V → Nat
  o : V
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  segment : ∀ x y, x ≠ y → ∃ p, d p y = 1 ∧ d x p + 1 = d x y
  medico : ∀ x y, ∃ m, Median d o x y m ∧ ∀ z, Median d o x y z → z = m

namespace Rooted
variable {V : Type} (G : Rooted V)

def h (x : V) : Nat := G.d G.o x
abbrev Below (x y : V) : Prop := G.h x + G.d x y = G.h y

 theorem below_trans {a b c : V} (hab : G.Below a b) (hbc : G.Below b c) : G.Below a c := by
  have t := G.tri a b c
  have u := G.tri G.o a c
  unfold Below h at *
  omega

 theorem below_antisymm {a b : V} (hab : G.Below a b) (hba : G.Below b a) : a = b := by
  apply G.zero
  unfold Below at *
  omega

 theorem median_rank {x y m : V} (hm : Median G.d G.o x y m) :
    G.d x y + 2 * G.h m = G.h x + G.h y := by
  have s := G.symm x m
  unfold h
  rcases hm with ⟨a,b,c⟩
  omega

 theorem unique {x y m n : V} (hm : Median G.d G.o x y m) (hn : Median G.d G.o x y n) : m = n := by
  obtain ⟨p,_,u⟩ := G.medico x y
  exact (u m hm).trans (u n hn).symm

 theorem common_lower_bound {x y z m : V} (hx : G.Below z x) (hy : G.Below z y)
    (hm : Median G.d G.o x y m) : G.h z ≤ G.h m := by
  have s := G.symm x z
  have t := G.tri x z y
  have r := G.median_rank hm
  unfold Below at hx hy
  omega

 theorem max_lower_is_median {x y z m : V} (hx : G.Below z x) (hy : G.Below z y)
    (hm : Median G.d G.o x y m) (he : G.h z = G.h m) : z = m := by
  apply G.unique _ hm
  have r := G.median_rank hm
  have s := G.symm x z
  unfold Below h at *
  exact ⟨hx,hy,by omega⟩

/-! The key new local obligation: rooted median is monotone across any
upward edge.  It uses only triangle inequalities and exact root medians. -/
 theorem median_monotone_edge {p q y m n : V}
    (hpq : G.Below p q) (he : G.d p q = 1)
    (hm : Median G.d G.o p y m) (hn : Median G.d G.o q y n) : G.Below m n := by
  have hmp : G.Below m p := hm.1
  have hmy : G.Below m y := hm.2.1
  have hnq : G.Below n q := hn.1
  have hny : G.Below n y := hn.2.1
  have hmq := G.below_trans hmp hpq
  have hle := G.common_lower_bound hmq hmy hn
  have rp := G.median_rank hm
  have rq := G.median_rank hn
  have s := G.symm p q
  have tp := G.tri p q y
  have tq := G.tri q p y
  unfold Below at hpq
  have small : G.h n ≤ G.h m + 1 := by omega
  by_cases eq : G.h m = G.h n
  · have h := G.max_lower_is_median hmq hmy hn eq
    subst n
    unfold Below
    rw [G.self]
    omega
  · have diff : G.h n = G.h m + 1 := by omega
    obtain ⟨a,ha,_⟩ := G.medico p n
    have rap := G.median_rank ha
    have hap : G.Below a p := ha.1
    have han : G.Below a n := ha.2.1
    have hay := G.below_trans han hny
    have ha_bound := G.common_lower_bound hap hay hm
    have sqn := G.symm n q
    have spn := G.symm p n
    have tpn := G.tri p q n
    unfold Below at hnq hap han
    have hheight : G.h a = G.h m := by omega
    have ee := G.max_lower_is_median hap hay hm hheight
    subst a
    exact han

/-! Global meet property.  The segment axiom ensures a step downward along
an arbitrary comparable interval, not just toward the root. -/
 theorem median_monotone {p q y m n : V} (hpq : G.Below p q)
    (hm : Median G.d G.o p y m) (hn : Median G.d G.o q y n) : G.Below m n := by
  let k := G.d p q
  have hk : G.d p q ≤ k := Nat.le_refl _
  clear_value k
  induction k generalizing q n with
  | zero =>
    have hp : p = q := G.zero p q (by omega)
    subst q
    have e := G.unique hm hn
    subst n
    unfold Below
    rw [G.self]
    omega
  | succ k ih =>
    by_cases hne : p = q
    · subst q
      have e := G.unique hm hn
      subst n
      unfold Below
      rw [G.self]
      omega
    · obtain ⟨z,hzq,hpz⟩ := G.segment p q hne
      have t1 := G.tri G.o p z
      have t2 := G.tri G.o z q
      unfold Below h at *
      have hpz' : G.Below p z := by unfold Below h; omega
      have hzq' : G.Below z q := by unfold Below h; omega
      obtain ⟨b,hb,_⟩ := G.medico z y
      exact G.below_trans (ih hpz' hb (by omega)) (G.median_monotone_edge hzq' hzq hb hn)

 theorem median_glb {x y m : V} (hm : Median G.d G.o x y m) :
    G.Below m x ∧ G.Below m y ∧ ∀ z, G.Below z x → G.Below z y → G.Below z m := by
  refine ⟨hm.1, hm.2.1, ?_⟩
  intro z hx hy
  have hz : Median G.d G.o z y z := by
    refine ⟨?_, hy, ?_⟩ <;> rw [G.self] <;> omega
  exact G.median_monotone hx hz hm


 theorem principal_intersection {x y m z : V} (hm : Median G.d G.o x y m) :
    G.Below z m ↔ G.Below z x ∧ G.Below z y := by
  obtain ⟨hx,hy,hglb⟩ := G.median_glb hm
  exact ⟨fun hz => ⟨G.below_trans hz hx,G.below_trans hz hy⟩,fun hz => hglb z hz.1 hz.2⟩

 theorem principal_gate {x y p : V} (hp : Median G.d G.o x y p) :
    G.Below p y ∧ ∀ z, G.Below z y → G.d x p + G.d p z = G.d x z := by
  refine ⟨hp.2.1,?_⟩
  intro z hz
  obtain ⟨a,ha,_⟩ := G.medico x z
  obtain ⟨b,hb,_⟩ := G.medico p z
  obtain ⟨ax,az,_⟩ := G.median_glb ha
  obtain ⟨bp,bz,_⟩ := G.median_glb hb
  have ap := (G.principal_intersection hp).mpr ⟨ax,G.below_trans az hz⟩
  have ab := (G.median_glb hb).2.2 a ap az
  have ba := (G.median_glb ha).2.2 b (G.below_trans bp hp.1) bz
  have e := G.below_antisymm ab ba
  subst b
  have ra := G.median_rank ha
  have rb := G.median_rank hb
  have px := hp.1
  have sx := G.symm x p
  unfold h at *
  omega

 theorem principal_convex {y x z w : V} (hx : G.Below x y) (hz : G.Below z y)
    (hw : G.d x w + G.d w z = G.d x z) : G.Below w y := by
  obtain ⟨p,hp,_⟩ := G.medico w y
  obtain ⟨py,hgate⟩ := G.principal_gate hp
  have gx := hgate x hx
  have gz := hgate z hz
  have sx := G.symm x w
  have sp := G.symm x p
  have tri := G.tri x p z
  have e := G.zero w p (by omega)
  subst w
  exact py

 theorem interval_above_meet {x y z m : V} (hm : Median G.d G.o x y m)
    (hz : G.d x z + G.d z y = G.d x y) : G.Below m z := by
  obtain ⟨a,ha,_⟩ := G.medico x z
  obtain ⟨b,hb,_⟩ := G.medico y z
  obtain ⟨c,hc,_⟩ := G.medico a b
  obtain ⟨ax,az,_⟩ := G.median_glb ha
  obtain ⟨byy,bz,_⟩ := G.median_glb hb
  obtain ⟨ca,cb,_⟩ := G.median_glb hc
  have cm := (G.median_glb hm).2.2 c (G.below_trans ca ax) (G.below_trans cb byy)
  have cz := G.below_trans ca az
  have ra := G.median_rank ha
  have rb := G.median_rank hb
  have rc := G.median_rank hc
  have rm := G.median_rank hm
  have t := G.tri a z b
  have szb := G.symm z b
  have szy := G.symm z y
  unfold Below at az bz cm
  have eq : c = m := G.zero c m (by omega)
  subst c
  exact cz

 theorem filter_convex {p x y z : V} (px : G.Below p x) (py : G.Below p y)
    (hz : G.d x z + G.d z y = G.d x y) : G.Below p z := by
  obtain ⟨m,hm,_⟩ := G.medico x y
  exact G.below_trans ((G.median_glb hm).2.2 p px py) (G.interval_above_meet hm hz)

/-! A useful independent generalization of convex inheritance: any subset
closed under original rooted medians has a unique least member, if it has
one of minimum height.  Convexity supplies closure, and isometry supplies
identification with its intrinsic graph distances. -/
 def MedClosed (S : V → Prop) : Prop := ∀ x y m, S x → S y → Median G.d G.o x y m → S m

 theorem least_of_min {S : V → Prop} (hc : G.MedClosed S) {p : V}
    (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) : ∀ x, S x → G.Below p x := by
  intro x hx
  obtain ⟨m,hm,_⟩ := G.medico p x
  have hms := hc p x m hp hx hm
  have h := hmin m hms
  have eq : m = p := by
    apply G.zero
    have hp' : G.Below m p := hm.1
    unfold Below at hp'
    omega
  subst m
  exact hm.2.1

 theorem inherited_median {S : V → Prop} (hc : G.MedClosed S) {p : V}
    (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) :
    ∀ x y, S x → S y → ∃ m, S m ∧ Median G.d p x y m ∧
      ∀ z, S z → Median G.d p x y z → z = m := by
  intro x y hx hy
  obtain ⟨m,hm,hu⟩ := G.medico x y
  have hs := hc x y m hx hy hm
  have px := G.least_of_min hc hp hmin x hx
  have py := G.least_of_min hc hp hmin y hy
  have pm := G.least_of_min hc hp hmin m hs
  unfold Below h at px py pm
  refine ⟨m,hs,⟨by have := hm.1; omega,by have := hm.2.1; omega,hm.2.2⟩,?_⟩
  intro z hz hzm
  have pz := G.least_of_min hc hp hmin z hz
  unfold Below h at pz
  apply hu
  exact ⟨by have := hzm.1; omega,by have := hzm.2.1; omega,hzm.2.2⟩

 theorem convex_implies_closed {S : V → Prop}
    (hc : ∀ x y z, S x → S y → G.d x z + G.d z y = G.d x y → S z) : G.MedClosed S := by
  intro x y m hx hy hm
  exact hc x y m hx hy hm.2.2

end Rooted
#print axioms Rooted.median_monotone_edge
#print axioms Rooted.median_monotone
#print axioms Rooted.median_glb
#print axioms Rooted.principal_intersection
#print axioms Rooted.principal_gate
#print axioms Rooted.principal_convex
#print axioms Rooted.interval_above_meet
#print axioms Rooted.filter_convex
#print axioms Rooted.least_of_min
#print axioms Rooted.inherited_median
#print axioms Rooted.convex_implies_closed
end RootedMeet54
