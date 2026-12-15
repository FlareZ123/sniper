import Lean

namespace W5EqualityProfiles64

/-- The tetrahedral local defect has a sharp scalar floor. -/
theorem defect_floor (A B C : Nat)
    (hTotal : A + B + C = 8)
    (hCA : A ≤ C) :
    24 ≤ 2 * A + 3 * B + 4 * C := by
  omega

/-- Equality in the scalar defect floor forces the pair and four-support
excesses to agree. -/
theorem equality_saturates_pair_and_four_support (A B C : Nat)
    (hTotal : A + B + C = 8)
    (hDefect : 2 * A + 3 * B + 4 * C = 24) :
    A = C := by
  omega

/-- Exact defect identity, useful away from equality. -/
theorem defect_identity (A B C : Nat)
    (hTotal : A + B + C = 8) (hCA : A ≤ C) :
    2 * A + 3 * B + 4 * C = 24 + (C - A) := by
  omega

/-- A rank-three displacement vector, used for cross-face alignment. -/
structure V3 where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def vadd (a b : V3) : V3 := ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩
def vsub (a b : V3) : V3 := ⟨a.x - b.x, a.y - b.y, a.z - b.z⟩
def vneg (a : V3) : V3 := ⟨-a.x, -a.y, -a.z⟩
def vzero : V3 := ⟨0, 0, 0⟩

/-- The two cross-face edge alignments force the third labels to coincide;
this contradicts their distinctness in a tetrahedral simplex. -/
theorem pair_edge_alignment_conflict (u w c : V3)
    (hW : vadd c w = vzero) (hU : vadd c u = vzero) : u = w := by
  cases u
  cases w
  cases c
  simp [vadd, vzero] at hW hU ⊢
  omega

/-- Standard basis vectors for the tetrahedral difference lattice. -/
def basisU : V3 := ⟨1, 0, 0⟩
def basisV : V3 := ⟨0, 1, 0⟩
def basisW : V3 := ⟨0, 0, 1⟩

/-- In either orientation of the doubled pair in a (5,2) face, the
cross-edge direction v cannot match either possible direction from an
adjacent (5,2) face. -/
theorem cross_edge_direction_mismatch :
    (basisV ≠ basisU ∧ basisV ≠ vneg basisU) ∧
    (basisV ≠ vsub basisU basisV ∧
     basisV ≠ vneg (vsub basisU basisV)) ∧
    (basisV ≠ basisW ∧ basisV ≠ vneg basisW) ∧
    (basisV ≠ vsub basisV basisW ∧
     basisV ≠ vneg (vsub basisV basisW)) := by
  decide

end W5EqualityProfiles64
