import PaletteObstructions38
import Lean

namespace PaletteDegreeCollision38
open PaletteGraphModel38 PaletteFinite38 PaletteObstructions38

-- Degree in a finite, duplicate-free vertex list, relative to a simple
-- symmetric adjacency relation. This is the underlying eligible graph.
noncomputable def degree {V : Type} (L : List V) (E : V→V→Prop) (x : V) : Nat := by
  classical
  exact L.countP (fun y => decide (E x y))

theorem filter_length_add_complement {α : Type} (L : List α) (p : α→Bool) :
    (L.filter p).length+(L.filter (fun x => !p x)).length=L.length := by
  induction L with
  | nil => simp
  | cons x L ih => cases h : p x <;> simp [h] <;> omega

theorem degree_add_nonNeighbors {V : Type} (L : List V) (E : V→V→Prop) (x : V) :
    degree L E x+degree L (fun x y => ¬ E x y) x=L.length := by
  classical
  unfold degree
  simp only [List.countP_eq_length_filter]
  simpa only [decide_not] using filter_length_add_complement L (fun y => decide (E x y))

theorem degree_zero_iff {V : Type} (L : List V) (E : V→V→Prop) (x : V) :
    degree L E x=0 ↔ ∀ y∈L, ¬ E x y := by
  classical
  unfold degree
  rw [List.countP_eq_zero]
  simp

theorem degree_one_lower {V : Type} (L : List V) (E : V→V→Prop) (x y : V)
    (hy : y∈L) (he : E x y) : 1≤degree L E x := by
  classical
  by_cases hz : degree L E x=0
  · exact False.elim ((degree_zero_iff L E x).mp hz y hy he)
  · omega

theorem degree_two_lower {V : Type} (L : List V) (E : V→V→Prop) (x y z : V)
    (hy : y∈L) (hz : z∈L) (hn : y≠z) (ey : E x y) (ez : E x z) : 2≤degree L E x := by
  classical
  let K := L.filter (fun v => decide (E x v))
  have hK : [y,z]⊆K := by
    intro w hw
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw
    rcases hw with rfl|rfl <;> simp [K,hy,hz,ey,ez]
  have hnd : [y,z].Nodup := by simp [hn]
  have h := hnd.length_le_of_subset hK
  change 2≤K.length at h
  unfold degree
  rw [List.countP_eq_length_filter]
  exact h

theorem degree_lt_length {V : Type} (L : List V) (E : V→V→Prop) (x : V)
    (hx : x∈L) (hloop : ¬ E x x) : degree L E x<L.length := by
  have h := degree_add_nonNeighbors L E x
  have hlo := degree_one_lower L (fun x y => ¬E x y) x x hx hloop
  omega

-- A finite simple graph on at least two vertices has a repeated degree.
-- The proof does not assume the graph is connected, or any positive degree.
theorem repeated_degree {V : Type} (L : List V) (E : V→V→Prop)
    (hd : L.Nodup) (hl : 2≤L.length) (hloop : ∀ x∈L, ¬ E x x)
    (hs : ∀ x∈L, ∀ y∈L, E x y ↔ E y x) :
    ∃ x∈L, ∃ y∈L, x≠y ∧ degree L E x=degree L E y := by
  classical
  by_cases he : ∃ x∈L, ∃ y∈L, x≠y ∧ degree L E x=degree L E y
  · exact he
  · have hinj : ∀ x∈L, ∀ y∈L, degree L E x=degree L E y → x=y := by
      intro x hx y hy heq
      by_cases h : x=y
      · exact h
      · exact False.elim (he ⟨x,hx,y,hy,h,heq⟩)
    have hbound : ∀ x∈L, degree L E x<L.length := fun x hx => degree_lt_length L E x hx (hloop x hx)
    have hzero : ∃ x∈L, degree L E x=0 := by
      by_cases h : ∃ x∈L, degree L E x=0
      · exact h
      · let f := fun x => degree L E x-1
        have hpos : ∀ x∈L, 0<degree L E x := by
          intro x hx
          by_cases h' : degree L E x=0
          · exact False.elim (h ⟨x,hx,h'⟩)
          · omega
        have hnd : (L.map f).Nodup := nodup_map_on _ _ hd (by
          intro x hx y hy hh
          have hx' := hpos x hx
          have hy' := hpos y hy
          change degree L E x-1=degree L E y-1 at hh
          exact hinj x hx y hy (by omega))
        have hsub : L.map f ⊆ List.range (L.length-1) := by
          intro a ha
          obtain ⟨x,hx,heq⟩ := List.mem_map.mp ha
          rw [←heq,List.mem_range]
          have hb := hbound x hx
          change degree L E x-1<L.length-1
          omega
        have hc := hnd.length_le_of_subset hsub
        simp only [List.length_map,List.length_range] at hc
        omega
    have hmax : ∃ y∈L, degree L E y=L.length-1 := by
      by_cases h : ∃ y∈L, degree L E y=L.length-1
      · exact h
      · have hnd : (L.map (degree L E)).Nodup := nodup_map_on _ _ hd hinj
        have hsub : L.map (degree L E) ⊆ List.range (L.length-1) := by
          intro a ha
          obtain ⟨x,hx,heq⟩ := List.mem_map.mp ha
          rw [←heq,List.mem_range]
          have hb := hbound x hx
          have hn : degree L E x≠L.length-1 := fun hh => h ⟨x,hx,hh⟩
          omega
        have hc := hnd.length_le_of_subset hsub
        simp only [List.length_map,List.length_range] at hc
        omega
    obtain ⟨x,hx,hx0⟩ := hzero
    obtain ⟨y,hy,hymax⟩ := hmax
    have hxy : x≠y := by intro h; rw [h,hymax] at hx0; omega
    have hnot : ¬ E y x := fun h => (degree_zero_iff L E x).mp hx0 y hy ((hs y hy x hx).mp h)
    have hlo := degree_two_lower L (fun x y => ¬ E x y) y x y hx hy hxy hnot (hloop y hy)
    have hsum := degree_add_nonNeighbors L E y
    omega

#print axioms degree_add_nonNeighbors
#print axioms degree_lt_length
#print axioms repeated_degree
end PaletteDegreeCollision38
