import Medico41

namespace Medico41
namespace RootMetric
variable {V : Type} (G : RootMetric V)

/-- The actual metric interval closure defining graph convexity. -/
def Convex (S : V → Prop) : Prop :=
  ∀ x y z, S x → S y → G.d x z + G.d z y = G.d x y → S z

/-- A nearest vertex to the medico root in a convex subset lies on a root
    geodesic to every vertex of that subset. -/
theorem nearest_root_interval {S : V → Prop} (hc : G.Convex S)
    {p : V} (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) :
    ∀ x, S x → G.d G.o p + G.d p x = G.d G.o x := by
  intro x hx
  obtain ⟨m, hm, _⟩ := G.medico p x
  have hmS := hc p x m hp hx hm.2.2
  have hmheight := hmin m hmS
  unfold RootMetric.h at hmheight
  have hzero : G.d m p = 0 := by have := hm.1; omega
  have e := G.zero m p hzero
  subst m
  exact hm.2.1

/-- The original root median belongs to the convex set and is also the
    unique median for its nearest vertex, with no modularity assumption. -/
theorem convex_medico_of_min {S : V → Prop} (hc : G.Convex S)
    {p : V} (hp : S p) (hmin : ∀ x, S x → G.h p ≤ G.h x) :
    ∀ x y, S x → S y →
      ∃ m, S m ∧ Median G.d p x y m ∧
        ∀ z, S z → Median G.d p x y z → z = m := by
  intro x y hx hy
  obtain ⟨m, hm, hu⟩ := G.medico x y
  have hmS := hc x y m hx hy hm.2.2
  have hpx := G.nearest_root_interval hc hp hmin x hx
  have hpy := G.nearest_root_interval hc hp hmin y hy
  have hpm := G.nearest_root_interval hc hp hmin m hmS
  refine ⟨m,hmS,⟨by have := hm.1; omega, by have := hm.2.1; omega,hm.2.2⟩,?_⟩
  intro z hz hzm
  have hpz := G.nearest_root_interval hc hp hmin z hz
  apply hu
  exact ⟨by have := hzm.1; omega,by have := hzm.2.1; omega,hzm.2.2⟩

/-- Finite nonempty convex subsets inherit a medico vertex. A graph's
    induced convex subgraph has the restricted metric, so this is precisely
    the hereditary 1-median conclusion. -/
theorem convex_medico (E : Enumerated V) (S : V → Prop) (hc : G.Convex S)
    (hne : ∃ x, S x) : ∃ p, S p ∧ ∀ x y, S x → S y →
      ∃ m, S m ∧ Median G.d p x y m ∧
        ∀ z, S z → Median G.d p x y z → z = m := by
  classical
  let l := E.vertices.filter (fun x => decide (S x))
  have hl : ∀ x, x ∈ l ↔ S x := by intro x; simp [l,E.complete x]
  obtain ⟨x,hx⟩ := hne
  have hln : l ≠ [] := List.length_pos_iff.mp (length_pos_of_mem ((hl x).mpr hx))
  cases hm : (l.map G.h).min? with
  | none =>
    have he := List.min?_eq_none_iff.mp hm
    have hz : l.length = 0 := by simpa only [List.length_map,List.length_nil] using congrArg List.length he
    exact False.elim (hln (List.length_eq_zero_iff.mp hz))
  | some n =>
    have hh := List.min?_eq_some_iff.mp hm
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hh.1
    have hpS := (hl p).mp hp
    refine ⟨p,hpS,G.convex_medico_of_min hc hpS ?_⟩
    intro y hy
    rw [he]
    exact hh.2 (G.h y) (List.mem_map.mpr ⟨y,(hl y).mpr hy,rfl⟩)

end RootMetric
#print axioms RootMetric.nearest_root_interval
#print axioms RootMetric.convex_medico_of_min
#print axioms RootMetric.convex_medico
end Medico41
