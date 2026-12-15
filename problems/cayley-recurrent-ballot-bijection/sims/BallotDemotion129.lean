import Std
namespace BallotDemotion129
def demote (i v x : Nat) : Nat :=
  if x = v then i else if v < x ∧ x ≤ i then x - 1 else x
def promote (i v x : Nat) : Nat :=
  if x = i then v else if v ≤ x ∧ x < i then x + 1 else x
theorem promote_demote_inverse (hvi : v ≤ i) (x : Nat) :
    promote i v (demote i v x) = x := by
  by_cases hv : x = v
  · simp [demote, promote, hv]
  · by_cases hr : v < x ∧ x ≤ i
    · have hpos : 1 ≤ x := by omega
      have hleft : v ≤ x - 1 := by omega
      have hright : x - 1 < i := by omega
      have hne : x - 1 ≠ i := Nat.ne_of_lt hright
      simp [demote, promote, hv, hr, hleft, hright, hne, Nat.sub_add_cancel hpos]
    · have hxi : x ≠ i := by omega
      have hnot : ¬ (v ≤ x ∧ x < i) := by omega
      simp [demote, promote, hv, hr, hxi, hnot]
theorem demote_promote_inverse (hvi : v ≤ i) (x : Nat) :
    demote i v (promote i v x) = x := by
  by_cases hx : x = i
  · simp [demote, promote, hx]
  · by_cases hr : v ≤ x ∧ x < i
    · have hlt : v < x + 1 := by omega
      have hle : x + 1 ≤ i := by omega
      have hne : x + 1 ≠ v := by omega
      simp [demote, promote, hx, hr, hlt, hle, hne]
    · have hne : x ≠ v := by omega
      have hnot : ¬ (v < x ∧ x ≤ i) := by omega
      simp [demote, promote, hx, hr, hne, hnot]
theorem demote_strict_mono_off_v (hvi : v ≤ i) (a b : Nat)
    (hab : a < b) (hav : a ≠ v) (hbv : b ≠ v) :
    demote i v a < demote i v b := by
  by_cases haV : a < v
  · have hA : ¬ (v < a ∧ a ≤ i) := by omega
    by_cases hbV : b < v
    · have hB : ¬ (v < b ∧ b ≤ i) := by omega
      simp [demote, hav, hbv, hA, hB]
      omega
    · have hbV' : v < b := by omega
      by_cases hbI : b ≤ i
      · have hB : v < b ∧ b ≤ i := ⟨hbV', hbI⟩
        simp [demote, hav, hbv, hA, hB]
        omega
      · have hB : ¬ (v < b ∧ b ≤ i) := by omega
        simp [demote, hav, hbv, hA, hB]
        omega
  · have haV' : v < a := by omega
    by_cases haI : a ≤ i
    · have hA : v < a ∧ a ≤ i := ⟨haV', haI⟩
      by_cases hbI : b ≤ i
      · have hB : v < b ∧ b ≤ i := by omega
        simp [demote, hav, hbv, hA, hB]
        omega
      · have hB : ¬ (v < b ∧ b ≤ i) := by omega
        simp [demote, hav, hbv, hA, hB]
        omega
    · have hA : ¬ (v < a ∧ a ≤ i) := by omega
      have hB : ¬ (v < b ∧ b ≤ i) := by omega
      simp [demote, hav, hbv, hA, hB]
      omega
theorem promote_strict_mono_off_i (hvi : v ≤ i) (a b : Nat)
    (hab : a < b) (hai : a ≠ i) (hbi : b ≠ i) :
    promote i v a < promote i v b := by
  have ha_ne : promote i v a ≠ v := by
    intro h
    have h' := congrArg (demote i v) h
    rw [demote_promote_inverse hvi a] at h'
    simp [demote] at h'
    exact hai h'.symm
  have hb_ne : promote i v b ≠ v := by
    intro h
    have h' := congrArg (demote i v) h
    rw [demote_promote_inverse hvi b] at h'
    simp [demote] at h'
    exact hbi h'.symm
  have hneq : promote i v a ≠ promote i v b := by
    intro h
    have h' := congrArg (demote i v) h
    rw [demote_promote_inverse hvi a, demote_promote_inverse hvi b] at h'
    omega
  by_contra h
  have hba : promote i v b < promote i v a := by omega
  have hmono := demote_strict_mono_off_v hvi (promote i v b) (promote i v a) hba hb_ne ha_ne
  rw [demote_promote_inverse hvi b, demote_promote_inverse hvi a] at hmono
  omega
end BallotDemotion129
#print axioms BallotDemotion129.promote_demote_inverse
#print axioms BallotDemotion129.demote_promote_inverse
#print axioms BallotDemotion129.demote_strict_mono_off_v
#print axioms BallotDemotion129.promote_strict_mono_off_i
