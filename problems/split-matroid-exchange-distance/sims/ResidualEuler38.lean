import Std

namespace ResidualEuler38

/-- On a binary path, occupied at the start and vacant at the end forces an enabled arc. -/
theorem occupiedVacantAdjacent (mid : List Bool) :
    ∃ pre post : List Bool, true :: mid ++ [false] = pre ++ true :: false :: post := by
  induction mid with
  | nil => exact ⟨[], [], rfl⟩
  | cons h t ih =>
    cases h with
    | false => exact ⟨[], t ++ [false], rfl⟩
    | true =>
      obtain ⟨pre, post, h⟩ := ih
      exact ⟨true :: pre, post, congrArg (List.cons true) h⟩

/-- For an unprocessed arc following a processed arc, binary conservation forces
    the tail to be occupied. -/
theorem runStart (initial current prev done : Int)
    (hi0 : 0 ≤ initial) (hc1 : current ≤ 1) (hp : prev = 1) (hd : done = 0)
    (hc : current = initial + prev - done) : current = 1 := by omega

/-- At the head of the final unprocessed arc before a processed arc, the
    conservation equation forces vacancy. -/
theorem runEnd (initial current prev done : Int)
    (hi1 : initial ≤ 1) (hc0 : 0 ≤ current) (hp : prev = 0) (hd : done = 1)
    (hc : current = initial + prev - done) : current = 0 := by omega

/-- Executing all arcs once in a balanced graph restores occupancy. -/
theorem balancedRestore (initial current indeg outdeg : Int)
    (hbal : indeg = outdeg) (hc : current = initial + indeg - outdeg) :
    current = initial := by omega

/-- A legal move toggles its two endpoints and conserves token count. -/
theorem moveCount (a b : Int) (ha : a = 1) (hb : b = 0) :
    a - 1 + (b + 1) = a + b ∧ a - 1 = 0 ∧ b + 1 = 1 := by omega

/-- If a child cycle starts monochromatic, an enabled parent arc cannot have
    both endpoints in it. -/
theorem monochromaticNotBoth {α : Type} (occ : α → Bool) (C : α → Prop)
    (a b : α) (m : Bool) (mono : ∀ x, C x → occ x = m)
    (ha : occ a = true) (hb : occ b = false) : ¬ (C a ∧ C b) := by
  intro h
  have h1 := mono a h.1
  have h2 := mono b h.2
  simp [ha, hb] at h1 h2
  cases m <;> simp_all

/-- Flipping one vertex of a monochromatic child while retaining another makes
    the child mixed. -/
theorem flipMakesMixed {α : Type} (occ occ' : α → Bool) (C : α → Prop)
    (v w : α) (hv : C v) (hw : C w) (m : Bool)
    (mono : ∀ x, C x → occ x = m)
    (flip : occ' v = !occ v) (keep : occ' w = occ w) :
    (∃ x, C x ∧ occ' x = true) ∧ (∃ x, C x ∧ occ' x = false) := by
  have h1 := mono v hv
  have h2 := mono w hw
  cases m with
  | false => exact ⟨⟨v,hv,by simp [flip,h1]⟩,⟨w,hw,by simp [keep,h2]⟩⟩
  | true => exact ⟨⟨w,hw,by simp [keep,h2]⟩,⟨v,hv,by simp [flip,h1]⟩⟩

/-- A two-slot buffer whose moving head is absent retains literal distinctness. -/
theorem literalBuffer {α : Type} (a b z : α) (hab : a ≠ b) (haz : a ≠ z)
    (hbz : b ≠ z) : [b,z].Nodup ∧ [a,z].Nodup ∧ [b,a].Nodup := by
  simp [hbz,haz,Ne.symm hab]

/-- Connected-component allowance is bounded by the number of unhit labels. -/
theorem componentBudget (unhit bad : Nat) (h : 6*bad ≤ unhit) : bad ≤ unhit/6 := by omega

/-- One-vacancy sharpness follows whenever the excess components are paid by
    noninitial-buffer agreements and paid-elimination savings. -/
theorem onePSharp (k W G S0 S1 C g d : Nat)
    (hk : k ≥ 1) (htotal : W+G = 3*k-1) (hg : g ≤ 2)
    (hs : 2-g ≤ S0) (hcredit : C+g ≤ G+S1)
    (hd : d+S0+S1 ≤ W+C) : d ≤ 3*(k-1) := by omega

/-- Aligned actual P labels and the component count sharpen the former row-count bound. -/
theorem alignedSharp (k p W G S0 S1 C d : Nat)
    (hk : k ≥ 1) (hp : p ≤ k) (htotal : W+G = 3*k-p)
    (hbase : G+S0 ≥ 2) (hcredit : C+1 ≤ p)
    (hd : d+S0+S1 ≤ W+C) : d ≤ 3*(k-1) := by omega

/-- If every buffer pair is already correct, either a hole agreement or one
    high-row saving pays one further excess component. -/
theorem correctBuffersSharp (k p W G S1 C d : Nat)
    (hk : k ≥ 1) (hp : 1 ≤ p) (hpk : p ≤ k)
    (htotal : W+G = 3*k-p) (hcredit : G+S1 ≥ 2*p+1)
    (hbad : C ≤ 3*p-2) (hd : d+S1 ≤ W+C) : d ≤ 3*(k-1) := by omega

/-- One nonseparating short two-cycle pays a subsequent component opening. -/
theorem twoCycleCredit (W C t d : Nat) (h : d+t ≤ W+C) (ht : C ≤ t) : d ≤ W := by omega

#print axioms occupiedVacantAdjacent
#print axioms runStart
#print axioms runEnd
#print axioms balancedRestore
#print axioms moveCount
#print axioms monochromaticNotBoth
#print axioms flipMakesMixed
#print axioms literalBuffer
#print axioms componentBudget
#print axioms onePSharp
#print axioms alignedSharp
#print axioms correctBuffersSharp
#print axioms twoCycleCredit

end ResidualEuler38
