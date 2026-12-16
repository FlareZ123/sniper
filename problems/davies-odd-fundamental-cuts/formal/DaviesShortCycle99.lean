import Std

/-! Finite Boolean certificate for the palette translation part of the
    short-cotree-cycle theorem.  The graph splitting and lifting proof is
    mathematical prose; this checks its finite F_2^3 set-theoretic claims. -/
namespace DaviesShortCycle99

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def points (mask : Nat) : List Nat :=
  (List.range 8).filter (fun x => mask.testBit x)

def translateInto (a s : Nat) : Bool :=
  (List.range 8).any (fun t => (points a).all (fun x => s.testBit (x ^^^ t)))

def directions (a : Nat) : List Nat :=
  (List.range 7).map Nat.succ |>.filter (fun d =>
    (points a).any (fun x => a.testBit (x ^^^ d)))

def masksOfSize (p : Nat → Bool) : List Nat :=
  (List.range 256).filter (fun m => p (points m).length)
def smallMasks : List Nat := masksOfSize (· ≤ 3)
def fiveMasks : List Nat := masksOfSize (· == 5)
def largeMasks : List Nat := masksOfSize (· ≥ 3)

-- All 93 sets of size at most 3 translate into every one of the 56 five-sets.
-- Includes the empty set, though actual chord cycles have nonempty label sets.
theorem tripleIntoAnyFive :
    smallMasks.all (fun a => fiveMasks.all (fun s => translateInto a s)) = true := by decide

-- A smaller equivalent check for the second finite claim: every 3-set has
-- the three nonzero directions of a plane, and every two planes intersect.
def tripleMasks : List Nat := masksOfSize (· == 3)

theorem tripleDirectionIntersection :
    tripleMasks.all (fun a => tripleMasks.all (fun b =>
      (directions a).any (fun d => (directions b).contains d))) = true := by decide

-- Distinct-points direction existence is useful for omitting a pair.
theorem pairDirection :
    (masksOfSize (· ≥ 2)).all (fun a => !(directions a).isEmpty) = true := by decide

#print axioms tripleIntoAnyFive
#print axioms tripleDirectionIntersection
#print axioms pairDirection

end DaviesShortCycle99
