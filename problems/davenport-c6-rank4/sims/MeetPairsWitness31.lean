import MeetPairsBadJoin31
set_option autoImplicit false
namespace DavenportExact42
open MeetPairs79

theorem good_length13_join_witness (l : List MeetPairs79.V)
    (forbidden : List MeetPairs79.V) (hlen : l.length = 13)
    (hgood : MeetPairs79.Good l (fun y => y ∈ forbidden))
    (hzero : MeetPairs79.zero ∉ forbidden) :
    ∃ x y, x = MeetPairs79.total (l.take 6) ∧
      y = MeetPairs79.total (l.drop 6) ∧
      MeetPairs79.add x y = MeetPairs79.total l ∧
      ¬ bitsetIntersects (badCodeBitset forbidden x)
        (codeSumsBitset (l.drop 6)) := by
  let left := l.take 6
  let right := l.drop 6
  have hl : left ≠ [] := by
    intro h
    have hz : left.length = 0 := by simp [h]
    have hlenLeft : left.length = 6 := by simp [left, List.length_take, hlen]
    omega
  have hr : right ≠ [] := by
    intro h
    have hz : right.length = 0 := by simp [h]
    have hlenRight : right.length = 7 := by simp [right, List.length_drop, hlen]
    omega
  have hsplit : left ++ right = l := by
    exact (MeetPairs79.split_sizes l hlen).2.2
  have htotal : MeetPairs79.total (left ++ right) = MeetPairs79.total l := by
    rw [hsplit]
  have hF0 : ¬ (fun y : MeetPairs79.V => y ∈ forbidden) MeetPairs79.zero := hzero
  have hgood' : MeetPairs79.Good (left ++ right) (fun y => y ∈ forbidden) := by
    simpa [hsplit] using hgood
  have hhalves := MeetPairs79.full_to_halves left right
    (fun y => y ∈ forbidden) (MeetPairs79.total l) hl hr htotal hgood' hF0
  have hCross := hhalves.2.2
  have hNo := (crossGood_iff_disjoint_badBitsets left right forbidden).1 hCross
  have hsum : MeetPairs79.add (MeetPairs79.total left) (MeetPairs79.total right) =
      MeetPairs79.total l := (MeetPairs79.total_append left right).symm.trans htotal
  exact ⟨MeetPairs79.total left, MeetPairs79.total right, rfl, rfl, hsum,
    hNo (MeetPairs79.total left) (MeetPairs79.total_mem_sums left)⟩

#print axioms good_length13_join_witness
end DavenportExact42
