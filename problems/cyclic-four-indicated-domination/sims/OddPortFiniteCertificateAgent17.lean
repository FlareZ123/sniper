import Std

/-!
Finite ingredients of the odd-port-cycle construction, Agent 17.

K vertices 0,1,2,3 are the original K4 vertices. Vertices 4,5,6,7,8,9
subdivide edges 01,02,03,12,13,23, respectively. Vertex 10 is the port
joining subdivisions 02 and 13; vertex 11 joins subdivisions 03 and 12.
The four degree-two boundary vertices of K are 4,9,10,11.

The certificate checks every one of the 4096 subsets of this labeled K,
and the eight activation words on a directed cycle of length three. All
closed decisions use the Lean kernel. No universal assembly theorem,
unrestricted game value, or external priority assertion is formalized.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option Elab.async false

namespace OddPortFiniteCertificateAgent17

def hasBit (mask index : Nat) : Bool := ((mask >>> index) % 2) == 1

def allBelow (p : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => allBelow p n && p n

private theorem and_left (a b : Bool) (h : (a && b) = true) : a = true := by
  cases a with
  | false => cases h
  | true => rfl

private theorem and_right (a b : Bool) (h : (a && b) = true) : b = true := by
  cases a with
  | false => cases h
  | true => exact h

theorem allBelow_sound (p : Nat → Bool) (n : Nat) :
    allBelow p n = true → ∀ m, m < n → p m = true := by
  induction n with
  | zero =>
    intro h m hm
    exact False.elim (Nat.not_lt_zero m hm)
  | succ n ih =>
    intro h m hm
    change (allBelow p n && p n) = true at h
    have hleft := and_left (allBelow p n) (p n) h
    have hright := and_right (allBelow p n) (p n) h
    cases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with
    | inl hlt => exact ih hleft m hlt
    | inr heq => cases heq; exact hright

def kEdges : List (Nat × Nat) :=
  [(0,4), (1,4), (0,5), (2,5), (0,6), (3,6),
   (1,7), (2,7), (1,8), (3,8), (2,9), (3,9),
   (10,5), (10,8), (11,6), (11,7)]

def kPorts : List Nat := [4,9,10,11]

def subsetSize (mask : Nat) : Nat :=
  (List.range 12).foldl (fun n i => n + if hasBit mask i then 1 else 0) 0

def cutSize (mask : Nat) : Nat :=
  kEdges.foldl (fun n edge =>
    n + if hasBit mask edge.1 != hasBit mask edge.2 then 1 else 0) 0

def portCount (mask : Nat) : Nat :=
  kPorts.foldl (fun n i => n + if hasBit mask i then 1 else 0) 0

def rootedBoundary (mask : Nat) : Nat := cutSize mask + portCount mask

def checkRootedCut (mask : Nat) : Bool :=
  decide (subsetSize mask < 2 ∨ 4 ≤ rootedBoundary mask)

def degree (vertex : Nat) : Nat :=
  kEdges.foldl (fun n edge =>
    n + if vertex == edge.1 || vertex == edge.2 then 1 else 0) 0

theorem exact_degree_pattern :
    (List.range 12).all (fun i =>
      degree i == if kPorts.contains i then 2 else 3) = true := by
  decide +kernel

theorem full_vertex_and_port_counts :
    subsetSize 4095 = 12 ∧ cutSize 4095 = 0 ∧ portCount 4095 = 4 := by
  decide +kernel

theorem all_rooted_cut_rows :
    allBelow checkRootedCut 4096 = true := by
  decide +kernel

theorem rooted_cut_bound (mask : Nat) (hmask : mask < 4096)
    (hsize : 2 ≤ subsetSize mask) : 4 ≤ rootedBoundary mask := by
  have hrow : checkRootedCut mask = true :=
    allBelow_sound checkRootedCut 4096 all_rooted_cut_rows mask hmask
  have hcase : subsetSize mask < 2 ∨ 4 ≤ rootedBoundary mask :=
    of_decide_eq_true hrow
  cases hcase with
  | inl h => exact False.elim (Nat.not_lt_of_ge hsize h)
  | inr h => exact h

def freeCrossPorts (word : Nat) : Nat :=
  (List.range 3).foldl (fun n i =>
    n + if hasBit word i && !(hasBit word ((i+1)%3)) then 1 else 0) 0

def mandatoryCrossPorts (word : Nat) : Nat := 3 - freeCrossPorts word

def checkActivation (word : Nat) : Bool :=
  decide (2 ≤ mandatoryCrossPorts word)

theorem all_three_core_activation_words :
    allBelow checkActivation 8 = true := by
  decide +kernel

theorem three_core_mandatory_bound (word : Nat) (hword : word < 8) :
    2 ≤ mandatoryCrossPorts word := by
  have hrow : checkActivation word = true :=
    allBelow_sound checkActivation 8 all_three_core_activation_words word hword
  exact of_decide_eq_true hrow

#print axioms exact_degree_pattern
#print axioms allBelow_sound
#print axioms full_vertex_and_port_counts
#print axioms all_rooted_cut_rows
#print axioms rooted_cut_bound
#print axioms all_three_core_activation_words
#print axioms three_core_mandatory_bound

end OddPortFiniteCertificateAgent17
