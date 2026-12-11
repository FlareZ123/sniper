import Exclusive42Agent8

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Exclusive42Agent8

def contained (e : Edge) (i : Nat) : Bool := edgeV e &&& tripleV i == edgeV e

def emptyTriples (h : Host) : List Nat := (List.range 56).filter (fun i => h.all (fun e => !contained e i))

theorem empty_bound (h : Host) (f : Edge → Edge) (hn : h.Nodup)
    (ha : Active h f) (hav : Avoids h f) :
    4 * h.length + (emptyTriples h).length ≤ 56 := by
  let ms := h.flatMap (fun e => marked e (f e))
  have hempty : (emptyTriples h).Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hdis : ∀ a ∈ ms, ∀ b ∈ emptyTriples h, a ≠ b := by
    intro a ham b hb heq
    subst b
    obtain ⟨e, he, hi⟩ := List.mem_flatMap.mp ham
    have hb' := List.all_eq_true.mp (List.mem_filter.mp hb).2 e he
    have hc : contained e a = true := by
      have := (List.mem_filter.mp hi).2
      simp [literalBad] at this
      simpa [contained] using this.1
    simp [hc] at hb'
  have hn' : (ms ++ emptyTriples h).Nodup := List.nodup_append.mpr ⟨marks_nodup h f hn hav, hempty, hdis⟩
  have hsub : ms ++ emptyTriples h ⊆ List.range 56 := by
    intro i hi
    rcases List.mem_append.mp hi with hi | hi
    · exact marks_subset h f hi
    · exact (List.mem_filter.mp hi).1
  have hlen := List.Nodup.length_le_of_subset hn' hsub
  rw [List.length_append, List.length_range, marks_length h f ha] at hlen
  exact hlen

theorem avoids_of_masks {h : Host} {f : Edge → Edge}
    (hc : ∀ e ∈ h, ∀ k ∈ h, e ≠ k → badMask e (f e) &&& badMask k (f k) = 0) : Avoids h f := by
  intro e he k hk hne i hi hbad
  have hb := congrArg (fun m : Nat => m.testBit i) (hc e he k hk hne)
  rw [Nat.testBit_and, mask_testBit, mask_testBit, hbad.1, hbad.2] at hb
  simp [hi] at hb

def pMap : List (Edge × Edge) := [(0,13),(1,8),(2,17),(7,19),(8,1),(13,26),(15,6),(21,9),(22,17),(23,26),(24,25),(25,14),(26,20),(27,19)]
def sMap : List (Edge × Edge) := [(0,13),(1,20),(2,9),(3,7),(7,3),(8,16),(9,2),(13,0),(16,8),(20,1),(25,13),(26,16)]

def sourceList (m : List (Edge × Edge)) : Host := m.map Prod.fst

def mapFun (m : List (Edge × Edge)) (e : Edge) : Edge := ((m.find? (fun p => p.1 == e)).map Prod.snd).getD e

theorem p_witness : (sourceList pMap).length = 14 ∧ (sourceList pMap).Nodup ∧
    Active (sourceList pMap) (mapFun pMap) ∧ Avoids (sourceList pMap) (mapFun pMap) := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · unfold Active; decide
  · apply avoids_of_masks; decide

theorem s_witness : (sourceList sMap).length = 12 ∧ (sourceList sMap).Nodup ∧
    Active (sourceList sMap) (mapFun sMap) ∧ Closed (sourceList sMap) (mapFun sMap) ∧
    Avoids (sourceList sMap) (mapFun sMap) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_⟩
  · unfold Active; decide
  · unfold Closed; decide
  · apply avoids_of_masks; decide

end Exclusive42Agent8
#print axioms Exclusive42Agent8.empty_bound
#print axioms Exclusive42Agent8.p_witness
#print axioms Exclusive42Agent8.s_witness
