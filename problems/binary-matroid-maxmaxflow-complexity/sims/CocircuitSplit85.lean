import Std

namespace CocircuitSplit85

abbrev Port := Nat × Nat
abbrev Edge := Nat × Nat
abbrev Equation := Bool × List Port
abbrev Bits := Port → Bool

def bit (b : Bool) : Nat := if b then 1 else 0
def diff (a b : Bool) : Nat := bit (xor a b)
def parity (x : Bits) : List Port → Bool
  | [] => false
  | p :: P => xor (x p) (parity x P)

def changed (x y : Bits) (P : List Port) : Nat := (P.map fun p => diff (x p) (y p)).sum

def eqCost (x : Bits) (e : Equation) : Nat := diff (parity x e.2) e.1

def totalCost (x : Bits) (E : List Equation) : Nat := (E.map (eqCost x)).sum

def allPorts (E : List Equation) : List Port := E.flatMap Prod.snd

theorem diff_triangle (a b c : Bool) : diff a c ≤ diff a b + diff b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem xor_charge (a b c d : Bool) : diff (xor a b) (xor c d) ≤ diff a c + diff b d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem parity_charge (x y : Bits) (P : List Port) :
    diff (parity x P) (parity y P) ≤ changed x y P := by
  induction P with
  | nil => simp [parity, changed, diff, bit]
  | cons p P ih =>
    have h := xor_charge (x p) (parity x P) (y p) (parity y P)
    simp [parity, changed] at *
    omega

theorem diff_comm (a b : Bool) : diff a b = diff b a := by
  cases a <;> cases b <;> decide

theorem equation_charge (x y : Bits) (e : Equation) :
    eqCost y e ≤ eqCost x e + changed x y e.2 := by
  have h := diff_triangle (parity y e.2) (parity x e.2) e.1
  rw [diff_comm (parity y e.2) (parity x e.2)] at h
  have h' := parity_charge x y e.2
  unfold eqCost
  omega

theorem total_equation_charge (x y : Bits) (E : List Equation) :
    totalCost y E ≤ totalCost x E + changed x y (allPorts E) := by
  induction E with
  | nil => simp [totalCost, allPorts, changed]
  | cons e E ih =>
    have h := equation_charge x y e
    simp [totalCost, changed, allPorts, List.sum_append] at *
    omega

def canon (u v : Nat) : Edge := if u ≤ v then (u,v) else (v,u)
def edgeCost (z : Nat → Bool) (e : Edge) : Nat := diff (z e.1) (z e.2)
def edgeSum (z : Nat → Bool) (E : List Edge) : Nat := (E.map (edgeCost z)).sum

theorem canon_cost (z : Nat → Bool) (u v : Nat) : edgeCost z (canon u v) = diff (z u) (z v) := by
  unfold canon
  split <;> simp [edgeCost, diff_comm]

def pathEnd (u : Nat) : List Nat → Nat
  | [] => u
  | v :: vs => pathEnd v vs

def pathEdges (u : Nat) : List Nat → List Edge
  | [] => []
  | v :: vs => canon u v :: pathEdges v vs

theorem path_charge (z : Nat → Bool) (u : Nat) (P : List Nat) :
    diff (z u) (z (pathEnd u P)) ≤ edgeSum z (pathEdges u P) := by
  induction P generalizing u with
  | nil => cases h : z u <;> simp [pathEnd, pathEdges, edgeSum, diff, bit, h]
  | cons v P ih =>
    have h := diff_triangle (z u) (z v) (z (pathEnd v P))
    have h' := ih v
    simp [pathEnd, pathEdges, edgeSum, canon_cost] at *
    omega

structure Route where
  start : Nat
  next : List Nat

def routeEdges (r : Route) : List Edge := pathEdges r.start r.next

def routeEndsDiffer (z : Nat → Bool) (r : Route) : Prop := z r.start ≠ z (pathEnd r.start r.next)

theorem differing_route_charge (z : Nat → Bool) (r : Route) (h : routeEndsDiffer z r) :
    1 ≤ edgeSum z (routeEdges r) := by
  have h' := path_charge z r.start r.next
  unfold routeEndsDiffer at h
  unfold routeEdges
  cases ha : z r.start <;> cases hb : z (pathEnd r.start r.next) <;> simp [ha, hb, diff, bit] at h h' ⊢ <;> omega

