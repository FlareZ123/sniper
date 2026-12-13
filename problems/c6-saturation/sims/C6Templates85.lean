import Std

namespace C6Templates85
abbrev Edge := Nat × Nat
abbrev Graph := List Edge

def neighbors (g : Graph) (u : Nat) : List Nat :=
  g.filterMap fun (a,b) => if a == u then some b else if b == u then some a else none

def path (g : Graph) (v : Nat) : Nat → Nat → List Nat → Bool
  | 0, u, _ => u == v
  | d+1, u, seen => (neighbors g u).any fun w =>
      !(seen.contains w) && path g v d w (w::seen)

def validAdd (g : Graph) (u v : Nat) : Bool := !(path g v 5 u [u])

def cross (k j : Nat) (g : Graph) : List Graph :=
  (if j == 0 then [0] else [0,1]).flatMap fun a =>
    (if k == 1 then [0] else [0,1]).filterMap fun b =>
      let u := 2*k+a
      let v := 2*j+b
      if validAdd g u v then some ((u,v)::g) else none

def extend (k : Nat) (g : Graph) : List Graph :=
  (List.range k).foldl (fun gs j => gs.flatMap (cross k j)) [[(2*k,2*k+1)] ++ g]

def layers : Nat → List Graph
  | 0 => [[(0,1)]]
  | n+1 => (layers n).flatMap (extend (n+1))

def fiveGraph : Graph :=
  [(8,6),(8,4),(8,2),(8,0),(8,9),(6,4),(6,2),(6,0),(6,7),
   (4,2),(4,0),(4,5),(2,0),(2,3),(0,1)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem layer_counts : (List.range 6).map (fun n => (layers n).length) = [1,1,7,28,1,0] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_unique : layers 4 = [fiveGraph] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_empty : layers 5 = [] := by decide

#print axioms layer_counts
#print axioms five_unique
#print axioms six_empty

end C6Templates85

namespace C6Templates85

def complement (a : Nat) := (List.range 4).foldl (fun r i => if a.testBit i then r + 2^(3-i) else r) 0

def compatible (a b : Nat) : Bool := (a &&& complement b) != 0

def profiles : List Nat := (List.range 15).map (·+1)

def certs (radiusTwo : Bool) : List (List Nat) :=
  let ps := profiles.filter fun a => !radiusTwo || (a &&& 3) != 0
  (ps.filterMap fun a => if compatible a a then none else some [a]) ++
  (ps.flatMap fun a => ps.filterMap fun b =>
    if a < b && compatible a a && compatible b b && !compatible a b then some [a,b] else none)

def fits (p q : List Nat) : Bool := p.all fun a => q.all fun b => compatible a b

def cliques : List (List Nat) → List (List (List Nat))
  | [] => [[]]
  | p::ps => let cs := cliques ps
             cs ++ (cs.filterMap fun c => if c.all (fits p) then some (p::c) else none)

def maxSize (r : Bool) : Nat := ((cliques (certs r)).map List.length).foldl max 0

theorem profile_certificate_list : certs false = [[1],[2],[3],[4],[5],[8],[10],[12],[6,9]] := by decide

theorem profile_limit : maxSize false = 5 := by decide

theorem radius_two_profile_limit : maxSize true = 4 := by decide

-- A path joining private-depth-two vertices via one common port has length 4;
-- via any other common port it has length >=6. Via two distinct ports, if at
-- most one is the selected common port, the arm sum is >=5 plus >=1 outside.
theorem same_port_bad (a b : Nat) (h : (a = 2 ∧ b = 2) ∨ (a ≥ 3 ∧ b ≥ 3)) : a+b ≠ 5 := by omega

theorem distinct_port_bad (a b l : Nat) (ha : a ≥ 2) (hb : b ≥ 2)
    (h : a ≥ 3 ∨ b ≥ 3) (hl : l ≥ 1) : a+b+l ≠ 5 := by omega

theorem private_ports_force_edge (a b l : Nat) (ha : a ≥ 2) (hb : b ≥ 2)
    (hl : l ≥ 1) (hs : a+b+l=5) : a=2 ∧ b=2 ∧ l=1 := by omega

-- Arithmetic after the improved 1/6 discharging estimate and 1 neutral Y.
def T : Nat := 290
def F : Nat := 1 + T * ((List.range 5).map fun i => (T-1)^i).sum
def M : Nat := 1 + T * ((List.range 3).map fun i => (T-1)^i).sum
def K0 : Nat := 3*F+146+5*M*(3*T-3)
def branchBound (J t : Nat) : Nat :=
  (T*((31+6*T)*(K0+2*t)+6*F+6*J-5)+62*(J+75+t))/(T-248)
def C (J t : Nat) : Nat := max F (9*branchBound J t+2*J+228+3*t)
def L2 (K : Nat) : Nat := C (K+40) (K+9) + (K+23)*C (K+2) 1
def B (K : Nat) : Nat := C (K+40) (K+9) + (K+23)*L2 (K+2)

theorem constants : F = 2029993858091 ∧ M = 24305191 ∧ K0 = 6195344577404 := by decide

theorem cutoff : B 4 = 553576877138119670473 := by decide

theorem center_cut_dominated (K c l : Nat) (hc : 2 ≤ c) : 2+(K+8)*l ≤ c+(K+23)*l := by
  exact Nat.add_le_add hc (Nat.mul_le_mul_right l (by omega))

-- Literal order-nine seed, in the notation of A8's witness checker.
def H : Graph := [(0,1),(1,2),(2,4),(0,3),(3,4),(3,5),(3,6),(5,6),(6,7),(4,7),(6,8),(4,8)]
def satCheck (n : Nat) (g : Graph) : Bool :=
  (List.range n).all fun u => (List.range n).all fun v =>
    if u == v then true else path g v 5 u [u] == !( (neighbors g u).contains v)

theorem seed_sat : satCheck 9 H = true := by decide

theorem seed_radius : (List.range 9).all (fun v => v == 3 || path H v 1 3 [3] || path H v 2 3 [3]) = true := by decide

#print axioms profile_certificate_list
#print axioms profile_limit
#print axioms radius_two_profile_limit
#print axioms same_port_bad
#print axioms distinct_port_bad
#print axioms private_ports_force_edge
#print axioms constants
#print axioms cutoff
#print axioms center_cut_dominated
#print axioms seed_sat
#print axioms seed_radius
end C6Templates85
