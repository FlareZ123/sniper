import Std

/- Exact finite certificate for a simple DAG counterexample to AS21 C7.13.
   The QSym/poset theorem and the general independent-incoming-choices
   factorization are proved in the accompanying manuscript, not assumed as
   Lean axioms. The finite computations below use ordinary kernel decide. -/
namespace LLTEight47

abbrev Arc := Nat × Nat
abbrev Poly := List Nat

def edges : List Arc :=
  [(0,1),(0,5),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),
   (2,3),(2,5),(3,6),(4,5),(4,6),(4,7),(5,7)]

def vertices : List Nat := List.range 8

def first (b v : Nat) : Bool := b.testBit v

def blockSize (b : Nat) : Nat := (vertices.filter (first b)).length

def internal (b v : Nat) : List Arc :=
  edges.filter (fun e => e.2 == v && first b e.1 == first b v)

def cross (b : Nat) : List Arc :=
  edges.filter (fun e => first b e.1 && !(first b e.2))

def roots (b : Nat) (side : Bool) : List Nat :=
  vertices.filter (fun v => first b v == side && (internal b v).isEmpty)

def valid (b : Nat) : Bool :=
  blockSize b == 3 && (roots b true).length == 1 && (roots b false).length == 1

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pmul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => padd (q.map (a * ·)) (if p.isEmpty then [] else 0 :: pmul p q)

/-- Coefficient histogram of literal subsets, with a choice counted by size. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => let ss := subsets as; ss ++ ss.map (a :: ·)

def histogram {α : Type} (degree : Nat) (ss : List (List α)) : Poly :=
  (List.range (degree+1)).map (fun d => (ss.filter (fun s => s.length == d)).length)

/-- Direct local choice enumerator. Every nonroot needs a nonempty incoming
    set from the same block; every root has none. Remove its forced factor q.
    Forward crossing arcs are independently optional. -/
def localNormalized (b v : Nat) : Poly :=
  let es := internal b v
  if es.isEmpty then [1]
  else (histogram es.length (subsets es)).drop 1

def contribution (b : Nat) : Poly :=
  if valid b then
    vertices.foldl (fun p v => pmul p (localNormalized b v))
      (histogram (cross b).length (subsets (cross b)))
  else []

def coefficientNormalized : Poly :=
  (List.range 256).foldl (fun p b => padd p (contribution b)) []

def coefficient (d : Nat) : Nat :=
  if d < 6 then 0 else coefficientNormalized[d-6]?.getD 0

def Unimodal (c : Nat → Nat) : Prop :=
  ∃ k : Nat, (∀ i j : Nat, i ≤ j → j ≤ k → c i ≤ c j) ∧
             (∀ i j : Nat, k ≤ i → i ≤ j → c j ≤ c i)

theorem strict_valley_not_unimodal (c : Nat → Nat) (i j k : Nat)
    (hij : i < j) (hjk : j < k) (hl : c j < c i) (hr : c j < c k) :
    ¬ Unimodal c := by
  intro h
  obtain ⟨p, up, down⟩ := h
  by_cases hp : j ≤ p
  · have := up i j (by omega) hp
    omega
  · have := down j k (by omega) (by omega)
    omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_graph : edges.length = 15 ∧ edges.Nodup ∧
    ∀ e ∈ edges, e.1 < e.2 ∧ e.2 < 8 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_blocks : (List.range 256).filter valid =
    [19,44,76,112,161,164,176,208] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_coefficient : coefficientNormalized =
    [39,109,136,132,137,127,84,36,9,1] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_valley : coefficient 8 = 136 ∧ coefficient 9 = 132 ∧
    coefficient 10 = 137 := by decide

theorem literal_nonunimodal : ¬ Unimodal coefficient := by
  apply strict_valley_not_unimodal coefficient 8 9 10 (by decide) (by decide)
  · rw [literal_valley.1, literal_valley.2.1]; decide
  · rw [literal_valley.2.1, literal_valley.2.2]; decide

#print axioms literal_graph
#print axioms exact_blocks
#print axioms exact_coefficient
#print axioms literal_valley
#print axioms strict_valley_not_unimodal
#print axioms literal_nonunimodal

end LLTEight47
