import Std
namespace MixedCaps81
abbrev Edge := Nat × Nat

def pEdges : List Edge := [(0,1),(1,2),(2,3),(4,6),(5,7),(6,8),(7,4),(8,5),(0,5),(1,6),(2,7),(3,8)]
def dEdges : List Edge := [(0,3),(1,3),(2,3),(0,4),(1,7),(2,8),(4,5),(5,6),(6,7),(8,10),(9,11),(10,12),(11,8),(12,9),(4,9),(5,10),(6,11),(7,12)]
def pPorts : List Nat := [0,3,4]
def dPorts : List Nat := [0,1,2]

def selected (es : List Edge) (mask : Nat) : List Edge :=
  es.zipIdx.filterMap (fun (e,j) => if mask.testBit j then some e else none)
def has (m v : Nat) : Bool := m.testBit v
def add (m v : Nat) : Nat := m ||| (1 <<< v)
def spread (es : List Edge) (m : Nat) : Nat :=
  es.foldl (fun s (a,b) => if has s a || has s b then add (add s a) b else s) m
def reach (n : Nat) (es : List Edge) (v : Nat) : Nat :=
  (List.range n).foldl (fun m _ => spread es m) (1 <<< v)
def portMask (ports : List Nat) (st : Nat) : Nat :=
  ports.zipIdx.foldl (fun m (v,j) => if st.testBit j then add m v else m) 0
def componentPorts (ports : List Nat) (st m : Nat) : Nat :=
  ports.zipIdx.foldl (fun q (v,j) => if st.testBit j && has m v then add q j else q) 0
def degree (es : List Edge) (v : Nat) : Nat := (es.filter fun (a,b) => a == v || b == v).length

def check (n : Nat) (all : List Edge) (ports : List Nat)
    (st : Nat) (parts : List Nat) (leaves mask : Nat) : Bool := Id.run do
  let es := selected all mask
  let rs := ((List.range n).map (reach n es)).eraseDups
  let ps := rs.map (componentPorts ports st)
  let leafCount := ((List.range n).filter fun v =>
    degree es v + (if has (portMask ports st) v then 1 else 0) == 1).length
  return es.length + rs.length == n && ps.length == parts.length && parts.all ps.contains && !ps.contains 0 && leafCount == leaves

abbrev Row := Nat × List Nat × Nat × Nat

def dRows : List Row := [
 (1,[1],1,12286),(2,[2],1,12285),(3,[1,2],2,12270),(3,[3],1,12285),
 (4,[4],1,48507),(5,[1,4],2,12275),(5,[5],1,12286),(6,[2,4],2,12267),
 (6,[6],1,12285),(7,[1,2,4],3,12266),(7,[1,6],1,139214),
 (7,[2,5],1,24533),(7,[3,4],1,151523),(7,[7],1,12285)]
def pRows : List Row := [
 (1,[1],1,2175),(2,[2],1,383),(3,[1,2],2,382),(3,[3],1,383),
 (4,[4],1,2367),(5,[1,4],2,191),(5,[5],1,759),(6,[2,4],2,191),
 (6,[6],1,383),(7,[1,2,4],3,187),(7,[1,6],1,758),
 (7,[2,5],1,757),(7,[3,4],1,191),(7,[7],0,759)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d_witnesses : dRows.all (fun (s,p,l,w) => check 13 dEdges dPorts s p l w) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p_witnesses : pRows.all (fun (s,p,l,w) => check 9 pEdges pPorts s p l w) = true := by decide

theorem path_bound_with_ordinary (r m R P E : Nat)
    (hm : m <= 2) (hr : 1 <= r) (hR : R <= r)
    (hflow : R + 2*P <= m + E) :
    (R : Int) + P - E <= min r m := by
  by_cases h : r <= m
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right (by omega : m <= r)]
    omega

theorem path_bound_no_ordinary (m R P E : Nat)
    (hm : m <= 2) (hR : R = 0) (hflow : R + 2*P <= m + E) :
    (R : Int) + P - E <= (if m = 2 then 1 else 0 : Int) := by
  split <;> omega

theorem cycle_bound (R P E : Nat) (hflow : R + 2*P <= E) :
    (R : Int) + P - E <= 0 := by omega

theorem path_score (m r : Nat) (hm : m <= 2) (hr : 1 <= r) :
    (m : Int) - 1 - min r m = -(if 2 <= 2-m+r then 1 else 0 : Int) := by
  by_cases h : r <= m
  · rw [Nat.min_eq_left h]
    split <;> omega
  · rw [Nat.min_eq_right (by omega : m <= r)]
    split <;> omega

#print axioms d_witnesses
#print axioms p_witnesses
#print axioms path_bound_with_ordinary
#print axioms path_bound_no_ordinary
#print axioms cycle_bound
#print axioms path_score
end MixedCaps81
