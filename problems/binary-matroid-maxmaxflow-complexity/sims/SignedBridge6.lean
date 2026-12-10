import Std

namespace SignedBridge6

def bx (a b : Bool) : Bool := xor a b

theorem bx_assoc (a b c : Bool) : bx (bx a b) c = bx a (bx b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem telescope (a b c : Bool) : bx (bx a b) (bx b c) = bx a c := by
  cases a <;> cases b <;> cases c <;> rfl

-- A path's incidence sum, at a fixed arbitrary vertex coordinate.
def pathInc : Bool → List Bool → Bool
  | _, [] => false
  | a, b :: bs => bx (bx a b) (pathInc b bs)

def endpoint : Bool → List Bool → Bool
  | a, [] => a
  | _, b :: bs => endpoint b bs

theorem pathInc_telescopes (a : Bool) (bs : List Bool) :
    pathInc a bs = bx a (endpoint a bs) := by
  induction bs generalizing a with
  | nil => cases a <;> rfl
  | cons b bs ih =>
    simp only [pathInc, endpoint, ih]
    exact telescope _ _ _

theorem closed_path_zero (a : Bool) (bs : List Bool) (h : endpoint a bs = a) :
    pathInc a bs = false := by
  rw [pathInc_telescopes, h]
  cases a <;> rfl

-- Literal signed four-cycle: each vertex coordinate cancels, including
-- a removed incidence coordinate, while the marker parity is one.
def neutralInc (a b c d : Bool) : Bool := pathInc a [b,c,d,a]

theorem neutral_cycle_marker (a b c d : Bool) :
    (neutralInc a b c d, bx false (bx true (bx false false))) = (false,true) := by
  have hz : neutralInc a b c d = false := by
    apply closed_path_zero
    rfl
  rw [hz]
  rfl

-- A nonzero edge violation is Boolean inequality between the desired
-- sign and endpoint xor. An odd signed cycle forces a violation.
def failEdge (a b s : Bool) : Bool := bx (bx a b) s

theorem neutral_odd (a b c d : Bool) :
    bx (failEdge a b false) (bx (failEdge b c true)
      (bx (failEdge c d false) (failEdge d a false))) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

-- Rank arithmetic after projection to graphic incidence space.
-- X contains h; eps is one precisely when h belongs to span(Y).
-- For singleton P, bridgelessness gives rQ=r and a surviving odd cycle
-- gives eps=1. Otherwise graph-matroid 3-connectivity provides rank gap 2.
theorem signed_rank_bridge (r rP rQ eps : Nat)
    (hLarge : rP + rQ ≥ r + 2 ∨ (rP = 1 ∧ rQ = r ∧ eps = 1)) :
    rP + rQ + eps ≥ r + 2 := by
  rcases hLarge with h | ⟨hP,hQ,hE⟩ <;> omega

#print axioms telescope
#print axioms pathInc_telescopes
#print axioms closed_path_zero
#print axioms neutral_cycle_marker
#print axioms neutral_odd
#print axioms signed_rank_bridge
end SignedBridge6
