import Std

namespace LLTSeven62
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Arc := Nat × Nat
abbrev Part := Nat × Nat -- distinguished singleton, mask of other selected block

def dag : List Arc :=
  [(0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,5),(3,6)]
def cyclic : List Arc :=
  [(0,2),(0,3),(0,4),(1,2),(4,2),(4,5),(4,6),(5,0),(6,2)]
def vertices : List Nat := List.range 7

def simple (es : List Arc) : Bool := es.all fun (u,v) =>
  u < 7 && v < 7 && u != v && !(es.contains (v,u))

def block (swap : Bool) (p : Part) (v : Nat) : Nat :=
  if v == p.1 then (if swap then 1 else 0)
  else if p.2.testBit v then (if swap then 0 else 1) else 2

def partitions (b : Nat) : List Part :=
  vertices.flatMap fun a => ((List.range 128).filter fun m =>
    !m.testBit a && (vertices.filter m.testBit).length == b).map (fun m => (a,m))

def peel (fuel : Nat) (vs : List Nat) (es : List Arc) : Bool :=
  match fuel with
  | 0 => vs.isEmpty
  | fuel+1 => peel fuel (vs.filter fun v => es.any (fun (u,w) => w == v && vs.contains u)) es

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x::xs => let ss := subsets xs; ss ++ ss.map (List.cons x)

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def addPoly (p r : List Nat) : List Nat :=
  match p, r with
  | [], r => r
  | p, [] => p
  | a::p, b::r => (a+b)::addPoly p r

def mulPoly (p r : List Nat) : List Nat :=
  match p with
  | [] => []
  | a::p => addPoly (r.map (a*·)) (0::mulPoly p r)

def tpow (n : Nat) : List Nat := (List.range (n+1)).map (choose n)

/-- Literal acyclic internal edge subsets with exactly one source in this block. -/
def rooted (es : List Arc) (vs : List Nat) : List Nat :=
  let internal := es.filter (fun (u,v) => vs.contains u && vs.contains v)
  let valid := (subsets internal).filter fun ss =>
    peel vs.length vs ss && (vs.filter fun v => !(ss.any fun (_,w) => w == v)).length == 1
  (List.range (internal.length+1)).map fun j => (valid.filter fun ss => ss.length == j).length

def row (es : List Arc) (swap : Bool) (p : Part) : List Nat :=
  let cross := (es.filter fun (u,v) => block swap p u < block swap p v).length
  (List.range 3).foldl (fun pol b => mulPoly pol (rooted es (vertices.filter (fun v => block swap p v == b)))) (tpow cross)

def coefficientList (es : List Arc) (swap : Bool) (ps : List Part) : List Nat :=
  let rs := ps.map (row es swap)
  (List.range (es.length+1)).map fun j => (rs.map (fun r => r[j]?.getD 0)).sum

def dagCoeff : List Nat := coefficientList dag false (partitions 4)
def cyclicCoeff : List Nat := coefficientList cyclic true (partitions 2)

theorem graphs : simple dag = true ∧ dag.Nodup ∧ dag.length = 10 ∧
    dag.all (fun (u,v) => u < v) = true ∧ simple cyclic = true ∧
    cyclic.Nodup ∧ cyclic.length = 9 := by decide

theorem partition_counts : (partitions 4).length = 105 ∧ (partitions 2).length = 105 := by decide

theorem dag_coefficients : dagCoeff = [0,0,0,0,38,57,39,40,30,12,2] := by decide

theorem cyclic_coefficients : cyclicCoeff = [0,0,0,0,13,12,15,9,2,0] := by decide

def unimodal (c : Nat → Nat) : Prop := ∃ m : Nat,
    (∀ i : Nat, i < m → c i ≤ c (i+1)) ∧
    (∀ i : Nat, m ≤ i → c (i+1) ≤ c i)

theorem valley_not_unimodal (c : Nat → Nat) (i : Nat)
    (h1 : c i > c (i+1)) (h2 : c (i+2) > c (i+1)) : ¬ unimodal c := by
  intro ⟨m, inc, dec⟩
  by_cases h : i < m
  · have hh := inc i h; omega
  · have hh := dec (i+1) (by omega)
    have he : i+1+1 = i+2 := by omega
    rw [he] at hh
    omega

theorem dag_not_unimodal : ¬ unimodal (fun i => dagCoeff[i]?.getD 0) := by
  apply valley_not_unimodal _ 5
  · rw [dag_coefficients]; decide
  · rw [dag_coefficients]; decide

theorem cyclic_not_unimodal : ¬ unimodal (fun i => cyclicCoeff[i]?.getD 0) := by
  apply valley_not_unimodal _ 4
  · rw [cyclic_coefficients]; decide
  · rw [cyclic_coefficients]; decide

#print axioms graphs
#print axioms partition_counts
#print axioms dag_coefficients
#print axioms cyclic_coefficients
#print axioms valley_not_unimodal
#print axioms dag_not_unimodal
#print axioms cyclic_not_unimodal
end LLTSeven62
