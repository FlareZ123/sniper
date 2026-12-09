import Std

namespace RadiusFourClosure80

-- Indices here follow the +2 step of the directed D cycle, not P's edges.
def lateral (a b : Fin 5) : Bool :=
  ((a.val + 1) % 5 == b.val) || ((b.val + 1) % 5 == a.val)

def pentEdge (a b : Fin 5) : Bool :=
  ((a.val + 2) % 5 == b.val) || ((b.val + 2) % 5 == a.val)

theorem no_lateral_triangle : ∀ a b c : Fin 5,
    lateral a b = true → lateral a c = true → lateral b c = false := by decide

theorem two_lateral_steps : ∀ a b c : Fin 5,
    lateral a b = true → lateral b c = true → a ≠ c → pentEdge a c = true := by decide

theorem distinct_labels : ∀ a b : Fin 5,
    a ≠ b → (lateral a b = true ∨ pentEdge a b = true) := by decide

-- A tied core distance at a matching optimistic lower bound is an actual tie.
theorem lower_matches_core (lower actual core : Nat)
    (hl : lower ≤ actual) (hu : actual ≤ core) (he : lower = core) :
    actual = core := by omega

-- If the hypothetical segment completes another walk of this length, no shorter
-- ambient path could erase the tie.  The graph proof supplies distinctness.
theorem hypothetical_segment_ties (lower actual core left seg right : Nat)
    (hl : lower ≤ actual) (hu : actual ≤ core) (he : lower = core)
    (hw : left + seg + right = core) : left + seg + right = actual := by omega

-- Layer-4 edge maxima are checked separately by the exact finite graph search.
-- e counts the five gates with a height-3 horizontal edge.  u is the number
-- of upward edges to layer 5; g,d,c count first-birth G,D,C states.
theorem order_bound (e n4 u g d c total : Nat)
    (he : e ≤ 5) (h4 : n4 + 2*e = 40)
    (hu : u ≥ 20+6*e) (hb : u = g+d+2*c) (hp : d ≥ c)
    (ht : total ≥ 40+n4+g+d+c) : total ≥ 94+2*e := by omega

#print axioms no_lateral_triangle
#print axioms two_lateral_steps
#print axioms distinct_labels
#print axioms lower_matches_core
#print axioms hypothetical_segment_ties
#print axioms order_bound
end RadiusFourClosure80
