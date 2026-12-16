import Std

namespace RotationEndpoint110
-- Normalized split endpoint matrix for a one-step cyclically equivariant
-- C6 when the four outside colours are fixed individually. Rows/columns
-- 0..3 are the surviving cycle colours, 4..7 the outside colours.
def row (t : Fin 16) (i : Fin 8) : BitVec 8 :=
  match i.val with
  | 0 => 49
  | 1 => 98
  | 2 => 196
  | 3 => 152
  | j + 4 => BitVec.ofNat 8 ((2 ^ (j+4)) + (if t.val.testBit j then 3 else 12))

-- A covering triple with repeated column 4 cannot exist. The table t is
-- arbitrary (even the two-two condition on its four bits is unnecessary).
def bad (t : Fin 16) (i j k : Fin 8) : Bool :=
  let a := row t i; let b := row t j; let c := row t k
  (i != j && i != k && j != k) &&
    ((a ||| b ||| c) == 255) &&
    (((a &&& b) ||| (a &&& c) ||| (b &&& c)).getLsbD 4)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noRepeatedOutside : ∀ t : Fin 16, ∀ i j k : Fin 8, bad t i j k = false := by
  decide

#print axioms noRepeatedOutside
end RotationEndpoint110
