import Std

namespace SingletonCompressionAgent43

-- A proper coloring of two parallel edges forces the two other incidences
-- to have the same color. Conversely every color extends through the pair.
def proper3 (a b c : Fin 3) : Prop := a != b /\ a != c /\ b != c

theorem doubled_pair_iff (a b : Fin 3) :
    (exists x y : Fin 3, proper3 a x y /\ proper3 b x y) <-> a = b := by
  unfold proper3
  decide +revert

-- For a singleton hole, an edge is selected precisely when its forward
-- distance from the hole is odd. Start a directed cycle at a; b is at l.
-- On the odd a-to-b arc the two parities agree.
theorem odd_arc_parity (n l j : Nat) (hn : n % 2 = 1)
    (hl : l % 2 = 1) (_hjl : j < l) (hln : l < n) :
    (n + j - l) % 2 = j % 2 := by omega

-- On that same odd-gap convention, the complementary even arc has
-- opposite parities. The other arc is traversed without wraparound.
theorem even_arc_parity (l j : Nat) (hl : l % 2 = 1) (hj : l <= j) :
    (j - l) % 2 + j % 2 = 1 := by omega

-- Literal pair masks for the pentagonal cap. Each vertex sees five
-- distinct colors: two on each doubled cycle incidence, one on the spoke.
def pairMask (a : Nat) : Bool := [3,5,6,9,10,12,17,18,20,24].contains a

def vertexOK (a b c : Nat) : Bool :=
  pairMask a && pairMask b && decide (c < 5) &&
  (a &&& b == 0) && (a &&& (1 <<< c) == 0) &&
  (b &&& (1 <<< c) == 0) && (a ||| b ||| (1 <<< c) == 31)

def nextPair (a c : Nat) : Nat := 31 ^^^ (a ||| (1 <<< c))

def pathEnd : Nat -> List Nat -> Option Nat
  | a, [] => if pairMask a then some a else none
  | a, c :: cs =>
    let b := nextPair a c
    if vertexOK a b c then pathEnd b cs else none

def pentagon (a b c d : Nat) : Bool :=
  [0,1,2,3,4].any fun x => [0,1,2,3,4].any fun y =>
    (pathEnd a [x,0,y] == some b) && (pathEnd c [x,y] == some d)

-- If the two long-path boundary pairs intersect in precisely the crossing
-- spoke color, normalization reduces the remaining possibilities to t=0,1,2.
theorem shared_spoke_template : forall t : Fin 3,
    vertexOK 5 10 4 = true /\ vertexOK 10 20 0 = true /\
    vertexOK 20 3 3 = true /\
    vertexOK (8 ||| (1 <<< t.val)) (7 ^^^ (1 <<< t.val)) 4 = true /\
    vertexOK (7 ^^^ (1 <<< t.val)) (16 ||| (1 <<< t.val)) 3 = true := by
  decide

theorem shared_spoke_pentagon : forall t : Fin 3,
    pentagon 5 3 (8 ||| (1 <<< t.val)) (16 ||| (1 <<< t.val)) = true := by
  decide

-- Exact local lift of the smaller m=0 cap: the common blue pair must
-- avoid the crossing-spoke color. All possible masks are checked.
theorem m0_lift_exact : forall c : Fin 32, pairMask c.val = true ->
    pentagon 6 24 c.val c.val = (c.val &&& 1 == 0) := by
  decide

#print axioms doubled_pair_iff
#print axioms odd_arc_parity
#print axioms even_arc_parity
#print axioms shared_spoke_template
#print axioms shared_spoke_pentagon
#print axioms m0_lift_exact

end SingletonCompressionAgent43
