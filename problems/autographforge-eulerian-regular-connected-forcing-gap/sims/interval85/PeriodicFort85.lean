import Std

namespace PeriodicFort85

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The origin is shifted by one 12-vertex period so that the eight
-- previous vertices all have natural indices.
def offs : List Nat := [5,5,6,7,7,8,8,9,11,13,14,16]
def degs : List Nat := [8,8,8,8,8,8,6,6,6,6,6,8]
def right (v : Nat) : Nat := 12 * (v / 12) + offs[v % 12]!
def left (v : Nat) : Nat := right v - degs[v % 12]!

def validWindow (w t : Nat) : Bool :=
  (List.range 9).all fun k =>
    let v := t - 8 + k
    if right v != t || w.testBit k then true else
      ((List.range 9).filter fun h => (t-8+h >= left v) && w.testBit h).length != 1

def valid (s f steps : Nat) : Bool :=
  (List.range steps).all fun j =>
    validWindow (((s + 256*f) >>> j) &&& 511) (12+j)

def gapOK (a b c : Nat) : Bool :=
  a < b && b < c && a <= 7 && c >= 9 &&
  right (12+a) >= 12+b && right (12+b) >= 12+c

def triples : List (Nat × Nat × Nat) :=
  (List.range 7).flatMap fun a =>
    (List.range 7).flatMap fun b =>
      (List.range 7).filterMap fun c =>
        if gapOK (5+a) (5+b) (5+c) then some (5+a,5+b,5+c) else none

def masks : List Nat := triples.map fun (a,b,c) =>
  4095 - (1 + 8 + 2^a + 2^b + 2^c)
def states : List Nat := 192 :: masks.map (fun f => f / 16)

theorem exact_triples : triples =
  [(5,7,9),(5,8,9),(5,8,10),(5,8,11),(6,7,9),(6,8,9),
   (6,8,10),(6,8,11),(7,8,9),(7,8,10),(7,8,11),(7,9,10),(7,9,11)] := by decide

theorem exact_masks : masks =
  [3414,3286,2774,1750,3382,3254,2742,1718,3190,2678,1654,2422,1398] := by decide

theorem exact_two_gap :
  ((List.range 7).flatMap fun a =>
    (List.range 7).filterMap fun b =>
      if a < b && a+5 <= 7 && b+5 >= 9 && right (17+a) >= 17+b
      then some (a+5,b+5) else none) = [(7,9)] := by decide

theorem transition_certificate :
    states.all (fun s => masks.all (fun f => valid s f 12)) = true := by decide
theorem terminal_certificate : states.all (fun s => valid s 96 20) = true := by decide
theorem zero_terminal_state : (192 + 256*96) >>> 20 = 0 := by decide

-- Semantic local fact: no first force can enter a fort.
theorem fort_no_first_hit {V : Type} (adj : V → V → Prop) (F blue : V → Prop)
    (disjoint : ∀ v, F v → ¬ blue v)
    (fort : ∀ v u, ¬ F v → F u → adj v u → ∃ w, F w ∧ adj v w ∧ w ≠ u)
    {v u : V} (hv : blue v) (hu : F u) (edge : adj v u)
    (legal : ∀ w, adj v w → w ≠ u → blue w) : False := by
  have nv : ¬ F v := fun h => disjoint v h hv
  obtain ⟨w, hw, he, hn⟩ := fort v u nv hu edge
  exact disjoint w hw (legal w he hn)

theorem lower_budget (m short excess total : Nat) (hm : 1 ≤ m)
    (h : short ≤ excess+1)
    (budget : total+short ≥ 2*m+3*(m-1)+excess) : total ≥ 5*m-4 := by omega

#print axioms exact_triples
#print axioms exact_masks
#print axioms exact_two_gap
#print axioms transition_certificate
#print axioms terminal_certificate
#print axioms zero_terminal_state
#print axioms fort_no_first_hit
#print axioms lower_budget

end PeriodicFort85
