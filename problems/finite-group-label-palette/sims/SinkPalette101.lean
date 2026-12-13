import Std

namespace SinkPalette101

def I (D t : Nat) : Nat := (2*D+t)%4
def O (D t : Nat) : Nat := (2*(1-D)+1-t)%4

def CapSafe (D t u v : Nat) : Prop :=
  (I D t ≠ u /\ I D t ≠ v) \/ (O D t ≠ u /\ O D t ≠ v)

/-- The two core bits and all private opposite pairs at a rigid terminal
    exclude the opposite B-reference in every open labeling. -/
theorem rigid_opposite_reference (l t k : Nat) (ht : t <= 1) (hk : k <= 2) :
    (1+2*l+t+k)%4 ≠ I (1-((1+l)%2)) t := by
  unfold I
  omega

/-- Consequently a sign-one labeling at the inherited reference forces the
    genuine E terminal's B bit to equal the type D at the opposite shore. -/
theorem rigid_matching_type (l t k D : Nat) (ht : t <= 1) (hk : k <= 2)
    (hD : D <= 1) (h : (1+2*l+t+k)%4 = I D t) : (1+l)%2 = D := by
  have hn := rigid_opposite_reference l t k ht hk
  by_cases he : (1+l)%2 = D
  · exact he
  · have h' : D = 1-((1+l)%2) := by omega
    exact False.elim (hn (h.trans (congrArg (fun x => I x t) h')))

/-- Exactly the mixed positive branch blocking pair; physical cap safety
    forbids it (also with the two exterior ports exchanged). -/
theorem cap_avoids_mixed_block (D t u v : Nat)
    (h : CapSafe D t u v) : u ≠ I D t \/ v ≠ O D t := by
  unfold CapSafe at h
  rcases h with h | h
  · exact Or.inl (Ne.symm h.1)
  · exact Or.inr (Ne.symm h.2)

/-- Common high bits are sufficient at a physical cap, independently of
    its type and common port bit. -/
theorem cap_equal_high (D t u v : Nat) (hD : D <= 1) (ht : t <= 1)
    (hu : u < 4) (hv : v < 4) (h : u/2 = v/2) : CapSafe D t u v := by
  unfold CapSafe I O
  omega

/-- The same for common middle bits. -/
theorem cap_equal_middle (D t u v : Nat) (hD : D <= 1) (ht : t <= 1)
    (hu : u < 4) (hv : v < 4) (h : u%2 = v%2) : CapSafe D t u v := by
  unfold CapSafe I O
  omega

/-- A complement of an odd-demand attachment has even baseline demand. -/
theorem complement_even (a b : Nat) (h : (a+b)%2 = 1) (ha : a%2 = 1) : b%2 = 0 := by
  omega

/-- A contracted exterior normal containing other roots has even degree
    at least three, and therefore at least four. -/
theorem exterior_four (d : Nat) (h : 3 <= d) (he : d%2 = 0) : 4 <= d := by omega

#print axioms rigid_opposite_reference
#print axioms rigid_matching_type
#print axioms cap_avoids_mixed_block
#print axioms cap_equal_high
#print axioms cap_equal_middle
#print axioms complement_even
#print axioms exterior_four
end SinkPalette101
