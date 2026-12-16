import Std
namespace ThreeShell107

def row (a b c d : Nat) : List Nat := [a,a,b,c,d,d]
def row7 (a b c d : Nat) : List Nat := [a,a,b,b,c,d,d]

theorem pair_swap (a b c d : Nat) : (row a b c d).Perm (row d b c a) := by
  simp [row, List.perm_iff_count, List.count_cons, Nat.add_comm, Nat.add_left_comm]

theorem single_swap (a b c d : Nat) : (row a b c d).Perm (row a c b d) := by
  simp [row, List.perm_iff_count, List.count_cons, Nat.add_comm, Nat.add_left_comm]

theorem pair_swap7 (a b c d : Nat) : (row7 a b c d).Perm (row7 d b c a) := by
  simp [row7, List.perm_iff_count, List.count_cons, Nat.add_comm, Nat.add_left_comm]

-- A's penultimate stem row is matched to the newly exposed connector root of B.
theorem bridge_switch (h d s t ell : Nat) (heq : t+ell=h+d+1) (ht : 2<=t) :
  (row (h+d+2+s+1) (s+1+2) (1+1) (t-1+ell)).Perm
  (row (h+d) (s+3) 2 (s+t+ell+2)) := by
  have ha : t-1+ell = h+d := by omega
  have hb : s+t+ell+2 = h+d+2+s+1 := by omega
  rw [ha,hb]
  exact pair_swap _ _ _ _

