import Std

namespace TightCyclePairDirector

/-- A direct edge joins vertices in {1,2,4,6} on each 7-cycle.
The original selected vertices are 0 and 3, and the original hole is 5. -/
def leaf (i : Nat) : Nat := [1,2,4,6][i % 4]!
def ea (e : Fin 16) : Nat := leaf (e.val / 4)
def eb (e : Fin 16) : Nat := leaf (e.val % 4)
/-- A length-two connector joins original selected vertices. -/
def ca (i : Nat) : Nat := 3 * (i / 2)
def cb (i : Nat) : Nat := 3 * (i % 2)
def dist (a b : Nat) : Nat := min ((a+7-b)%7) ((b+7-a)%7)
def compatible (e f : Fin 16) : Bool :=
  decide (5 ≤ dist (ea e) (ea f) + dist (eb e) (eb f))
def sharedOK (es : List (Fin 16)) (w : Fin 16) : Bool :=
  (List.range 4).all fun i => !w.val.testBit i || es.all (fun e =>
    decide (4 ≤ dist (ea e) (ca i) + dist (eb e) (cb i)))
/-- The selected pair whose unique cycle hole is h. -/
def sel (h v : Nat) : Bool := v == (h+5)%7 || v == (h+2)%7
/-- Both rotations are independent, every length-two connector remains
covered, and at least one of the two cycle holes is covered across a direct edge. -/
def witness (es : List (Fin 16)) (w : Fin 16) (h k : Nat) : Bool :=
  es.all (fun e => !(sel h (ea e) && sel k (eb e))) &&
  (List.range 4).all (fun i => !w.val.testBit i || sel h (ca i) || sel k (cb i)) &&
  es.any (fun e => (ea e == h && sel k (eb e)) || (eb e == k && sel h (ea e)))
def gain (es : List (Fin 16)) (w : Fin 16) : Bool :=
  (List.range 7).any fun h => (List.range 7).any fun k => witness es w h k
/-- The eight exceptional patterns, indexed by direct edge and connector mask.
Bits are (0,0), (0,3), (3,0), (3,3), in that order. -/
def exceptional (e w : Fin 16) : Bool :=
  [(10,6),(10,7),(11,9),(11,11),(14,9),(14,13),(15,6),(15,14)].contains (e.val,w.val)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_three : ∀ a b c : Fin 16,
  (compatible a b && compatible a c && compatible b c) = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem single_exact : ∀ e w : Fin 16,
  sharedOK [e] w = true → (gain [e] w = false ↔ exceptional e w = true) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_gain : ∀ e f w : Fin 16,
  compatible e f = true → sharedOK [e,f] w = true → gain [e,f] w = true := by decide

#print axioms no_three
#print axioms single_exact
#print axioms pair_gain
end TightCyclePairDirector
