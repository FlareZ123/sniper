import Lean

namespace AffineCensus18

-- The energy bounds with two singleton difference classes force a triple
-- equal-sum class at nine and ten points.
theorem nine_seed (p e s : Int)
    (h1 : 74 - 3*p ≤ e) (h2 : 114 - 6*p ≤ e)
    (h3 : e ≤ 2*(45-s)) (hm : 2*p+2 ≤ s) : False := by omega

theorem ten_planar_seed (p e s : Int)
    (h1 : 92 - 3*p ≤ e) (h2 : 141 - 6*p ≤ e)
    (h3 : e ≤ 2*(55-s)) (hm : 2*p+2 ≤ s) : False := by omega

-- New: one singleton (always present in a torsion-free integer pattern)
-- already forces the same symmetric six-point seed for EVERY ten-point MSTD set.
theorem ten_all_seed (p e s : Int)
    (h1 : 91 - 3*p ≤ e) (h2 : 138 - 6*p ≤ e)
    (h3 : e ≤ 2*(55-s)) (hm : 2*p+2 ≤ s) : False := by omega

-- The exceptional nine-point no-triple case has fully constrained energy.
theorem nine_exception (p e s : Int)
    (h1 : 73 - 3*p ≤ e) (h2 : 111 - 6*p ≤ e)
    (h3 : e ≤ 2*(45-s)) (hm : 2*p+2 ≤ s) : p=13 ∧ e=34 ∧ s=28 := by omega

def outside {α : Type} [DecidableEq α] (s u : List α) : List α :=
  s.filter (fun x => decide (x ∉ u))

theorem mem_outside {α : Type} [DecidableEq α] {s u : List α} {x : α} :
    x ∈ outside s u ↔ x ∈ s ∧ x ∉ u := by
  simp [outside]

-- If the sumset maps onto the new sumset and the common part U maps into U',
-- no new uncovered sum can come from an old covered sum.
theorem image_uncovered {α β : Type} [DecidableEq α] [DecidableEq β]
    (f : α → β) (s u : List α) (s' u' : List β)
    (hu : ∀ x ∈ u, f x ∈ u')
    (hs : ∀ y ∈ s', ∃ x ∈ s, f x = y) :
    outside s' u' ⊆ (outside s u).map f := by
  intro y hy
  have hy' := mem_outside.mp hy
  obtain ⟨x, hx, hxy⟩ := hs y hy'.1
  have hn : x ∉ u := by
    intro hxu
    have h := hu x hxu
    rw [hxy] at h
    exact hy'.2 h
  exact List.mem_map.mpr ⟨x, mem_outside.mpr ⟨hx, hn⟩, hxy⟩

-- The complete branching lemma: if e selected old uncovered differences
-- survive injectively outside U', the quotient CANNOT be MSTD.
theorem no_merge_no_gain {α β : Type} [DecidableEq α] [DecidableEq β]
    (f : α → β) (s u k : List α) (s' d' u' : List β)
    (hu : ∀ x ∈ u, f x ∈ u')
    (hs : ∀ y ∈ s', ∃ x ∈ s, f x = y)
    (hne : (outside s' u').Nodup)
    (hk : k.length = (outside s u).length)
    (hi : (k.map f).Nodup)
    (hkd : ∀ x ∈ k, f x ∈ d')
    (hku : ∀ x ∈ k, f x ∉ u') :
    (outside s' u').length ≤ (outside d' u').length := by
  have hleft := hne.length_le_of_subset (image_uncovered f s u s' u' hu hs)
  have hsub : k.map f ⊆ outside d' u' := by
    intro y hy
    obtain ⟨x, hx, hxy⟩ := List.mem_map.mp hy
    subst y
    exact mem_outside.mpr ⟨hkd x hx, hku x hx⟩
  have hright := hi.length_le_of_subset hsub
  simp only [List.length_map] at hleft hright
  omega

-- Exact 11-point family at the level of its two-dimensional coordinates.
def P11 : List (Int × Int) := [(0,0),(2,0),(4,0),(0,1),(1,1),(2,1),(6,1),(7,1),(3,2),(5,2),(7,2)]
def pairSums (a : List (Int × Int)) := (a.flatMap (fun x => a.map (fun y => (x.1+y.1,x.2+y.2)))).eraseDups
def pairDiffs (a : List (Int × Int)) := (a.flatMap (fun x => a.map (fun y => (x.1-y.1,x.2-y.2)))).eraseDups
theorem witness11 : P11.eraseDups.length = 11 ∧ (pairSums P11).length = 48 ∧ (pairDiffs P11).length = 47 := by decide

-- No-carry projection: bounded horizontal discrepancies cannot cancel a
-- nonzero integral vertical discrepancy once M exceeds that bound.
theorem noCarry (M x y : Int) (hM : 14 < M) (hx : -14 ≤ x ∧ x ≤ 14)
    (h : x + M*y = 0) : x=0 ∧ y=0 := by
  by_cases hz : y=0
  · subst y; simp_all
  by_cases hy : y < 0
  · have hh : M*y ≤ -M := by
      calc M*y ≤ M*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
           _ = -M := by simp
    omega
  · have hh : M ≤ M*y := by
      calc M = M*1 := by simp
           _ ≤ M*y := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega

#print axioms nine_seed
#print axioms ten_planar_seed
#print axioms ten_all_seed
#print axioms nine_exception
#print axioms image_uncovered
#print axioms no_merge_no_gain
#print axioms witness11
#print axioms noCarry
end AffineCensus18