theorem all_routes_charge (z : Nat → Bool) (R : List Route)
    (h : ∀ r ∈ R, routeEndsDiffer z r) :
    R.length ≤ edgeSum z (R.flatMap routeEdges) := by
  induction R with
  | nil => simp [edgeSum]
  | cons r R ih =>
    have hr := differing_route_charge z r (h r (List.mem_cons_self))
    have hi := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp [edgeSum, List.sum_append] at *
    omega

theorem perm_sum_nat {a b : List Nat} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- The literal undirected edge list of the routed paths is a submultiset of
-- the equality edges: this is exactly the edge-disjointness obligation.
theorem disjoint_paths_charge (z : Nat → Bool) (R : List Route) (rest G : List Edge)
    (h : ∀ r ∈ R, routeEndsDiffer z r)
    (disjoint : (R.flatMap routeEdges ++ rest).Perm G) :
    R.length ≤ edgeSum z G := by
  have h' := all_routes_charge z R h
  have hp := perm_sum_nat (disjoint.map (edgeCost z))
  simp [List.sum_append] at hp
  unfold edgeSum at *
  omega

def uniform (y : Nat → Bool) : Bits := fun p => y p.1

def portBits (z : Nat → Bool) (terminal : Port → Nat) : Bits := fun p => z (terminal p)

def markedCost (z : Nat → Bool) (terminal : Port → Nat) (E : List Equation) (G : List Edge) : Nat :=
  totalCost (portBits z terminal) E + edgeSum z G

-- This handles arbitrary equation sizes and numbers of variables. Each
-- changed occurrence is charged to a distinct path with opposite endpoints.
theorem rounded_cost (z y : Nat → Bool) (terminal : Port → Nat) (E : List Equation) (G : List Edge)
    (R : List Route) (rest : List Edge)
    (h : ∀ r ∈ R, routeEndsDiffer z r)
    (disjoint : (R.flatMap routeEdges ++ rest).Perm G)
    (cover : changed (portBits z terminal) (uniform y) (allPorts E) = R.length) :
    totalCost (uniform y) E ≤ markedCost z terminal E G := by
  have h' := disjoint_paths_charge z R rest G h disjoint
  have he := total_equation_charge (portBits z terminal) (uniform y) E
  rw [cover] at he
  unfold markedCost
  omega

theorem extension_exact (z y : Nat → Bool) (terminal : Port → Nat) (E : List Equation) (G : List Edge)
    (ports : ∀ p, z (terminal p) = y p.1)
    (eqzero : ∀ e ∈ G, z e.1 = z e.2) :
    markedCost z terminal E G = totalCost (uniform y) E := by
  have hp : portBits z terminal = uniform y := by funext p; exact ports p
  have hg : edgeSum z G = 0 := by
    induction G with
    | nil => rfl
    | cons e G ih =>
      have he := eqzero e List.mem_cons_self
      have h' := ih (fun f hf => eqzero f (List.mem_cons_of_mem _ hf))
      cases hz : z e.2 <;> simp [edgeSum, edgeCost, diff, bit, he, hz] at *
      all_goals exact h'
  simp [markedCost, hp, hg]

-- Exact scalar threshold transfer once the explicitly routed terminal graph
-- and uniform extension are provided. No bound on equation lengths is used.
theorem marked_threshold (terminal : Port → Nat) (E : List Equation) (G : List Edge) (t : Nat)
    (routing : ∀ z : Nat → Bool, ∃ (y : Nat → Bool) (R : List Route) (rest : List Edge),
      (∀ r ∈ R, routeEndsDiffer z r) ∧ (R.flatMap routeEdges ++ rest).Perm G ∧
      changed (portBits z terminal) (uniform y) (allPorts E) = R.length)
    (extension : ∀ y : Nat → Bool, ∃ z : Nat → Bool,
      (∀ p, z (terminal p) = y p.1) ∧ (∀ e ∈ G, z e.1 = z e.2)) :
    (∃ z, markedCost z terminal E G ≤ t) ↔ ∃ y, totalCost (uniform y) E ≤ t := by
  constructor
  · rintro ⟨z, hz⟩
    obtain ⟨y,R,rest,h,disjoint,cover⟩ := routing z
    exact ⟨y, Nat.le_trans (rounded_cost z y terminal E G R rest h disjoint cover) hz⟩
  · rintro ⟨y, hy⟩
    obtain ⟨z,hp,hg⟩ := extension y
    exact ⟨z, by rwa [extension_exact z y terminal E G hp hg]⟩

