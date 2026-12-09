import Std

namespace QuantifiedColorGadgets

-- Each cyclic word has a directed arc from its last vertex to its first.
-- A bit-mask colors a vertex i by testBit i.
def nonmono (mask : Nat) (cycle : List Nat) : Bool :=
  cycle.any (fun i => mask.testBit i) && cycle.any (fun i => !(mask.testBit i))

def cycles6 : List (List Nat) :=
  [[0,4,2], [1,5,2], [1,5,4], [2,3,4], [0,3,1,5]]

def good6 (m : Nat) : Bool :=
  !(cycles6.all (nonmono m)) || (m.testBit 1 != m.testBit 5)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gadget6_certificate : (List.range 64).all good6 = true := by decide

def cycles10 : List (List Nat) :=
  [[0,6,2], [0,8,3], [2,8,9], [0,9,3], [0,8,5], [2,5,3,7],
   [3,6,8], [1,7,6], [0,7,2], [2,5,3,6], [2,8,3,7], [2,8,4], [3,7,4,5]]

def good10 (m : Nat) : Bool :=
  !(cycles10.all (nonmono m)) ||
    ((m.testBit 1 == m.testBit 3) && (m.testBit 6 == m.testBit 7) && (m.testBit 1 != m.testBit 6))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gadget10_certificate : (List.range 1024).all good10 = true := by decide

-- Directions on the shared undirected edges ab, cd are represented by bits.
-- The first cycle requires equal bits, the second unequal bits. Hence no
-- orientation of all gadget edges can make both cycles directed.
theorem incompatible_shared_edges (a b : Bool) :
  ¬ (a = b ∧ a ≠ b) := by
  intro h; exact h.2 h.1

end QuantifiedColorGadgets
