import Std

namespace PQOrientation28

-- The rank-coordinate geometry used in the paper.
def edge (h e : Nat → Nat) (a b : Nat) : Prop :=
  a < b ∧ b ≤ e a ∧ h a < h b

def adj (h e : Nat → Nat) (a b : Nat) : Prop :=
  edge h e a b ∨ edge h e b a

-- An intervening active vertex belongs to the component of a crossing edge.
theorem crossing_dominates (h e : Nat → Nat) (a b c : Nat)
    (hab : a < b) (hbc : b < c) (hea : c ≤ e a)
    (heb : c ≤ e b) (hh : h a < h c) :
    adj h e a b ∨ adj h e b c := by
  by_cases H : h a < h b
  · exact Or.inl (Or.inl ⟨hab, by omega, H⟩)
  · exact Or.inr (Or.inl ⟨hbc, heb, by omega⟩)

-- If a left vertex meets two reverse-height blocks, it meets every vertex
-- of each strictly intermediate block. All cut vertices reach the left vertex.
theorem full_intermediate (h e : Nat → Nat) (x z y u : Nat)
    (hxz : x < z) (hzy : z < y) (hyz : h y < h z) (hzx : h z < h x)
    (hreach : u ≤ e z)
    (A : adj h e x u) (B : adj h e y u) : adj h e z u := by
  unfold adj edge at *
  rcases A with A | A <;> rcases B with B | B
  · exact Or.inl ⟨by omega, hreach, by omega⟩
  · exfalso; omega
  · exfalso; omega
  · exact Or.inr ⟨by omega, by omega, by omega⟩

-- A proper two-colouring of one connected component is an orientation bit.
def col (side orient : Nat → Bool) (rank : Nat → Nat) (v : Nat) : Bool :=
  Bool.xor (side v) (orient (rank v))

theorem xor_cancel (s a b : Bool) (H : Bool.xor s a = Bool.xor s b) : a = b := by
  cases s <;> cases a <;> cases b <;> simp_all

-- Core state-merging theorem. The rank is increasing as height blocks get
-- lower. The maximum rank for each colour has a common representative
-- under the two histories (the minimum-height vertex gives this witness).
-- Every active component not strictly above BOTH maxima has the same
-- orientation in both histories.
theorem recover_orientation
    (side o p : Nat → Bool) (rank : Nat → Nat) (active : Nat → Prop)
    (bound : Bool → Nat)
    (upperO : ∀ v, active v → rank v ≤ bound (col side o rank v))
    (upperP : ∀ v, active v → rank v ≤ bound (col side p rank v))
    (witness : ∀ c, 0 < bound c → ∃ v, active v ∧ rank v = bound c ∧
          col side o rank v = c ∧ col side p rank v = c)
    (v : Nat) (hv : active v) (hpos : 0 < rank v)
    (hrelevant : min (bound false) (bound true) ≤ rank v) :
    o (rank v) = p (rank v) := by
  by_cases H : o (rank v) = p (rank v)
  · exact H
  exfalso
  have HD : col side o rank v ≠ col side p rank v := by
    intro eq
    exact H (xor_cancel _ _ _ eq)
  have HU : rank v ≤ bound false ∧ rank v ≤ bound true := by
    have U := upperO v hv
    have V := upperP v hv
    cases ho : col side o rank v <;> cases hp : col side p rank v <;>
      simp_all
  have HE : rank v = min (bound false) (bound true) := by omega
  by_cases HC : bound false ≤ bound true
  · have HE' : rank v = bound false := by omega
    obtain ⟨w, _, hw, ho, hp⟩ := witness false (by omega)
    have heq : col side o rank w = col side p rank w := ho.trans hp.symm
    have hor := xor_cancel (side w) (o (rank w)) (p (rank w)) heq
    have hr : rank w = rank v := by omega
    exact H (hr ▸ hor)
  · have HE' : rank v = bound true := by omega
    obtain ⟨w, _, hw, ho, hp⟩ := witness true (by omega)
    have heq : col side o rank w = col side p rank w := ho.trans hp.symm
    have hor := xor_cancel (side w) (o (rank w)) (p (rank w)) heq
    have hr : rank w = rank v := by omega
    exact H (hr ▸ hor)

-- Forgetting is safe: a new vertex of a strictly earlier height block
-- cannot replace either minimum represented by a later block.
theorem forget_safe (rank h : Nat → Nat) (a b v : Nat)
    (ordered : ∀ x y, rank x < rank y → h y < h x)
    (ha : rank v < rank a) (hb : rank v < rank b) :
    h a < h v ∧ h b < h v := ⟨ordered v a ha, ordered v b hb⟩

theorem monotone_frontier (a b c d : Nat) (ha : a ≤ c) (hb : b ≤ d) :
    min a b ≤ min c d := by omega

-- Last-occurrence compression for all singleton colours in an interval.
theorem interval_occurrence (P : Nat → Prop) (a b last : Nat)
    (hupper : ∀ i, i ≤ b → P i → i ≤ last)
    (hw : last = 0 ∨ (P last ∧ last ≤ b)) (ha : 0 < a) :
    (∃ i, a ≤ i ∧ i ≤ b ∧ P i) ↔ a ≤ last := by
  constructor
  · rintro ⟨i, hi, hib, hP⟩
    exact Nat.le_trans hi (hupper i hib hP)
  · intro H
    rcases hw with hz | ⟨hP, hb⟩
    · omega
    · exact ⟨last,H,hb,hP⟩

#print axioms crossing_dominates
#print axioms full_intermediate
#print axioms xor_cancel
#print axioms recover_orientation
#print axioms forget_safe
#print axioms monotone_frontier
#print axioms interval_occurrence
end PQOrientation28
