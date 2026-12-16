set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Edge := Nat × Nat

def edge (a b : Nat) : Edge := if a <= b then (a,b) else (b,a)

def red : List Edge :=
  [edge 0 1, edge 1 2, edge 2 3, edge 3 4, edge 4 5, edge 5 6, edge 0 6]

def blue : List Edge :=
  [edge 0 1, edge 1 2, edge 2 5, edge 5 6, edge 3 6, edge 3 4, edge 0 4]

def allEdges : List Edge :=
  [edge 0 1, edge 0 2, edge 0 3, edge 0 4, edge 0 5, edge 0 6,
   edge 1 2, edge 1 3, edge 1 4, edge 1 5, edge 1 6,
   edge 2 3, edge 2 4, edge 2 5, edge 2 6,
   edge 3 4, edge 3 5, edge 3 6, edge 4 5, edge 4 6, edge 5 6]

/-- Every ordered 5-tuple of distinct sites in {0,...,6}. -/
def seq5 : List (List Nat) :=
  (List.range 7).flatMap fun a =>
  (List.range 7).flatMap fun b =>
  (List.range 7).flatMap fun c =>
  (List.range 7).flatMap fun d =>
  (List.range 7).filterMap fun e =>
    if a != b && a != c && a != d && a != e &&
       b != c && b != d && b != e &&
       c != d && c != e && d != e
    then some [a,b,c,d,e] else none

def pathEdges : List Nat → List Edge
  | a :: b :: xs => edge a b :: pathEdges (b :: xs)
  | _ => []

def countEdge (es : List Edge) (e : Edge) : Nat :=
  (es.filter fun x => x == e).length

/-- A Hamilton path with endpoints s,t exists if some ordering of the other
five sites uses only available edge-copies. -/
def hasPath (s t : Nat) (avail : List Edge) : Bool :=
  seq5.any fun m =>
    !(m.contains s) && !(m.contains t) &&
    (allEdges.all fun e =>
      decide (countEdge (pathEdges (s :: m ++ [t])) e <= countEdge avail e))

def removeOne (xs : List Edge) (e : Edge) : List Edge :=
  match xs with
  | [] => []
  | x :: rest => if x == e then rest else x :: removeOne rest e

def available (e1 e2 : Edge) : List Edge :=
  removeOne (removeOne (red ++ blue) e1) e2

/-- Each endpoint pairing in each of the three opposite-single cases requires
one of the Hamilton paths ruled out below. -/
theorem no_path_A1 :
    hasPath 0 2 (available (edge 0 6) (edge 2 5)) = false := by decide

theorem no_path_A2 :
    hasPath 0 5 (available (edge 0 6) (edge 2 5)) = false := by decide

theorem no_path_B1 :
    hasPath 2 0 (available (edge 2 3) (edge 0 4)) = false := by decide

theorem no_path_B2 :
    hasPath 2 4 (available (edge 2 3) (edge 0 4)) = false := by decide

theorem no_path_C1 :
    hasPath 4 3 (available (edge 4 5) (edge 3 6)) = false := by decide

theorem no_path_C2 :
    hasPath 4 6 (available (edge 4 5) (edge 3 6)) = false := by decide

def pairingFeasible (s1 t1 s2 t2 : Nat) (avail : List Edge) : Bool :=
  hasPath s1 t1 avail && hasPath s2 t2 avail

def hasTwoPathDecomposition (a b c d : Nat) (avail : List Edge) : Bool :=
  pairingFeasible a c b d avail || pairingFeasible a d b c avail

theorem no_decomposition_A :
    hasTwoPathDecomposition 0 6 2 5 (available (edge 0 6) (edge 2 5)) = false := by
  simp [hasTwoPathDecomposition, pairingFeasible, no_path_A1, no_path_A2]

theorem no_decomposition_B :
    hasTwoPathDecomposition 2 3 0 4 (available (edge 2 3) (edge 0 4)) = false := by
  simp [hasTwoPathDecomposition, pairingFeasible, no_path_B1, no_path_B2]

theorem no_decomposition_C :
    hasTwoPathDecomposition 4 5 3 6 (available (edge 4 5) (edge 3 6)) = false := by
  simp [hasTwoPathDecomposition, pairingFeasible, no_path_C1, no_path_C2]

#print axioms no_decomposition_A
#print axioms no_decomposition_B
#print axioms no_decomposition_C

/-- If the six-single alternating cycle has weight 2(c-4), maximality
forces c <= 8. -/
theorem six_single_cycle_bound (c : Nat) (hc : 4 <= c)
    (h : 2 * (c - 4) <= c) : c <= 8 := by
  omega

/-- A k=8 longest cycle has at least 9 vertices, contradicting the
six-single-cycle bound. -/
theorem no_seven_site_three_single_case_at_k8 (c : Nat) (hc : 9 <= c)
    (h : 2 * (c - 4) <= c) : False := by
  omega

#print axioms six_single_cycle_bound
#print axioms no_seven_site_three_single_case_at_k8

/-- Switching a parallel track in either direction cannot increase a
maximum-weight tour, so the two track weights are equal. -/
theorem parallel_track_weights_equal (c r b : Nat)
    (hr : r <= c) (hb : b <= c)
    (switchRB : c - r + b <= c)
    (switchBR : c - b + r <= c) : r = b := by
  omega

/-- Equal positive parallel tracks are either both occupied (weight at
least two) or both unoccupied (unit weight). -/
theorem parallel_tracks_unit_if_not_both_occupied (r b : Nat)
    (hr : 1 <= r) (hb : 1 <= b) (heq : r = b)
    (hnot : ¬ (2 <= r ∧ 2 <= b)) : r = 1 ∧ b = 1 := by
  omega

#print axioms parallel_track_weights_equal
#print axioms parallel_tracks_unit_if_not_both_occupied
