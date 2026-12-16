import Std

/-! Exact local gadget checks plus the all-length chain score inequality.
    No native_decide, external axioms, or assumed numerical certificates. -/
namespace CubicCoreGadget101

def selected (m v : Nat) : Bool := m.testBit v

def independent (edges : List (Nat × Nat)) (m : Nat) : Bool :=
  edges.all (fun e => !(selected m e.1 && selected m e.2))

def size (n m : Nat) : Nat := ((List.range n).filter (selected m)).length

def gadgetEdges : List (Nat × Nat) :=
  [(0,3),(0,4),(1,4),(1,5),(2,5),(2,3),
   (3,6),(4,7),(5,8),(6,7),(7,8),(8,6)]

def localTarget (m : Nat) : Nat := if m % 8 == 7 then 4 else 3

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem gadget_upper : ((List.range 512).all (fun m =>
    !independent gadgetEdges m || decide (size 9 m ≤ localTarget m))) = true := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem gadget_every_port_pattern : ((List.range 8).all (fun p =>
    (List.range 512).any (fun m => independent gadgetEdges m &&
      (m % 8 == p) && (size 9 m == localTarget p)))) = true := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem gadget_baseline_omits_every_vertex : ((List.range 9).all (fun v =>
    (List.range 512).any (fun m => independent gadgetEdges m &&
      (m % 8 == 0) && (size 9 m == 3) && !selected m v))) = true := by decide

-- K4 with edge 0--1 subdivided by root 4.
def capEdges : List (Nat × Nat) := [(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,4)]

theorem cap_upper : ((List.range 32).all (fun m =>
    !independent capEdges m || decide (size 5 m ≤ 2))) = true := by decide

theorem cap_omits_every_vertex : ((List.range 5).all (fun v =>
    (List.range 32).any (fun m => independent capEdges m &&
      (size 5 m == 2) && !selected m v))) = true := by decide

-- Unrestricted number of primitive gadgets in a path.
def bit (b : Bool) : Nat := if b then 1 else 0

def ones : List Bool → Nat
  | [] => 0
  | b :: l => bit b + ones l

def allFull : List Bool → Bool
  | [] => true
  | b :: l => b && allFull l

def incident : List Bool → Nat
  | [] => 0
  | [_] => 0
  | b :: c :: l => bit (b || c) + incident (c :: l)

-- A proper nonempty set of full nodes of a path meets at least as many
-- internal edges as it has vertices; when all nodes are full, allow +1.
theorem chain_incidence (l : List Bool) : ones l ≤ incident l + bit (allFull l) := by
  induction l with
  | nil => decide
  | cons b l ih =>
    cases l with
    | nil => cases b <;> decide
    | cons c l =>
      cases b <;> cases c <;> cases h : allFull l <;>
        simp [ones,incident,allFull,bit,h] at ih ⊢ <;> omega

-- Score relative to 3 per primitive plus one per connector. If each active
-- edge is counted, in particular every edge incident to a full node, the
-- bonus is at most 1 (and 0 when an external port prevents all-full).
theorem chain_score_bound (l : List Bool) (active : Nat)
    (h : incident l ≤ active) : (ones l : Int) - (active : Int) ≤ bit (allFull l) := by
  have hh := chain_incidence l
  omega

theorem chain_missing_port (l : List Bool) (active : Nat)
    (h : incident l ≤ active) (missing : allFull l = false) : ones l ≤ active := by
  have hh := chain_incidence l
  simp [missing,bit] at hh
  omega

-- Add two dummy ports attached to the opposite endpoints of a K2. When
-- the chain is all-full both dummy ports are selected and qcount=0;
-- otherwise qcount≤1. A local cardinality optimum gains exactly one.
theorem balanced_score_bound (l : List Bool) (active qcount : Nat)
    (h : incident l ≤ active) (hq : qcount ≤ 1)
    (hfull : allFull l = true → qcount = 0) :
    (ones l : Int) - (active : Int) + (qcount : Int) ≤ 1 := by
  have hh := chain_incidence l
  cases e : allFull l
  · simp [e,bit] at hh
    omega
  · have hz := hfull e
    simp [e,bit] at hh
    omega

theorem balanced_opt_nonfull_selects_q (l : List Bool) (active qcount : Nat)
    (h : incident l ≤ active) (hq : qcount ≤ 1)
    (hmiss : allFull l = false)
    (hop : (ones l : Int) - (active : Int) + (qcount : Int) = 1) : qcount = 1 := by
  have hh := chain_missing_port l active h hmiss
  omega

-- A base weight larger than the total nonnegative deficits preserves
-- strict expansion whenever integer cardinalities strictly expand.
theorem deficit_expansion (M D a b da db : Int)
    (hM : D < M) (hD : 0 ≤ D) (hab : a+1 ≤ b)
    (ha : 0 ≤ da) (hb : db ≤ D) : M*a-da < M*b-db := by
  have hm : 0 ≤ M := by omega
  have hh : M*(a+1) ≤ M*b := Int.mul_le_mul_of_nonneg_left hab hm
  rw [Int.mul_add,Int.mul_one] at hh
  omega

theorem deficit_cardinality (M D a b da db : Int)
    (hM : D < M) (hD : 0 ≤ D) (hab : a+1 ≤ b)
    (ha : 0 ≤ da) (hb : db ≤ D) : M*a-da < M*b-db :=
  deficit_expansion M D a b da db hM hD hab ha hb

#print axioms balanced_score_bound
#print axioms balanced_opt_nonfull_selects_q
#print axioms deficit_expansion
#print axioms deficit_cardinality
#print axioms gadget_upper
#print axioms gadget_every_port_pattern
#print axioms gadget_baseline_omits_every_vertex
#print axioms cap_upper
#print axioms cap_omits_every_vertex
#print axioms chain_incidence
#print axioms chain_score_bound
#print axioms chain_missing_port
end CubicCoreGadget101
