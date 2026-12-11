import Std

namespace LLTSeven4
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Arc := Nat × Nat

def arcs : List Arc :=
  [(0,3),(1,6),(3,1),(3,4),(3,5),(3,6),(4,6),(5,0),(5,6),(6,2)]

def simpleOriented : Bool := arcs.all fun (u,v) =>
  u < 7 && v < 7 && u != v && !(arcs.contains (v,u))

theorem graph_check : simpleOriented = true ∧ arcs.length = 10 ∧ arcs.Nodup := by decide

def bit (mask i : Nat) : Bool := mask.testBit i

def selected (mask : Nat) : List Arc :=
  (arcs.zipIdx.filter (fun (_,i) => bit mask i)).map Prod.fst

def sizeBlock (b : Nat) : Nat := ((List.range 7).filter (bit b)).length

def blocks : List Nat := (List.range 128).filter (fun b => sizeBlock b == 3)

-- A literal source-peeling test for acyclicity on the full vertex set.
def peel (fuel : Nat) (vs : List Nat) (es : List Arc) : Bool :=
  match fuel with
  | 0 => vs.isEmpty
  | fuel+1 =>
    let next := vs.filter fun v =>
      es.any (fun (u,w) => w == v && vs.contains u)
    peel fuel next es

def acyclic (mask : Nat) : Bool := peel 7 (List.range 7) (selected mask)

-- For this graph the only directed cycle is 0->3->5->0.
def noCycle (mask : Nat) : Bool := !(bit mask 0 && bit mask 4 && bit mask 7)

theorem cycle_check : acyclic 0 = true ∧ acyclic 1023 = false := by decide

-- The first block has bit true; all selected edges must respect its order.
-- An internal incoming selected edge witnesses a predecessor in the block.
def respects (b : Nat) (e : Arc) : Bool := bit b e.1 || !bit b e.2

def validE (b : Nat) (es : List Arc) : Bool :=
  !(es.contains (0,3) && es.contains (3,5) && es.contains (5,0)) &&
  es.all (respects b) &&
  let minimal := (List.range 7).filter fun v =>
    !(es.any (fun (u,w) => w == v && bit b u == bit b v))
  ((minimal.filter (bit b)).length == 1) &&
  ((minimal.filter (fun v => !bit b v)).length == 1)

-- Direct sublist enumeration, excluding only backward edges in advance.
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x::xs => let ss := subsets xs; ss ++ ss.map (List.cons x)

-- Check the unique-cycle criterion against source peeling for every edge subset.
theorem all_cycle_checks : (subsets arcs).all (fun es =>
    peel 7 (List.range 7) es ==
      !(es.contains (0,3) && es.contains (3,5) && es.contains (5,0))) = true := by decide

def addSet (b : Nat) (counts : List Nat) (es : List Arc) : List Nat :=
  if validE b es then
    let j := es.length
    counts.set j (counts[j]!+1)
  else counts

def row (b : Nat) : List Nat :=
  (subsets (arcs.filter (respects b))).foldl (addSet b) (List.replicate 11 0)

def nonzeroRows : List (Nat × List Nat) :=
  (blocks.map (fun b => (b,row b))).filter (fun (_,r) => r.any (fun x => x != 0))

def expectedRows : List (Nat × List Nat) :=
  [(26,[0,0,0,0,0,1,4,6,4,1,0]),
   (70,[0,0,0,0,0,3,0,0,0,0,0]),
   (84,[0,0,0,0,0,3,0,0,0,0,0]),
   (100,[0,0,0,0,0,1,1,0,0,0,0])]

theorem block_count : blocks.length = 35 := by decide

theorem literal_rows : nonzeroRows = expectedRows := by decide

def coefficients : List Nat :=
  (List.range 11).map fun j => (nonzeroRows.map (fun (_,r) => r[j]!)).sum

def target : List Nat := [0,0,0,0,0,8,5,6,4,1,0]

theorem exact_coefficients : coefficients = target := by
  unfold coefficients
  rw [literal_rows]
  decide

def coeff (j : Nat) : Nat := coefficients[j]!

theorem not_unimodal : ¬ ∃ m : Nat,
    (∀ i : Nat, i < m → coeff i ≤ coeff (i+1)) ∧
    (∀ i : Nat, m ≤ i → coeff (i+1) ≤ coeff i) := by
  intro ⟨m, inc, dec⟩
  have h5 : coeff 5 = 8 := by unfold coeff; rw [exact_coefficients]; decide
  have h6 : coeff 6 = 5 := by unfold coeff; rw [exact_coefficients]; decide
  have h7 : coeff 7 = 6 := by unfold coeff; rw [exact_coefficients]; decide
  by_cases hm : 5 < m
  · have h := inc 5 hm
    change coeff 5 ≤ coeff 6 at h
    omega
  · have h := dec 6 (by omega)
    change coeff 7 ≤ coeff 6 at h
    omega

#print axioms graph_check
#print axioms cycle_check
#print axioms all_cycle_checks
#print axioms block_count
#print axioms literal_rows
#print axioms exact_coefficients
#print axioms not_unimodal
end LLTSeven4
