import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SmallPhantom96

def core : List (Nat × Nat) := [(0,1),(1,2),(2,0)]
def moduleEdges (i j : Nat) : List (Nat × Nat) :=
  let a := 3+3*i
  if j=0 then [(0,a),(a,a+1),(a,a+2),(a+1,1),(a+2,2)]
  else if j=1 then [(1,a+1),(a+1,a),(a,a+2),(a,0),(a+2,2)]
  else [(2,a+2),(a+2,a),(a,a+1),(a,0),(a+1,1)]
def orientation : List (Nat × Nat) := core ++ moduleEdges 0 0 ++ moduleEdges 1 1 ++ moduleEdges 2 2 ++ moduleEdges 3 0
def undirected (e : Nat × Nat) : Nat × Nat := (min e.1 e.2,max e.1 e.2)
def coreUndirected : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def moduleUndirected (i : Nat) : List (Nat × Nat) :=
  let a := 3+3*i
  [(a,a+1),(a,a+2),(a+1,a+2),(0,a),(1,a+1),(2,a+2)]
def graphEdges : List (Nat × Nat) := coreUndirected ++ (List.range 4).flatMap moduleUndirected
def cuts : List (Nat × Nat) := (List.range 4).map fun i => (4+3*i,5+3*i)
def retained := graphEdges.filter fun e => !cuts.contains e
def degree (es : List (Nat × Nat)) (v : Nat) : Nat := (es.filter fun e => e.1 == v || e.2 == v).length
def capacity (v : Nat) := degree graphEdges v - 2
def indeg (es : List (Nat × Nat)) (v : Nat) : Nat := (es.filter fun e => e.2 == v).length
def paths : List (List Nat) :=
  [[0],[0,1],[0,1,2], [0,3],[0,3,4],[0,3,5],
   [0,1,7,6],[0,1,7],[0,1,7,6,8],
   [0,1,2,11,9],[0,1,2,11,9,10],[0,1,2,11],
   [0,12],[0,12,13],[0,12,14]]
def directedPath : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::xs => orientation.contains (a,b) && directedPath (b::xs)

theorem graph_counts : graphEdges.length=27 ∧ retained.length=23 ∧
    (List.range 15).all (fun v => 3 ≤ degree graphEdges v)=true ∧
    ((List.range 15).map capacity).sum=24 := by decide

theorem graph_orientation_exact : (orientation.map undirected).Perm retained := by decide

theorem capacities_exact : (List.range 15).all (fun v => indeg orientation v ≤ capacity v)=true := by decide

theorem deficit_zero : indeg orientation 0 < capacity 0 := by decide

theorem paths_exact : paths.length=15 ∧
    paths.all (fun ps => ps.head? == some 0 && directedPath ps)=true ∧
    paths.map (fun ps => ps.getLast!)=List.range 15 := by decide

def pWitness : List (Int × Int) :=
  [(0,0),(11,0),(0,13),(7,25),(-37,-31),(-45,-19),
   (4,-36),(-10,-7),(3,34),(2,-11),(29,15),(-41,-27),(18,45),(-21,26),(3,21)]
def px (p : List (Int × Int)) (v k : Nat) : Int :=
  let q := p[v]!
  if k=0 then q.1 else q.2
def entry (p : List (Int × Int)) (e : Nat × Nat) (j : Nat) : Int :=
  if j/2=e.1 then px p e.1 (j%2) - px p e.2 (j%2)
  else if j/2=e.2 then px p e.2 (j%2) - px p e.1 (j%2)
  else 0
def block (p : List (Int × Int)) (es : List (Nat × Nat)) (cols : List Nat) : List (List Int) := es.map fun e => cols.map (entry p e)
def laplaceInt : Nat → List (List Int) → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, row::rest =>
    (row.zipIdx.map fun (a,j) =>
      if a=0 then 0 else
        let t := a * laplaceInt n (rest.map fun r => r.eraseIdx j)
        if j%2=0 then t else -t).sum
def coreBlock := block pWitness coreUndirected [2,4,5]
def moduleBlock (i : Nat) := block pWitness (moduleUndirected i) ((List.range 6).map fun j => 6+6*i+j)
theorem core_det_witness : laplaceInt 3 coreBlock = 1573 := by decide
theorem module_det_witnesses : (List.range 4).map (fun i => laplaceInt 6 (moduleBlock i)) =
  [-861120896,-43137360,143469354,-50117886] := by decide

def bracket (a b c : Int × Int) : Int := (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)
def allBrackets (p : List (Int × Int)) : List Int :=
  (List.range p.length).flatMap fun i =>
  (List.range p.length).flatMap fun j =>
  (List.range p.length).filterMap fun k =>
    if i<j && j<k then some (bracket p[i]! p[j]! p[k]!) else none

theorem witness_all_brackets : (allBrackets pWitness).length=455 ∧
    (allBrackets pWitness).all (fun n => n ≠ 0)=true := by decide

#print axioms graph_counts
#print axioms graph_orientation_exact
#print axioms capacities_exact
#print axioms deficit_zero
#print axioms paths_exact
#print axioms core_det_witness
#print axioms module_det_witnesses
#print axioms witness_all_brackets
end SmallPhantom96
