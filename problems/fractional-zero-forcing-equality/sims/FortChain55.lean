import Std

namespace FortChain55

-- Vertex order a,b,c,x,y,u1,u2,u3,v1,v2,v3.
def edges : List (Nat × Nat) := [(0,1),(1,2),(2,0),(0,3),(1,4),
  (0,5),(5,6),(6,7),(7,2),(1,8),(8,9),(9,10),(10,2)]
def adj (u v : Nat) : Bool := edges.contains (u,v) || edges.contains (v,u)
def members (mask : Nat) : List Nat := (List.range 11).filter (fun v => mask.testBit v)
def neigh (v mask : Nat) : Nat := ((members mask).filter (adj v)).length
def fort (m : Nat) : Bool := m != 0 && (List.range 11).all (fun v => m.testBit v || neigh v m != 1)
def forts : List Nat := (List.range 2048).filter fort
def maskOf (xs : List Nat) : Nat := (xs.map (fun v => 2^v)).sum
def witnesses : List Nat := [[2,5,7,8,9],[2,5,6,8,10],[0,6,7,3,4],[1,9,10,3,4]].map maskOf

theorem literal_graph : (List.range 11).all (fun v => !adj v v && (List.range 11).all (fun u => adj u v == adj v u)) = true := by decide +kernel

theorem four_forts : witnesses.all fort = true := by decide +kernel

theorem load_bound : (List.range 11).all (fun v => (witnesses.filter (fun m => m.testBit v)).length <= 2) = true := by decide +kernel

theorem port_compatibility : witnesses.all (fun m => m.testBit 3 == m.testBit 4) = true := by decide +kernel

theorem pair_intersect : forts.all (fun a => forts.all (fun b => a &&& b != 0)) = true := by decide +kernel
def trace : List (Nat × Nat) := [(3,0),(5,6),(6,7),(7,2),(0,1),(2,10),(10,9),(9,8),(1,4)]
def forceOK (m : Nat) (uv : Nat × Nat) : Bool :=
  m.testBit uv.1 && !m.testBit uv.2 && adj uv.1 uv.2 &&
  (((List.range 11).filter (fun v => adj uv.1 v && !m.testBit v)) == [uv.2])
def run (m : Nat) : List (Nat × Nat) → Option Nat
  | [] => some m
  | uv::rest => if forceOK m uv then run (m ||| (2^uv.2)) rest else none

theorem forcing_trace : run (maskOf [3,5]) trace = some 2047 := by decide +kernel

-- Abstract exact left-prefix implication. C j is connector membership,
-- E j means nonempty copy trace, and H j is hub membership.
theorem connector_empty_prefix (C E : Nat → Prop) (i : Nat)
    (hc0 : ¬ C 0) (hstep : ∀ j, ¬ E j → C (j+1) → C j)
    (he : ∀ j, j < i → ¬ E j) : ¬ C i := by
  induction i with
  | zero => exact hc0
  | succ i ih =>
    intro hi
    have hEi : ¬ E i := he i (by omega)
    have hp : ¬ C i := ih (fun j hj => he j (by omega))
    exact hp (hstep i hEi hi)

theorem first_touched_copy_has_no_hub (C E H : Nat → Prop) (i : Nat)
    (hc0 : ¬ C 0) (hstep : ∀ j, ¬ E j → C (j+1) → C j)
    (hHub : ∀ j, H j → E j) (hfirst : H 0 → C 0)
    (hprev : ∀ j, H (j+1) → ¬ H j → C (j+1))
    (he : ∀ j, j < i → ¬ E j) : ¬ H i := by
  intro hi
  cases i with
  | zero => exact hc0 (hfirst hi)
  | succ j =>
    have heprev : ¬ E j := he j (by omega)
    have hhprev : ¬ H j := fun hj => heprev (hHub j hj)
    exact connector_empty_prefix C E (j+1) hc0 hstep he (hprev j hi hhprev)

theorem no_backbone_support_without_copies (C E H : Nat → Prop) (k : Nat)
    (hc0 : ¬ C 0) (hstep : ∀ j, ¬ E j → C (j+1) → C j)
    (hHub : ∀ j, H j → E j) (he : ∀ j, j < k → ¬ E j) :
    (∀ j, j ≤ k → ¬ C j) ∧ (∀ j, j < k → ¬ H j) := by
  constructor
  · intro j hj
    exact connector_empty_prefix C E j hc0 hstep (fun l hl => he l (by omega))
  · intro j hj hh
    exact he j hj (hHub j hh)

-- If a fort avoids the connector c0, it has a nonempty trace and the first
-- touched copy has no hub. The actual graph predicates imply the hypotheses.

#print axioms literal_graph
#print axioms four_forts
#print axioms load_bound
#print axioms port_compatibility
#print axioms pair_intersect
#print axioms forcing_trace
#print axioms connector_empty_prefix
#print axioms first_touched_copy_has_no_hub
#print axioms no_backbone_support_without_copies

end FortChain55