-- The original affine equation is represented by a homogeneous prefix chain
-- and a final unary check with the prescribed right-hand side.
def foldParity : List Bool → Bool
  | [] => false
  | a :: L => xor a (foldParity L)

def prefixCost (prev rhs : Bool) : List (Bool × Bool) → Nat
  | [] => diff prev rhs
  | (a,z) :: L => diff (xor prev a) z + prefixCost z rhs L

def prefixPairs (prev : Bool) : List Bool → List (Bool × Bool)
  | [] => []
  | a :: L => (a,xor prev a) :: prefixPairs (xor prev a) L

theorem xor_assoc (a b c : Bool) : xor (xor a b) c = xor a (xor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem diff_xor_right (a b c : Bool) : diff (xor a c) (xor b c) = diff a b := by
  cases a <;> cases b <;> cases c <;> rfl

theorem prefix_lower (prev rhs : Bool) (L : List (Bool × Bool)) :
    diff (xor prev (foldParity (L.map Prod.fst))) rhs ≤ prefixCost prev rhs L := by
  induction L generalizing prev with
  | nil => simp [foldParity, prefixCost]
  | cons p L ih =>
    obtain ⟨a,z⟩ := p
    have h := diff_triangle (xor (xor prev a) (foldParity (L.map Prod.fst)))
      (xor z (foldParity (L.map Prod.fst))) rhs
    rw [diff_xor_right] at h
    have hi := ih z
    simp only [List.map_cons, prefixCost, foldParity]
    rw [← xor_assoc]
    omega

theorem prefix_inputs (prev : Bool) (L : List Bool) :
    (prefixPairs prev L).map Prod.fst = L := by
  induction L generalizing prev with
  | nil => rfl
  | cons a L ih => simp [prefixPairs, ih]

theorem prefix_exact (prev rhs : Bool) (L : List Bool) :
    prefixCost prev rhs (prefixPairs prev L) = diff (xor prev (foldParity L)) rhs := by
  induction L generalizing prev with
  | nil => cases prev <;> rfl
  | cons a L ih =>
    simp only [prefixPairs, prefixCost, ih, foldParity]
    rw [← xor_assoc]
    cases xor prev a <;> simp [diff, bit]

-- Local six-column portion of the anchored wheel; separator spokes and
-- cross-rim edges contribute only additional nonnegative cost.
def wheelLocal (a x y : Bool) : Nat :=
    bit x + bit y + bit (xor x y) + bit a + bit (xor a x) + bit (xor a y)

theorem wheel_local_lower (a x y : Bool) : 3 * bit a ≤ wheelLocal a x y := by
  cases a <;> cases x <;> cases y <;> decide

theorem wheel_local_exact (a : Bool) : wheelLocal a false false = 3 * bit a := by
  cases a <;> decide

def wheelSum : List (Bool × Bool × Bool) → Nat
  | [] => 0
  | (a,x,y) :: L => wheelLocal a x y + wheelSum L

def oldWeight (L : List (Bool × Bool × Bool)) : Nat := (L.map fun p => bit p.1).sum

theorem wheel_sum_lower (L : List (Bool × Bool × Bool)) : 3 * oldWeight L ≤ wheelSum L := by
  induction L with
  | nil => decide
  | cons p L ih =>
    obtain ⟨a,x,y⟩ := p
    have h := wheel_local_lower a x y
    simp [wheelSum, oldWeight] at *
    omega

theorem wheel_sum_exact (L : List Bool) :
    wheelSum (L.map fun a => (a,false,false)) = 3 * (L.map bit).sum := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [wheelSum, wheel_local_exact, ih]; omega

theorem exact_shift_threshold (d k : Nat) : 3 + 3*d ≤ 3 + 3*k ↔ d ≤ k := by omega

#print axioms parity_charge
#print axioms total_equation_charge
#print axioms path_charge
#print axioms disjoint_paths_charge
#print axioms rounded_cost
#print axioms extension_exact
#print axioms marked_threshold
#print axioms prefix_lower
#print axioms prefix_exact
#print axioms wheel_sum_lower
#print axioms wheel_sum_exact
#print axioms exact_shift_threshold

end CocircuitSplit85