-- Stem reflection reverses the old s-1 internal roots, and swaps the two equal-depth pairs.
theorem stem_switch (h d s t ell z : Nat) (heq : t+ell=h+d+1)
    (hz : 1<=z) (hz' : z<s) :
  (row (h+d+2+z) (z+2) (s-z+1) (s-z+t+ell)).Perm
  (row (h+d+1+(s-z)) (s+2-(s-z)) ((s-z)+1) (s+1-(s-z)+t+ell)) := by
  have ha : s-z+t+ell = h+d+1+(s-z) := by omega
  have hb : s+1-(s-z)+t+ell = h+d+2+z := by omega
  have hc : s+2-(s-z) = z+2 := by omega
  rw [ha,hb,hc]
  exact pair_swap _ _ _ _

-- The three free pentagon vertices, 1,3,4, are paired with 1,4,3.
theorem pentagon_one (h d s t ell : Nat) (heq : t+ell=h+d+1) (ht : 2<=t) :
  (row7 (h+d+1) 2 (s+2) (s+t+ell+1)).Perm
  (row7 (h+d+s+2) 2 (s+2) (1+(t-1)+ell)) := by
  have ha : s+t+ell+1 = h+d+s+2 := by omega
  have hb : 1+(t-1)+ell = h+d+1 := by omega
  rw [ha,hb]
  exact pair_swap7 _ _ _ _

theorem pentagon_three (h d s t ell : Nat) (heq : t+ell=h+d+1) (ht : 2<=t) :
  (row (h+d+2) 2 (s+2) (s+t+ell+1)).Perm
  (row (h+d+s+2) 2 (s+2) (2+(t-1)+ell)) := by
  have ha : s+t+ell+1 = h+d+s+2 := by omega
  have hb : 2+(t-1)+ell = h+d+2 := by omega
  rw [ha,hb]
  exact pair_swap _ _ _ _

theorem pentagon_four (h d s t ell : Nat) (heq : t+ell=h+d+1) (ht : 2<=t) :
  (row (h+d+1) 2 (s+3) (s+t+ell+2)).Perm
  (row (h+d+s+3) 2 (s+3) (1+(t-1)+ell)) := by
  have ha : s+t+ell+2 = h+d+s+3 := by omega
  have hb : 1+(t-1)+ell = h+d+1 := by omega
  rw [ha,hb]
  exact pair_swap _ _ _ _

-- The remaining t-2 stem roots keep their double-depth pairs, exchanging one fake and one true leaf.
theorem long_stem (h d s t ell y : Nat) (hy : 2<=y) (hy' : y<t) :
  (row (h+d+2+s+y) (s+y+2) (y+1) (t-y+ell)).Perm
  (row (h+d+s+3+(y-1)) ((y-1)+2) (s+3+(y-1)) ((t-1)-(y-1)+ell)) := by
  have ha : h+d+s+3+(y-1) = h+d+2+s+y := by omega
  have hb : (y-1)+2 = y+1 := by omega
  have hc : s+3+(y-1) = s+y+2 := by omega
  have hd : (t-1)-(y-1)+ell = t-y+ell := by omega
  rw [ha,hb,hc,hd]
  exact single_swap _ _ _ _

theorem equal_order (h d s t ell : Nat) (ht : 2<=t) :
  2*h+5+d+s+1+t+2*ell = 2*h+5+(d+s+1)+(t-1)+2*ell+1 := by omega

theorem all_orders (n : Nat) (hn : 14<=n) :
  2*1+5+1+(n-13)+1+2+2*1 = n ∧ 1 <= n-13 := by omega

-- Literal 14-vertex witness. Distances by Floyd-Warshall; each row checks the number
-- of predecessors at every vertex, then counts outward leaves, not graph-degree leaves.
def edgesA : List (Nat × Nat) := [(0,1),(1,2),(2,0),(3,4),(4,5),(5,6),(6,7),(7,3),(0,3),(5,8),(8,9),(8,10),(10,11),(11,12),(11,13)]
def edgesB : List (Nat × Nat) := [(0,1),(1,2),(2,0),(3,4),(4,5),(5,6),(6,7),(7,3),(0,8),(8,9),(9,3),(5,10),(10,11),(10,12),(9,13)]
def adj (es : List (Nat × Nat)) (u v : Nat) : Bool := es.any fun (a,b) => (a==u && b==v) || (a==v && b==u)
def vs := List.range 14
def nbrs (es : List (Nat × Nat)) (u : Nat) : List Nat := vs.filter (adj es u)
def initDist (es : List (Nat × Nat)) : Array (Array Nat) := (vs.map fun u => (vs.map fun v => if u==v then 0 else if adj es u v then 1 else 100).toArray).toArray
def fw (es : List (Nat × Nat)) : Array (Array Nat) := vs.foldl (fun ds k => (vs.map fun u => (vs.map fun v => min ds[u]![v]! (ds[u]![k]!+ds[k]![v]!)).toArray).toArray) (initDist es)
def predCount (es : List (Nat × Nat)) (ds : Array (Array Nat)) (r v : Nat) := ((nbrs es v).filter fun u => ds[r]![u]!+1==ds[r]![v]!).length
def outCount (es : List (Nat × Nat)) (ds : Array (Array Nat)) (r v : Nat) := ((nbrs es v).filter fun u => ds[r]![v]!+1==ds[r]![u]!).length
def good (es : List (Nat × Nat)) : Bool := let ds:=fw es; vs.all fun r => vs.all fun v => if r == v then ds[r]![v]! == 0 else ds[r]![v]! < 14 && predCount es ds r v == 1
def ins (x : Nat) : List Nat → List Nat
| [] => [x]
| y::ys => if x <= y then x::y::ys else y :: ins x ys
def sort : List Nat → List Nat
| [] => []
| x::xs => ins x (sort xs)
def shells (es : List (Nat × Nat)) : List Nat :=
  let ds := fw es
  sort ((vs.filter fun r => (nbrs es r).length == 2).map fun r =>
    let depths := sort ((vs.filter fun v => v != r && outCount es ds r v == 0).map fun v => ds[r]![v]!)
    depths.foldl (fun acc x => 15*acc+x) 1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_check : good edgesA = true ∧ good edgesB = true ∧ shells edgesA = shells edgesB := by decide

#print axioms pair_swap
#print axioms single_swap
#print axioms pair_swap7
#print axioms bridge_switch
#print axioms stem_switch
#print axioms pentagon_one
#print axioms pentagon_three
#print axioms pentagon_four
#print axioms long_stem
#print axioms equal_order
#print axioms all_orders
#print axioms literal_check
end ThreeShell107
