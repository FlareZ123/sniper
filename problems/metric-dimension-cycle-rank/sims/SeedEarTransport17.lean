import Std.Tactic
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace SeedEarTransport17

theorem proxy_old (a b d A B : Int) (hab : b+d <= a) (htri : B <= d+A) :
    min (a+A) (b+B) = b+B := by omega

theorem left_direct (a b d i e : Int)
    (ha : a=b+d+e) (he : 0<=e ∧ e<=1) (hi : 1<=i) (_hia : i<=a) :
    a-i <= b+d+i := by omega

theorem right_direct (a b d L i e : Int)
    (ha : a=b+d+e) (hL : L=a+b) (he : 0<=e ∧ e<=1)
    (hd : 1<=d) (_hi : a<=i) (hiL : i<L) :
    i-a < b ∧ i-a <= a+d+L-i := by omega

theorem tied_old_depth (a b d i z e : Int) (ha : a=b+d+e)
    (h : a-i=b+z) : z=d+e-i := by omega

theorem left_cross (A B d L i e : Int)
    (_he : 0<=e ∧ e<=1) (hL : d+e<L) (hi : 1<=i)
    (hA : d+e-1<=A-B) : B+d+e-i < min (A+i) (B+L-i) := by omega

theorem mirror_new (A B d L a i j e : Int)
    (ha : 2*a=L+d+e) (hi : i<a) (hij : i+j=2*a)
    (_htri : B-d<=A) (_he : 0<=e ∧ e<=1)
    (hA : B-d-e<A) :
    min (A+j) (B+L-j) < min (A+i) (B+L-i) := by omega

theorem left_cross_edge (A B d L i : Int)
    (hL : d<L) (hi : 0<=i) (hA : d<=A-B) :
    B+d-i-1 < min (A+i) (B+L-i-1) := by omega

theorem mirror_edge (A B d L a i j : Int)
    (ha : 2*a=L+d) (hi : i<a) (hij : i+j+1=2*a)
    (hA : B-d<A) :
    min (A+j) (B+L-1-j) < min (A+i) (B+L-1-i) := by omega

theorem almost_geodetic_no_shift (D a b k : Int)
    (_hcover : a+b<=D+1) (hk : 1<=k) (htri : D<=a+b) :
    D+1<a+b+2*k := by omega

def hAdj : List (List Nat) := [[1,3,5],[0,3,4],[4,5],[0,1,4,6,7],[1,2,3],[0,2],[3,7],[3,6]]
def gAdj : List (List Nat) := [[1,3,5],[0,3,4,8],[4,5],[0,1,4,6,7],[1,2,3],[0,2],[3,7,10],[3,6],[1,9],[8,10],[9,6]]

def neighbors (adj : List (List Nat)) (v : Nat) : List Nat := adj[v]?.getD []
def addBit (m v : Nat) : Nat := m ||| (1 <<< v)
def oneStep (adj : List (List Nat)) (m : Nat) : Nat :=
  (List.range adj.length).foldl (fun acc v =>
    if m.testBit v then
      match (neighbors adj v).filter (fun w => !m.testBit w) with
      | [w] => addBit acc w
      | _ => acc
    else acc) m

def closure (adj : List (List Nat)) (m : Nat) : Nat :=
  (List.range adj.length).foldl (fun acc _ => oneStep adj acc) m

def fullMask (n : Nat) : Nat := (1 <<< n)-1
def vertices (n m : Nat) : List Nat := (List.range n).filter m.testBit
def forcing (adj : List (List Nat)) (m : Nat) : Bool := closure adj m == fullMask adj.length

def reachStep (adj : List (List Nat)) (m : Nat) : Nat :=
  (vertices adj.length m).foldl (fun acc v => (neighbors adj v).foldl addBit acc) m

def distLoop (adj : List (List Nat)) (target : Nat) : Nat → Nat → Nat → Nat
  | 0, _, d => d
  | fuel+1, mask, d => if mask.testBit target then d else distLoop adj target fuel (reachStep adj mask) (d+1)
def distance (adj : List (List Nat)) (u v : Nat) : Nat :=
  distLoop adj v adj.length (1 <<< u) 0

def codes (adj : List (List Nat)) (m : Nat) : List (List Nat) :=
  (List.range adj.length).map (fun v => (vertices adj.length m).map (distance adj v))
def resolves (adj : List (List Nat)) (m : Nat) : Bool := (codes adj m).eraseDups.length == adj.length

def masksUpTo (n k : Nat) : List Nat :=
  (List.range (1 <<< n)).filter (fun m => (vertices n m).length <= k)

def mask (vs : List Nat) : Nat := vs.foldl addBit 0

theorem h_dist : distance hAdj 1 6 = 2 := by decide
theorem h_force_upper : forcing hAdj (mask [0,1,3,6]) = true := by decide
theorem h_force_lower : (masksUpTo 8 3).all (fun m => !forcing hAdj m) = true := by decide
theorem g_force_upper : forcing gAdj (mask [0,1,3]) = true := by decide
theorem g_force_lower : (masksUpTo 11 2).all (fun m => !forcing gAdj m) = true := by decide
theorem h_dim_upper : resolves hAdj (mask [0,6]) = true := by decide
theorem h_dim_lower : (masksUpTo 8 1).all (fun m => !resolves hAdj m) = true := by decide
theorem g_dim_upper : resolves gAdj (mask [0,1,6]) = true := by decide
theorem g_dim_lower : (masksUpTo 11 2).all (fun m => !resolves gAdj m) = true := by decide

#print axioms proxy_old
#print axioms left_direct
#print axioms right_direct
#print axioms tied_old_depth
#print axioms left_cross
#print axioms mirror_new
#print axioms left_cross_edge
#print axioms mirror_edge
#print axioms almost_geodetic_no_shift
#print axioms h_dist
#print axioms h_force_upper
#print axioms h_force_lower
#print axioms g_force_upper
#print axioms g_force_lower
#print axioms h_dim_upper
#print axioms h_dim_lower
#print axioms g_dim_upper
#print axioms g_dim_lower
end SeedEarTransport17
