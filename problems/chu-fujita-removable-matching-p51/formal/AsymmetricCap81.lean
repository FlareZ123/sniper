import Std
namespace AsymmetricCap81
abbrev Edge := Nat × Nat

def eEdges : List Edge := [(0,1),(0,2),(1,5),(1,6),(2,7),(2,8),(3,9),(3,10),(4,9),(4,10),(5,8),(5,11),(6,7),(6,12),(7,11),(8,12),(9,12),(10,11)]
def ePorts : List Nat := [3,4,0]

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

def eRows : List Row := [
 (1,[1],1,94107),(2,[2],1,93915),(3,[1,2],2,93595),(3,[3],1,93915),
 (4,[4],2,81653),(5,[1,4],2,60254),(5,[5],1,81845),(6,[2,4],2,59870),
 (6,[6],1,81653),(7,[1,2,4],3,59806),(7,[1,6],1,204409),
 (7,[2,5],1,204217),(7,[3,4],1,212401),(7,[7],0,212405)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem e_witnesses : eRows.all (fun (s,p,l,w) => check 13 eEdges ePorts s p l w) = true := by decide

-- A path has k ordinary vertices, m marked endpoints and r=k-2+m
-- ordinary interior vertices. R repairs, Z zero-leaf sinks,
-- E excess source cost, Q uncovered special-cap cost.
theorem ordinary_gain_bound (m R Z E Q : Nat)
    (flow : R + 2*Z <= m + E) :
    (R : Int) + Z - E - Q <= m := by omega

theorem blocked_gap_loses_one (k m r R Z E Q : Nat)
    (_hk : k >= 2) (hr : r + 2 = k + m) (hR : R <= r)
    (flow : R + 2*Z <= m + E)
    (demand : Z > 0 ∨ Q > 0 ∨ E + 1 >= k) :
    (R : Int) + Z - E - Q <= (m : Int) - 1 := by
  rcases demand with hz | hq | he <;> omega

theorem cycle_gain_bound (R Z E Q : Nat)
    (flow : R + 2*Z <= E) :
    (R : Int) + Z - E - Q <= 0 := by omega

-- Cut deficiency for any nonempty proper subset X of a cubic
-- 3-edge-connected skeleton: 2e+delta=3x, delta >= 3c.
theorem cut_deficiency (x e delta c d : Nat)
    (degree : 2*e + delta = 3*x) (cut : delta >= 3*c)
    (hc : c >= 1) (hd : x <= d) :
    (e : Int) + c - x - 1 <= (d-3)/2 := by omega

theorem all_cap_minimum_order (d p o n : Nat)
    (ho : o <= 1) (hN : 4 <= d+p+o) (even : (d+p+o)%2=0)
    (size : 13*d+9*p+o <= n) (hn : n <= 102) :
    (if p+o=0 then d else (d+p+o)/2+1+(d-3)/2) <= (n+23)/16 := by
  split <;> omega

#print axioms e_witnesses
#print axioms ordinary_gain_bound
#print axioms blocked_gap_loses_one
#print axioms cycle_gain_bound
#print axioms cut_deficiency
#print axioms all_cap_minimum_order
end AsymmetricCap81
