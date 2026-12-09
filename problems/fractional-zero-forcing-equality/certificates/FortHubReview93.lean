import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FortHubReview93

-- Vertex order: a,b,c,x,y,u1,u2,u3,v1,v2,v3.
abbrev V := Fin 11
abbrev J := Fin 4

def neighbors : V → List V
  | 0 => [1,2,3,5]
  | 1 => [0,2,4,8]
  | 2 => [0,1,7,10]
  | 3 => [0]
  | 4 => [1]
  | 5 => [0,6]
  | 6 => [5,7]
  | 7 => [6,2]
  | 8 => [1,9]
  | 9 => [8,10]
  | _ => [9,2]

def Adj (u v : V) : Prop := v ∈ neighbors u
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (v ∈ neighbors u))

def member (m : Nat) (v : V) : Bool := m.testBit v.val

def maskFort (m : Nat) : Bool := m != 0 && (List.finRange 11).all (fun v =>
  member m v || ((neighbors v).filter (member m)).length != 1)

def allForts : List Nat := (List.range 2048).filter maskFort

def disjointMasks (a b : Nat) : Bool := (a &&& b) == 0

def witnesses : J → Nat
  | 0 => 932 -- c,u1,u3,v1,v2
  | 1 => 1380 -- c,u1,u2,v1,v3
  | 2 => 217 -- a,u2,u3,x,y
  | _ => 1562 -- b,v2,v3,x,y

theorem graph_simple : (∀ v, ¬ Adj v v) ∧ (∀ v w, Adj v w ↔ Adj w v) := by decide
theorem allForts_size : allForts.length = 164 := by decide
theorem allForts_intersect : allForts.all (fun a => allForts.all (fun b => !(disjointMasks a b))) = true := by decide

theorem pair_intersect (a b : Nat) (ha : a < 2048) (hb : b < 2048)
    (hfa : maskFort a = true) (hfb : maskFort b = true) : disjointMasks a b = false := by
  have hma : a ∈ allForts := by
    simp [allForts, List.mem_filter, ha, hfa]
  have hmb : b ∈ allForts := by
    simp [allForts, List.mem_filter, hb, hfb]
  have h := List.all_eq_true.mp allForts_intersect a hma
  have hh := List.all_eq_true.mp h b hmb
  simpa using hh

theorem witnesses_forts : ∀ j, maskFort (witnesses j) = true := by decide
theorem port_safe : ∀ j, member (witnesses j) 3 = member (witnesses j) 4 := by decide
theorem load_bound : ∀ v, ((List.finRange 4).filter (fun j => member (witnesses j) v)).length ≤ 2 := by decide

-- Every scaled nonnegative cover of the four witnesses has mass at least 2.
theorem fractional_bound (w : V → Nat) (d : Nat)
    (h : ∀ j, d ≤ ((List.finRange 11).filter (member (witnesses j)) |>.map w).sum) :
    2*d ≤ ((List.finRange 11).map w).sum := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have l0 : (List.finRange 11).filter (member (witnesses 0)) = ([2,5,7,8,9] : List V) := by decide
  have l1 : (List.finRange 11).filter (member (witnesses 1)) = ([2,5,6,8,10] : List V) := by decide
  have l2 : (List.finRange 11).filter (member (witnesses 2)) = ([0,3,4,6,7] : List V) := by decide
  have l3 : (List.finRange 11).filter (member (witnesses 3)) = ([1,3,4,9,10] : List V) := by decide
  have lall : List.finRange 11 = ([0,1,2,3,4,5,6,7,8,9,10] : List V) := by decide
  rw [l0] at h0; rw [l1] at h1; rw [l2] at h2; rw [l3] at h3
  rw [lall]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at h0 h1 h2 h3 ⊢
  omega

-- Direct forcing replay; each step must leave exactly its target white.
def forceStep (blue : Nat) (e : V × V) : Option Nat :=
  if member blue e.1 && ((neighbors e.1).filter (fun v => !(member blue v))) == [e.2]
  then some (blue ||| (1 <<< e.2.val)) else none

def forceTrace : List (V × V) := [(3,0),(5,6),(6,7),(7,2),(0,1),(2,10),(10,9),(9,8),(1,4)]

theorem forcing_pair : forceTrace.foldlM forceStep ((1 <<< 3) ||| (1 <<< 5)) = some 2047 := by decide

#print axioms graph_simple
#print axioms allForts_size
#print axioms allForts_intersect
#print axioms pair_intersect
#print axioms witnesses_forts
#print axioms port_safe
#print axioms load_bound
#print axioms fractional_bound
#print axioms forcing_pair

end FortHubReview93
